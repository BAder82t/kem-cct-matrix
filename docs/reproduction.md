# Reproducing the measurements

Requires Docker (for the clang version sweep) and either clang or gcc
on the host (for building the dudect harness and the benchmark). No
other installs.

The assembly sweep runs in one-shot `silkeh/clang:N` containers, so
you don't need to install eight versions of clang on your host. The
harness and benchmark need a local compiler because they link against
libc.

## 1. The single-cell smoke test

```sh
docker run --rm \
    -v "$PWD/algos/hqc-pqclean:/src:ro" \
    -v "$PWD/measurements:/out" \
    silkeh/clang:19 \
    sh -c 'clang -O3 -std=c99 -S -masm=intel -I /src /src/gf2x.c -o /out/one_cell.s'
```

Count the leak signature:

```sh
grep -cE '^\s*cmove\s' measurements/one_cell.s   # expect 15
grep -cE '^\s*jne\s'   measurements/one_cell.s   # expect 25-29
```

Now with the flag:

```sh
docker run --rm \
    -v "$PWD/algos/hqc-pqclean:/src:ro" \
    -v "$PWD/measurements:/out" \
    silkeh/clang:19 \
    sh -c 'clang -O3 -mllvm -x86-cmov-converter=false \
               -std=c99 -S -masm=intel -I /src /src/gf2x.c \
               -o /out/one_cell_patched.s'

grep -cE '^\s*cmove\s' measurements/one_cell_patched.s   # expect 30
grep -cE '^\s*jne\s'   measurements/one_cell_patched.s   # expect 14-17
```

## 2. Full clang version sweep (Linux, in Docker)

Sweeps clang 14 through 21, both optimisation levels, both with and
without the flag. Writes 32 .s files to `measurements/`.

```sh
for v in 14 15 16 17 18 19 20 21; do
  docker pull silkeh/clang:$v
  for opt in O2 O3; do
    for flag in "" "-mllvm -x86-cmov-converter=false"; do
      tag=$(echo "$flag" | grep -q cmov && echo _nocmovconv || echo "")
      docker run --rm \
        -v "$PWD/algos/hqc-pqclean:/src:ro" \
        -v "$PWD/measurements:/out" \
        silkeh/clang:$v sh -c \
        "clang -$opt $flag -std=c99 -S -masm=intel \
         -I /src /src/gf2x.c \
         -o /out/gf2x_linux-clang${v}_${opt}${tag}.s"
    done
  done
done
```

Pulling the eight images takes a few minutes. Each compile is under
one second. End result: 32 files in measurements/.

## 3. Full clang version sweep, tabulate

```sh
printf "%-30s %7s %6s %8s\n" compiler cmove jne status
for f in measurements/gf2x_linux-clang{14,15,16,17,18,19,20,21}_{O2,O3}*.s; do
  name=$(basename "$f" .s)
  cmove=$(grep -cE '^\s*cmove\s' "$f")
  jne=$(grep -cE '^\s*jne\s' "$f")
  if [[ $cmove -ge 28 ]]; then status=clean
  elif [[ $cmove -ge 14 && $jne -ge 12 ]]; then status=leaky
  else status=other
  fi
  printf "%-30s %7d %6d %8s\n" "$name" "$cmove" "$jne" "$status"
done
```

Expected output: every row without `_nocmovconv` shows cmove=15 jne>=13
(leaky). Every row with `_nocmovconv` shows cmove=30 jne<=17 (clean).

## 4. arm64 cross-compile sweep

Build a one-shot image on top of `silkeh/clang:N` that has
arm64-cross-libc installed, then cross-compile:

```sh
cat > /tmp/Dockerfile.arm64 << 'EOF'
ARG CLANG_VER=19
FROM silkeh/clang:${CLANG_VER}
RUN apt-get update -qq && \
    DEBIAN_FRONTEND=noninteractive apt-get install -qq -y \
      libc6-dev-arm64-cross gcc-aarch64-linux-gnu && \
    rm -rf /var/lib/apt/lists/*
EOF

for v in 14 17 19 21; do
  docker build --build-arg CLANG_VER=$v -t kemcct/clang${v}-arm64 \
    -f /tmp/Dockerfile.arm64 /tmp
  for opt in O2 O3; do
    docker run --rm \
      -v "$PWD/algos/hqc-pqclean:/src:ro" \
      -v "$PWD/measurements:/out" \
      kemcct/clang${v}-arm64 sh -c \
      "clang --target=aarch64-linux-gnu \
         --sysroot=/usr/aarch64-linux-gnu \
         -isystem /usr/aarch64-linux-gnu/include \
         -$opt -std=c99 -S -I /src /src/gf2x.c \
         -o /out/gf2x_arm64-linux-clang${v}_${opt}.s"
  done
done
```

