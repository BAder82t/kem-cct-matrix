# PQClean HQC-128 clean impl - provenance

The files in this directory are a verbatim snapshot of PQClean's
`crypto_kem/hqc-128/clean/` taken on 2026-04-09.

Upstream: https://github.com/PQClean/PQClean
Snapshot commit: 3730b32 (from a shallow clone of master on 2026-04-09)
Path in upstream: crypto_kem/hqc-128/clean/

## What's here

26 files copied directly from upstream with no modifications:

- api.h, parameters.h, domains.h, namespace.h
- gf2x.c, gf2x.h (the subject of this whole repo)
- code.c, code.h
- fft.c, fft.h
- gf.c, gf.h
- hqc.c, hqc.h
- kem.c
- parsing.c, parsing.h
- reed_muller.c, reed_muller.h
- reed_solomon.c, reed_solomon.h
- shake_ds.c, shake_ds.h
- shake_prng.c, shake_prng.h
- vector.c, vector.h

Plus this PROVENANCE.md, which is the only file not from upstream.

## Licence

PQClean source files carry their own per-file licence headers. Most of
HQC is public domain or CC0. Check each file's header for the
authoritative statement. Nothing in this directory is Apache-2.0 like
the rest of this repo.

## Why vendor it

Two reasons. First, the experiments need a specific snapshot of the
upstream source so the measurements stay reproducible even if PQClean
master moves. Second, this repo's `.gitignore` blocks `src/` so people
who clone kem-cct-matrix don't accidentally download a 95 MB
full-upstream clone for one file they actually need.

If upstream fixes the issue described in this repo (for example by
replacing `base_mul` with a `__builtin_ct_select`-based version that
defeats InstCombine), this directory should be re-snapshotted and the
measurements re-run.
