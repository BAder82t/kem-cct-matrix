# kem-cct-matrix

Empirical study of a compiler-induced timing leak in PQClean HQC-128's
Karatsuba base multiplication, across every released clang from 14.0.6
through 22.1.2 on Linux and Windows x86-64.

One command-line flag kills the leak and makes the code 3x faster:

```
-mllvm -x86-cmov-converter=false
```

This repo holds the assembly evidence, the dudect harnesses, the per-nibble
oracle, the performance benchmark, the CI gate that detects the regression
on any future clang release, and a journal-style research log.

## What's actually broken

`crypto_kem/hqc-128/clean/gf2x.c::base_mul` uses the standard branchless
mask idiom

```c
g ^= (u[i] & (uint64_t)(0 - (1 - ((uint64_t)(tmp2 | (0 - tmp2)) >> 63))));
```

to pick `u[tmp1]` without branching on `tmp1`. InstCombine recognises this
as `tmp1 == i ? ~0 : 0`, lifts it to IR `select`, and the x86 backend
lowers it to `cmov`. So far so good.

The `x86-cmov-converter` pass then runs and decides, based on a loop
trip-count heuristic, that the cmov inside `base_mul`'s Step 2 nested loop
will run hot enough that conditional branches will predict better. It
rewrites the cmov into a chain of 15 `cmp/jne` instructions on the
secret nibble of `a`. One such chain per outer-loop iteration. Roughly
340 000 secret-dependent branches per `vect_mul` call.

Step 1 of the same function is a flat 16-iteration loop. Clang unrolls
it before cmov-converter runs, so it stays as cmove. This means the low
nibble of `a` is safe even on the unpatched build, but the upper 15
nibbles all leak.

## Evidence

Assembly, nine clang major versions, two operating systems, two
optimisation levels, same source:

| compiler                 | -O3 cmove | -O3 jne | verdict    |
|--------------------------|----------:|--------:|------------|
| linux-clang 14.0.6       |        15 |      25 | leaky      |
| linux-clang 15.0.7       |        15 |      27 | leaky      |
| linux-clang 16.0.6       |        15 |      25 | leaky      |
| linux-clang 17.0.6       |        15 |      26 | leaky      |
| linux-clang 18.1.8       |        15 |      27 | leaky      |
| linux-clang 19.1.7       |        15 |      28 | leaky      |
| linux-clang 20.1.8       |        15 |      28 | leaky      |
| linux-clang 21.1.8       |        15 |      28 | leaky      |
| win-clang 19.1.1         |        15 |      29 | leaky      |
| win-clang 22.1.2         |        15 |      29 | leaky      |
| **+ -x86-cmov-converter=false** (every row above) | **30** |  ~15 | **clean** |
| gcc 14.2 -O3 (for ref)   |         0 |  ~15    | clean SSE2 |

Unpatched: 15 cmove from Step 1 plus a 13-29 jne chain from Step 2.
Patched: 30 cmove (both steps branchless), jne drops to karatsuba's
recursion-control floor which matches gcc.

dudect over a full `vect_mul` (30 batches, 4 secret seeds), Windows
clang 19.1:

| seed  | unpatched max-t | patched max-t | ratio  |
|-------|----------------:|--------------:|-------:|
| 0x00  |        +1066.65 |         +2.21 |   482x |
| 0x5A  |        +1335.81 |         +3.55 |   376x |
| 0xA5  |        +1976.53 |         +1.91 |  1035x |
| 0xFF  |         +884.79 |         +3.91 |   226x |

dudect's "definitely not constant time" threshold is 10. The unpatched
runs sit two to three orders of magnitude above it; the patched runs sit
in the same range as gcc baseline (+1.66 to +2.30 on the same hardware).

Per-nibble Welch t-test on `base_mul` directly (200 000 measurements per
position, 16 positions, Windows clang 19.1 -O3):

| nibble position     | unpatched max pairwise t | patched max pairwise t |
|---------------------|-------------------------:|-----------------------:|
| 0 (low, Step 1)     |                     2.22 |                   2.79 |
| 1..15 (Step 2)      |              7.33 .. 34.44 |             1.60 .. 3.26 |

Position 0 is clean on both builds because Step 1 already uses cmove.
Positions 1..15 leak significantly on the unpatched build and go clean
after the flag. The prediction and the measurement agree.

Performance, wall-clock ns per `vect_mul` call, 10 000 calls, 5% trimmed
mean, three independent runs, Windows clang 19.1 -O3:

| build              | median ns/call |
|--------------------|---------------:|
| clang19 unpatched  |      1 341 800 |
| clang19 + flag     |        437 567 |
| gcc14 baseline     |        877 300 |

The flag is a 3.07x speedup on the hot path. The cmov-converter pass
assumes branch prediction is profitable; here the branch outcome is a
uniform secret nibble and the predictor mispredicts about half the time.
Each ~15-cycle pipeline flush dominates; removing the branches removes
the flushes.

## Scope

- **Bug:** x86-64 only. The AArch64 backend has no equivalent to
  `x86-cmov-converter`, and cross-compiled arm64 builds emit `csel`
  throughout. Clang 14..21 arm64 is clean at -O2 and -O3.
- **HQC:** affected. This repo's mitigation targets it.
- **BIKE** (awslabs/bike-kem): same idiom in the source, clean in every
  measured clang cell because BIKE uses 3-bit windows (8-entry table)
  instead of HQC's 4-bit windows (16-entry), and a smaller outer loop.
  Clang vectorises the whole thing into SSE2 before cmov-converter has
  a chance to fire.
