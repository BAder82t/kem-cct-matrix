# Mechanism

## The source

`algos/hqc-pqclean/gf2x.c::base_mul` multiplies two 64-bit operands
carry-lessly using the Brent-Gaudry-Thome-Zimmermann window method.
It precomputes a 16-entry lookup table `u[0..15]` and uses the mask
idiom

```c
g ^= (u[i] & (uint64_t)(0 - (1 - ((uint64_t)(tmp2 | (0 - tmp2)) >> 63))));
```

to add `u[tmp1]` into the accumulator without branching on `tmp1`.

For `tmp2 = tmp1 - i`:
- `tmp2 | -tmp2` has the high bit set iff `tmp2 != 0`
- shifting right by 63 gives `0` if equal, `1` otherwise
- `1 - that` gives `1` if equal, `0` otherwise
- `0 - that` gives `~0` if equal, `0` otherwise
- ANDing with `u[i]` selects `u[i]` if `i == tmp1`, else contributes 0

The function has two chunks of this pattern. Step 1 is a flat 16-iter
loop on `a & 0xf`. Step 2 is a nested `for i = 4..60 step 4` outer loop
wrapped around another `for j = 0..15` loop, and runs the mask idiom on
the upper 15 nibbles of `a`.

Both chunks are correct constant-time C. Neither touches `a` in a way
that depends on its value; both touch the full table regardless of the
nibble.

## What clang does to it

Looking at an actual clang 19 -O3 compile of this file:

1. **Front-end lowering** turns the mask idiom into IR of the form

   ```
   %cond = icmp eq i64 %tmp1, %i
   %masked = select i1 %cond, i64 %u_i, i64 0
   ```

   InstCombine pattern-matches `(x | -x) >> 63` and its surrounding
   subtract/negate, and recognises that the whole thing simplifies to
   "set all bits if equal, else zero," then lifts it to `llvm.select`.
   The LLVM RFC on constant-time support names InstCombine as the pass
   that does this lift.

2. **x86 ISel** lowers `select i64` to a `cmov` machine instruction.
   At this point the code is still correct and constant-time.

3. **x86-cmov-converter pass** runs. Its job is to recognise cmov
   inside hot loops where the branch is predictable, and rewrite the
   cmov as a `cmp / jne / mov` pattern instead, because a
   well-predicted branch plus speculative execution is faster than a
   cmov data-dependency on modern Intel/AMD silicon. The pass has a
   cost model based on the critical-path length of the cmov, the loop
   trip count, and whether any register pressure heuristics fire.

4. **Step 1** is at this point fully unrolled into a flat 16-iteration
   tail sitting *outside* a loop, so the cmov-converter cost model
   doesn't see it as a loop-internal cmov and leaves it alone. Result:
   15 cmove instructions. Constant time.

5. **Step 2**'s outer loop is still present (the inner loop gets
   unrolled; the outer doesn't because its bound isn't a constant from
   the unroller's perspective). The cmov-converter sees 15 cmov
   instructions inside a 15-iteration outer loop, its cost model fires,
   and it rewrites all 15 into `cmp/jne` chains on the secret nibble.
   Result: 15 cmove gone, ~28 jne at -O3, ~14 jne at -O2.

This is why the unpatched output has exactly 15 cmove (Step 1, always
branchless) plus a 13-29 jne chain (Step 2, always leaky). The split is
not a bug in InstCombine or a bug in ISel; it's a late-stage cost model
that is wrong for this particular code shape.

## Why it's loop-dimension-dependent

BIKE uses a 3-bit window (8-entry lookup table) instead of HQC's 4-bit
window (16-entry table). BIKE's outer loop is also smaller. The result
is that BIKE's Step 2 gets fully vectorised into SSE2 (SLP vectoriser
wins) *before* the cmov-converter pass runs, and there's nothing left
for cmov-converter to act on.

This is direct empirical evidence that the bug is not in the C source
idiom (HQC and BIKE write it the same way) and not in the compiler
version (clang 14 through 22 all have it). It's in the interaction
between the mask idiom and a specific loop-dimension regime that
triggers the cmov-converter heuristic.

## Why arm64 is unaffected

The AArch64 backend has no equivalent pass. The ISel emits `csel`
(conditional select, branchless) directly, and nothing downstream
converts it to a branch. Every measured arm64 cell emits 15 csel plus
SIMD vector compares.

## What the flag does

`-mllvm -x86-cmov-converter=false` disables the cmov-converter pass
globally. Every cmov emitted by ISel survives to codegen. Step 2's
inner-loop body now lowers to 15 `cmp / cmove` pairs, just like Step 1.
Total cmove in the patched build is exactly 30 (Step 1 + Step 2, both
branchless).

## Why it makes the code faster

Each misprediction on a modern x86-64 pipeline costs about 15 cycles
of flushed speculative work. On secret-dependent comparisons, the
branch predictor has no useful history and mispredicts close to 50% of
the time. One base_mul call has ~225 of those branches in the
unpatched version (15 outer iterations of Step 2, 15 inner cmps each).
A single vect_mul call invokes base_mul roughly 1500 times at
VEC_N_SIZE_64 = 277. That's ~340 000 secret-dependent branches per
vect_mul call, of which ~170 000 mispredict, costing ~2.5 million
cycles in pipeline flushes alone - plus the actual work.

With the cmov path, every comparison is a data-flow dependency with
no speculation. Total cycles per vect_mul drop from ~1.34M to ~0.44M.

The cmov-converter pass was written for a common case where branches
*are* predictable. It just happens to be wrong for cryptographic code,
which is by construction the uncommon case.
