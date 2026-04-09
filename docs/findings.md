# Findings

All tables here come from measurements stored under `../measurements/`.
Numbers should be reproducible to within compiler register-allocation
noise (`+/- 1`).

## 1. Every tested clang version is affected

Compile `algos/hqc-pqclean/gf2x.c` with `clang -O{2,3} -S -masm=intel`
and count:

- `cmove` matches (branchless conditional moves)
- `jne` matches (conditional branches)

| compiler              | opt |  cmove |  jne  |  status |
|-----------------------|-----|-------:|------:|--------:|
| linux-clang 14.0.6    | -O2 |     15 |    15 |   leaky |
| linux-clang 14.0.6    | -O3 |     15 |    25 |   leaky |
| linux-clang 15.0.7    | -O2 |     15 |    17 |   leaky |
| linux-clang 15.0.7    | -O3 |     15 |    27 |   leaky |
| linux-clang 16.0.6    | -O2 |     15 |    15 |   leaky |
| linux-clang 16.0.6    | -O3 |     15 |    25 |   leaky |
| linux-clang 17.0.6    | -O2 |     15 |    13 |   leaky |
| linux-clang 17.0.6    | -O3 |     15 |    26 |   leaky |
| linux-clang 18.1.8    | -O2 |     15 |    14 |   leaky |
| linux-clang 18.1.8    | -O3 |     15 |    27 |   leaky |
| linux-clang 19.1.7    | -O2 |     15 |    14 |   leaky |
| linux-clang 19.1.7    | -O3 |     15 |    28 |   leaky |
| linux-clang 20.1.8    | -O2 |     15 |    15 |   leaky |
| linux-clang 20.1.8    | -O3 |     15 |    28 |   leaky |
| linux-clang 21.1.8    | -O2 |     15 |    15 |   leaky |
| linux-clang 21.1.8    | -O3 |     15 |    28 |   leaky |
| win-clang 19.1.1      | -O2 |     15 |    15 |   leaky |
| win-clang 19.1.1      | -O3 |     15 |    29 |   leaky |
| win-clang 22.1.2      | -O2 |     15 |    16 |   leaky |
| win-clang 22.1.2      | -O3 |     15 |    29 |   leaky |

15 cmove in every cell (Step 1 of base_mul, always unrolled branchless).
13-29 jne in every cell (Step 2 of base_mul, secret-nibble chain). The
`cmove` count is stable because Step 1 never goes through the bad pass;
the `jne` count varies because Step 2's unroll factor depends on
-O2-vs-O3 register-pressure decisions.

## 2. Every tested clang version, with the flag, is clean

Add `-mllvm -x86-cmov-converter=false` to the same compile. Recount.

| compiler              | opt | cmove | jne  | status |
|-----------------------|-----|------:|-----:|-------:|
| linux-clang 14.0.6    | -O2 |    30 |   15 |  clean |
| linux-clang 14.0.6    | -O3 |    30 |   15 |  clean |
| linux-clang 15.0.7    | -O2 |    30 |   17 |  clean |
| linux-clang 15.0.7    | -O3 |    30 |   17 |  clean |
| linux-clang 16.0.6    | -O2 |    30 |   15 |  clean |
| linux-clang 16.0.6    | -O3 |    30 |   15 |  clean |
| linux-clang 17.0.6    | -O2 |    30 |   13 |  clean |
| linux-clang 17.0.6    | -O3 |    30 |   13 |  clean |
| linux-clang 18.1.8    | -O2 |    30 |   14 |  clean |
| linux-clang 18.1.8    | -O3 |    30 |   14 |  clean |
| linux-clang 19.1.7    | -O2 |    30 |   14 |  clean |
| linux-clang 19.1.7    | -O3 |    30 |   14 |  clean |
| linux-clang 20.1.8    | -O2 |    30 |   15 |  clean |
| linux-clang 20.1.8    | -O3 |    30 |   15 |  clean |
| linux-clang 21.1.8    | -O2 |    30 |   15 |  clean |
| linux-clang 21.1.8    | -O3 |    30 |   15 |  clean |
| win-clang 19.1.1      | -O2 |    30 |   15 |  clean |
| win-clang 19.1.1      | -O3 |    30 |   15 |  clean |
| win-clang 22.1.2      | -O2 |    30 |   16 |  clean |
| win-clang 22.1.2      | -O3 |    30 |   16 |  clean |

cmove goes from 15 to exactly 30 in every row (Step 1 plus Step 2, both
branchless). jne drops to the karatsuba recursion-control floor, which
matches what gcc 14 emits on the same source.

## 3. dudect confirms the leak end-to-end

dudect fixed-vs-random over full `vect_mul`, 30 batches per run, 4
different fixed-secret values, Windows clang 19.1 -O3:

| fixed seed | unpatched max-t | patched max-t | collapse |
|------------|----------------:|--------------:|---------:|
| 0x00       |        1066.65  |          2.21 |     482x |
| 0x5A       |        1335.81  |          3.55 |     376x |
| 0xA5       |        1976.53  |          1.91 |    1035x |
| 0xFF       |         884.79  |          3.91 |     226x |

dudect's "definitely not constant time" threshold is 10. Unpatched is
two to three orders above it. Patched sits in the same range as gcc 14
baseline on the same hardware (+1.66 at -O2, +2.30 at -O3).

## 4. Per-nibble oracle confirms the half-leak

Direct test on `base_mul`. Pick a target nibble position in `a`, pick a
random nibble value per measurement, record cycles, bin by value,
compute max pairwise Welch t across the 16 value classes. 200 000
measurements per position. Windows clang 19.1 -O3.

| nibble position | unpatched max t | patched max t |
|----------------:|----------------:|--------------:|
|               0 |            2.22 |          2.79 |
|               1 |           33.92 |          1.81 |
|               2 |           34.44 |          1.97 |
|               3 |           30.23 |          1.69 |
|               4 |           11.73 |          1.63 |
|               5 |           15.90 |          2.26 |
|               6 |            9.84 |          2.63 |
|               7 |           20.19 |          1.60 |
|               8 |           11.45 |          1.68 |
|               9 |           10.85 |          2.94 |
|              10 |            9.24 |          2.34 |
|              11 |           21.32 |          2.93 |
|              12 |           10.37 |          1.73 |
|              13 |           19.38 |          2.56 |
|              14 |            7.33 |          3.26 |
|              15 |           18.01 |          2.97 |

Position 0 is clean on both builds (Step 1 always uses cmove). Positions
1 through 15 all leak significantly on the unpatched build (every value
above 7, most above 10) and all go clean after the flag (every value
below 4). The unpatched positions 1..15 have run-to-run variance of
roughly 2x due to rdtsc sensitivity to OS scheduling; the qualitative
pattern is stable across reruns.

## 5. The flag is 3x faster

Wall-clock ns per `vect_mul` call, 10000 calls, 5% trimmed mean,
QueryPerformanceCounter on Windows. Three independent runs of each
binary; variance across runs < 0.5%.

| binary             |    median ns/call | relative |
|--------------------|------------------:|---------:|
| clang19 unpatched  |         1 341 800 |    1.00x |
| clang19 + flag     |           437 567 |    3.07x |
| gcc14 baseline     |           877 300 |    1.53x |

The flag is the fastest of the three on this hot path. This is not an
artefact of measurement. The cmov-converter pass exists to convert cmov
to branches *when branches predict well*. On secret-dependent
comparisons the predictor has nothing to predict, mispredicts roughly
half the time, and each misprediction costs a ~15-cycle pipeline flush.
With ~340 000 secret-dependent branches per `vect_mul`, removing them
removes the flushes.

## 6. arm64 is unaffected

Cross-compile gf2x.c to aarch64-linux-gnu with clang 14, 17, 19, 21 at
-O2 and -O3. Every cell emits 15 `csel` (branchless conditional select)
plus SSE2-style SIMD vector compares (`cmeq`) for the base_mul nibble
lookup. Every `b.eq`/`b.ne` in the output is a loop-control branch
comparing an iterator counter. Zero secret-nibble branch chains.

The AArch64 backend has no equivalent to `x86-cmov-converter`. The
mitigation flag is x86-specific; arm64 is clean by default.

## 7. BIKE is unaffected

awslabs/bike-kem `gf2x_mul_base_port` uses the same mask idiom as HQC,
with 8-entry window tables instead of HQC's 16-entry. Clang vectorises
the entire body into SSE2 (`pcmpgtd` + `pand` + `pxor` + `pshufd`) plus
`cmovs`/`cmove` for the cleanup, across every measured clang version.
Zero secret-nibble branch chains.

The mechanism explanation (see [mechanism.md](mechanism.md)) predicts
this: cmov-converter's heuristic depends on loop trip count, and BIKE's
smaller loop doesn't trip it.

## 8. Classic McEliece is out of scope

PQClean `mceliece348864/clean/gf.c::gf_mul` uses integer-multiplication-
based carryless multiplication instead of Karatsuba-over-nibbles. The
mask idiom the pass pattern-matches on is absent from McEliece's field
arithmetic. Scanned `encrypt.c`, `gf.c`, `sk_gen.c`, `pk_gen.c`,
`decrypt.c` at clang 19 -O3. Nothing matches the YODO-style signature.
`gen_e` in encrypt.c gets fully SIMD-vectorised. Gauss elimination in
pk_gen.c uses `bt`/`setb`, not a cmp/jne chain.
