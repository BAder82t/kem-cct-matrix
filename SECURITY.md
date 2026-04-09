# Security

## Reporting

If you've found something in this repo that you think is a real
vulnerability (as opposed to the one the repo is already about), email
the maintainer (see `CITATION.cff` for contact) instead of opening a
public issue. Coordinated disclosure windows are typically 30 to 90
days.

## Scope of the known issue

This repository documents a compiler-induced timing leak in PQClean
HQC-128's `base_mul`. The vulnerability class is not new: it's the same
one Schneider and Geimer 2024 call "compilers breaking constant-time
code," and Lai et al. 2025 (eprint 2025/2162) already demonstrated a
single-trace attack on HQC that exploits it. What this repo adds is an
empirical scope table across nine clang versions and two operating
systems, plus a one-flag mitigation that works on every tested version.

The mitigation is `-mllvm -x86-cmov-converter=false` added to CFLAGS
when building HQC with clang on x86-64. The repo includes a CI gate
(`scripts/check_pqc_ct.sh`) that catches the regression.

## What to do if you consume PQClean HQC

1. Check whether you ship clang-built HQC binaries on x86-64.
2. If yes, rebuild with the flag. The flag is a no-op on gcc, a no-op
   on non-x86, a no-op on clang on arm64, and a 3x speedup on clang on
   x86-64.
3. Run the CI gate in your build pipeline.
4. Track the upstream `__builtin_ct_select` effort (landed in LLVM 22,
   opt-in, requires source changes) as the long-term fix.

## Disclosure status

Under coordinated disclosure with PQClean and liboqs at time of repo
release. See the paper for details.