- **Classic McEliece** (PQClean): different multiplication strategy.
  `gf_mul` is integer-mul-based carryless multiplication, no nibble
  lookup table, no mask idiom. The constant-time helpers that do exist
  (e.g. `same_mask` in `gen_e`) get fully SIMD-vectorised by the loop
  vectoriser or lower to `bt`/`setb`. No YODO-style signature anywhere
  in mceliece348864/clean.

## Layout

```
algos/hqc-pqclean/          PQClean HQC-128 clean impl (vendored, see PROVENANCE.md)
external/dudect/            dudect.h with a Windows BCryptGenRandom port (see PATCH.md)
harness/
    dudect_hqc_pqclean_wrapper.c   fixed-vs-random dudect on full vect_mul
    per_nibble_oracle.c            direct base_mul test, 16 class labels per position
    bench_vect_mul.c               wall-clock benchmark
scripts/check_pqc_ct.sh     CI gate; compiles target with clang -S and counts the
                            secret-dependent branch chain
.github/workflows/          GitHub Actions workflow that runs the gate on PRs
measurements/               assembly cells and dudect logs referenced above
docs/
    findings.md             tables, reproduced from this README
    reproduction.md         step-by-step docker-based reproduction
    mechanism.md            the pass-by-pass lowering explanation
    research-log/           day-by-day research journal (raw, not polished)
```

## Reproducing it

Requires Docker (any engine with a Linux backend). The sweep uses
`silkeh/clang:14..21` from Docker Hub. Full steps in
[docs/reproduction.md](docs/reproduction.md). The short version:

```sh
# One leaky cell
docker run --rm -v "$PWD/algos/hqc-pqclean:/src:ro" -v "$PWD/measurements:/out" \
    silkeh/clang:19 sh -c \
    'clang -O3 -std=c99 -S -masm=intel -I /src /src/gf2x.c -o /out/gf2x.s'
grep -cE '^\s*jne\s' measurements/gf2x.s        # ~28, secret-dependent chain

# Same binary with the flag
docker run --rm -v "$PWD/algos/hqc-pqclean:/src:ro" -v "$PWD/measurements:/out" \
    silkeh/clang:19 sh -c \
    'clang -O3 -mllvm -x86-cmov-converter=false -std=c99 -S -masm=intel \
     -I /src /src/gf2x.c -o /out/gf2x_patched.s'
grep -cE '^\s*jne\s' measurements/gf2x_patched.s # ~14, recursion control only
```

The CI gate script does the same check and exits non-zero on a leak:

```sh
./scripts/check_pqc_ct.sh algos/hqc-pqclean/gf2x.c clang-19 \
    -O3 -I algos/hqc-pqclean
```

## Prior work

- YODO. Lai, Ma, Wang, Zhang. *You Only Decapsulate Once*. IACR eprint
  2025/2162. The single-trace attack that identified `base_mul` as a
  leak target at the source level.
- Schneider and Geimer 2024. *Breaking Bad: How Compilers Break
  Constant-Time Implementations*. Documents the general phenomenon.
- Willi 2025 (ETH Zurich semester project). *Identifying Compiler
  Optimizations that Break Constant Time*. Methodologically closest.
- Trail of Bits, November 2025. `__builtin_ct_select` landed in LLVM 22
  as a forward-looking opt-in fix that requires source changes.
  [blog.trailofbits.com/2025/12/02/introducing-constant-time-support-for-llvm-to-protect-cryptographic-code/](https://blog.trailofbits.com/2025/12/02/introducing-constant-time-support-for-llvm-to-protect-cryptographic-code/)
- LLVM RFC: Constant-Time Coding Support.
  [discourse.llvm.org/t/rfc-constant-time-coding-support/87781](https://discourse.llvm.org/t/rfc-constant-time-coding-support/87781)
  Explicitly names InstCombine as the pass that lifts the mask idiom
  to IR select.

None of those pin down which clang versions are affected in practice on
PQClean HQC. That gap is what this repo fills.

## Related VaultBytes projects

- [PermNet-RM](https://github.com/BAder82t/PermNet-RM): a branch-free Reed-Muller encoder for HQC.
- [fhe-attack-replay](https://github.com/BAder82t/fhe-attack-replay): replays published FHE attacks against your library and parameters, as a CI gate.

All projects are listed in the [VaultBytes open-source index](https://github.com/BAder82t/vaultbytes-oss).

## Licence

Source code in this repo (`harness/`, `scripts/`, `.github/`, the
documentation under `docs/`): Apache-2.0. See [LICENSE](LICENSE).

Measurement data (`measurements/`) is public domain under CC0. No rights
reserved.

Vendored third-party code:

- `algos/hqc-pqclean/` is PQClean HQC-128 clean. Each file carries the
  upstream licence header (mostly public domain or CC0). See
  [algos/hqc-pqclean/PROVENANCE.md](algos/hqc-pqclean/PROVENANCE.md).
- `external/dudect/dudect.h` is dudect by Oscar Reparaz, public domain,
  with a small Windows port patch documented in
  [external/dudect/PATCH.md](external/dudect/PATCH.md).

## Security and disclosure

See [SECURITY.md](SECURITY.md). If you're a PQClean or liboqs maintainer
and you found this repo before public disclosure was coordinated,
please get in touch before acting on it.