Scan for the x86 signature (there should be none):

```sh
for f in measurements/gf2x_arm64-linux-clang*.s; do
  csel=$(grep -cE '^\s*csel\s' "$f")
  bne=$(grep -cE '^\s*b\.ne\s' "$f")
  printf "%s csel=%d b.ne=%d\n" "$(basename $f)" "$csel" "$bne"
done
```

Expected: every row has csel >= 3 (many of them are SIMD-vectorised
cmeq + csel tails), and every `b.ne` is a loop-control branch.

## 5. Dudect, on the host

Dudect needs a linker and libc, so it runs on the host, not in a
container. Linux:

```sh
clang-19 -O3 \
    -I algos/hqc-pqclean -I external/dudect \
    harness/dudect_hqc_pqclean_wrapper.c algos/hqc-pqclean/gf2x.c \
    -o /tmp/dudect_unpatched
clang-19 -O3 -mllvm -x86-cmov-converter=false \
    -I algos/hqc-pqclean -I external/dudect \
    harness/dudect_hqc_pqclean_wrapper.c algos/hqc-pqclean/gf2x.c \
    -o /tmp/dudect_patched

/tmp/dudect_unpatched   # expect early exit with max t near +1000 to +2000
/tmp/dudect_patched     # expect 30 batches to completion, max t < 4
```

Windows (mingw clang needs `-lbcrypt` for the Windows randombytes port
in `external/dudect/dudect.h`):

```sh
clang -O3 \
    -I algos/hqc-pqclean -I external/dudect \
    harness/dudect_hqc_pqclean_wrapper.c algos/hqc-pqclean/gf2x.c \
    -o binaries/harness/dudect_unpatched.exe -lbcrypt
```

`KEMCCT_FIXED_SECRET=0x5A ./binaries/harness/dudect_unpatched.exe` runs
with a fixed secret of your choice so you can re-run with different
values and confirm the leak isn't seed-specific.

## 6. Per-nibble oracle

Builds one binary per nibble position (0..15). Runs independently so
each binary isolates one position.

```sh
for pos in 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15; do
  clang -O3 -DTARGET_NIBBLE_POS=$pos \
      -I algos/hqc-pqclean \
      harness/per_nibble_oracle.c \
      -o /tmp/oracle_pos${pos}_unpatched -lbcrypt
  clang -O3 -mllvm -x86-cmov-converter=false -DTARGET_NIBBLE_POS=$pos \
      -I algos/hqc-pqclean \
      harness/per_nibble_oracle.c \
      -o /tmp/oracle_pos${pos}_patched -lbcrypt
done

for pos in 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15; do
  u=$(/tmp/oracle_pos${pos}_unpatched pos${pos}u | grep -oE 'max_t=[0-9.]+' | cut -d= -f2)
  p=$(/tmp/oracle_pos${pos}_patched   pos${pos}p | grep -oE 'max_t=[0-9.]+' | cut -d= -f2)
  printf "pos=%2d unpatched=%8s  patched=%8s\n" "$pos" "$u" "$p"
done
```

Expected: position 0 shows small t on both builds. Positions 1..15
show large t (above 7, usually above 10) on the unpatched build and
small t (below 4) on the patched build.

## 7. Benchmark

```sh
clang -O3                                       \
    -I algos/hqc-pqclean \
    harness/bench_vect_mul.c algos/hqc-pqclean/gf2x.c \
    -o /tmp/bench_unpatched
clang -O3 -mllvm -x86-cmov-converter=false      \
    -I algos/hqc-pqclean \
    harness/bench_vect_mul.c algos/hqc-pqclean/gf2x.c \
    -o /tmp/bench_patched
gcc -O3                                         \
    -I algos/hqc-pqclean \
    harness/bench_vect_mul.c algos/hqc-pqclean/gf2x.c \
    -o /tmp/bench_gcc

/tmp/bench_unpatched unpatched
/tmp/bench_patched patched
/tmp/bench_gcc gcc
```

Each run takes roughly 15 seconds and prints a one-line summary. The
patched run should be about 3x faster than unpatched and about 2x
faster than gcc.

## 8. CI gate on the current source

```sh
./scripts/check_pqc_ct.sh algos/hqc-pqclean/gf2x.c clang-19 \
    -O3 -I algos/hqc-pqclean
# exit 1, VERDICT: LEAKY

./scripts/check_pqc_ct.sh algos/hqc-pqclean/gf2x.c clang-19 \
    -O3 -mllvm -x86-cmov-converter=false -I algos/hqc-pqclean
# exit 0, VERDICT: CLEAN
```
