# measurements

Reference outputs from the experiments documented in `../docs/findings.md`.
These are committed so someone reproducing the work can diff their own
outputs against a known-good set.

## File naming

Assembly dumps (`-S` output from `clang` or `gcc`):

```
<algo>_<os>_<compiler>_<opt>[_nocmovconv].s
```

- `algo` is `gf2x` for the HQC base mul, `bike_gf2x` for the BIKE base
  mul, `mc_<file>` for Classic McEliece files.
- `os` is blank for Windows clang (historical reason), `linux` for
  docker-hosted sweeps, `arm64-linux` for cross-compiled aarch64.
- `compiler` is `clangN.M.P` or `gcc14`.
- `opt` is `O2` or `O3`.
- `_nocmovconv` means the file was compiled with
  `-mllvm -x86-cmov-converter=false`.

Dudect logs:

```
dudect_<host-os>-<compiler>_<opt>[_nocmovconv][_seed<byte>].log
```

- `<host-os>` is `win` for Windows.
- `<byte>` is the fixed-secret XOR base (see `KEMCCT_FIXED_SECRET` in
  `harness/dudect_hqc_pqclean_wrapper.c`).

Reproducibility reruns from earlier sessions use the older
`repro_<compiler>_<opt>[_nocmovconv]_seed<byte>.log` naming.

Performance benchmark outputs:

```
perf_vect_mul_<build>.log
```

## Summary by category

- 72 `gf2x_*.s` files across clang 14..22, linux + windows targets,
  O2 + O3, plus 16 `_nocmovconv` variants and 8 arm64 cross-compiled
  cells.
- 16 `bike_gf2x_*.s` files (4 clang versions x 2 opt levels x with and
  without the flag).
- 5 `mc_*.s` files (Classic McEliece arithmetic files at clang 19 -O3,
  scanned to confirm the YODO signature is absent).
- 3 `disasm_*.txt` objdump dumps of full harness binaries, used during
  the initial mechanism investigation.
- 10 dudect logs (`dudect_*`) and 12 reproducibility reruns (`repro_*`).
- 3 performance logs (`perf_vect_mul_*`).
- 1 per-nibble oracle log (`per_nibble_oracle_run1.log`).
- 1 Windows provenance note (`windows-provenance.txt`).

Total: about 120 files, 2.7 MB. Intentionally all text so diffs work.

## How these were produced

See `../docs/reproduction.md` for the exact commands. The short
version: assembly dumps from `silkeh/clang:N` docker containers,
dudect logs from locally-built harnesses on a Windows 11 x86-64 box,
arm64 assembly from a custom docker image that adds the arm64
cross-libc on top of the silkeh base.

## What to diff against

If you re-run the commands in `docs/reproduction.md` on your own
machine, your assembly cells should match these byte-for-byte modulo
register allocation. The `cmove` and `jne` counts should match
exactly. Your dudect max-t values will differ in magnitude (dudect is
machine-sensitive) but the qualitative result should hold: unpatched
is "definitely not constant time," patched is "maybe constant time,"
with a two-to-three-order-of-magnitude gap.
