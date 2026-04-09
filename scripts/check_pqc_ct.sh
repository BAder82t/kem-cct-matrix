#!/usr/bin/env bash
#
# check_pqc_ct.sh
#
# Compiles a C source with clang -S and looks for a secret-dependent
# branch chain following a `shr ..., cl` (the secret-nibble extraction
# shape). Exits 1 if the chain is present, 0 otherwise.
#
# Usage:
#   ./check_pqc_ct.sh <source.c> <clang> [cflags...]
#
# Examples:
#   # Expected to fail (leaky path detected):
#   ./check_pqc_ct.sh algos/hqc-pqclean/gf2x.c clang -O3 -I algos/hqc-pqclean
#
#   # Expected to pass (cmov-converter pass disabled):
#   ./check_pqc_ct.sh algos/hqc-pqclean/gf2x.c clang -O3 -I algos/hqc-pqclean \
#       -mllvm -x86-cmov-converter=false
#
# Two counts are computed:
#
#   tier1 (diagnostic)  total je+jne in the whole .s. Reported but does
#                       not vote, because karatsuba's recursion control
#                       emits ~25-35 unrelated branches even when base_mul
#                       itself is clean.
#
#   tier2 (decision)    je+jne inside a 60-line window after each
#                       `shr ..., cl`. That shape is unique to the
#                       base_mul secret-nibble extraction. Clean builds
#                       have 0 or 1; leaky builds have 9-13.
#
# Calibrated against the HQC/BIKE/McEliece/gcc sweep in measurements/.

set -euo pipefail

SRC="${1:?usage: check_pqc_ct.sh <source.c> <clang> [cflags...]}"
CLANG="${2:?usage: check_pqc_ct.sh <source.c> <clang> [cflags...]}"
shift 2
CFLAGS=("$@")

if [[ ! -f "$SRC" ]]; then
  echo "ERROR: source not found: $SRC" >&2
  exit 2
fi

ASM_FILE=$(mktemp -t kemcct.XXXXXX.s)
trap 'rm -f "$ASM_FILE"' EXIT

# 1. Compile to assembly. Use -masm=intel for portability of the regex.
"$CLANG" "${CFLAGS[@]}" -std=c99 -S -masm=intel "$SRC" -o "$ASM_FILE"

# 2. Tier 1: total secret-dependent equality-branch count.
#    At -O3 clang emits `jne` chains; at -O2 it emits `je` chains. Both are
#    secret-dependent equality branches. Count both.
TIER1_JE_JNE=$(grep -cE '^[[:space:]]*j(e|ne)[[:space:]]' "$ASM_FILE" || true)
TIER1_FLOOR=24  # clean cells: ~12-22 (recursion control); leaky: 28-58

# 3. Tier 2: count je/jne instructions that appear within 60 lines AFTER a
#    `shr ..., cl` (the secret-nibble extraction). The window is generous
#    because clang's assembly inserts `.LBB*:` labels and `# %bb.N:` comment
#    pseudo-labels mid-chain — we cannot use "first non-indented line" as the
#    window-close signal. Instead we use a fixed line budget.
#    Any count >= 2 in this window is a YODO-style secret-dependent chain.
#    We use POSIX bracket classes for portability between awk implementations.
TIER2_CHAIN_JNE=$(awk '
  /^[[:space:]]*shr[[:space:]].*,[[:space:]]*cl[[:space:]]*$/ {
    window = 60; next
  }
  window > 0 {
    if ($0 ~ /^[[:space:]]*j(e|ne)[[:space:]]/) chain++
    window--
  }
  END { print chain+0 }
' "$ASM_FILE")
TIER2_FLOOR=2  # generous slack for unrelated jne in the window

# 4. Diagnostics — always print, useful in CI logs.
echo "[check_pqc_ct] source             : $SRC"
echo "[check_pqc_ct] clang              : $CLANG"
echo "[check_pqc_ct] cflags             : ${CFLAGS[*]}"
echo "[check_pqc_ct] tier1 je+jne total : $TIER1_JE_JNE   (floor: $TIER1_FLOOR)"
echo "[check_pqc_ct] tier2 chain je/jne : $TIER2_CHAIN_JNE   (floor: $TIER2_FLOOR)"

# Verdict: tier 2 votes, tier 1 is diagnostic only.
# Calibration (measurements/):
#   HQC unpatched -O3         tier2=13  FAIL
#   HQC unpatched -O2         tier2= 9  FAIL
#   HQC patched   -O3         tier2= 0  PASS
#   HQC patched   -O2         tier2= 0  PASS
#   BIKE -O3      (SSE2)      tier2= 0  PASS
#   HQC gcc14     -O3 (SSE2)  tier2= 1  PASS (below floor of 2)
fail=0
if (( TIER2_CHAIN_JNE > TIER2_FLOOR )); then
  echo "[check_pqc_ct] FAIL: tier 2 ($TIER2_CHAIN_JNE secret-nibble je/jne > $TIER2_FLOOR)"
  fail=1
fi
if (( fail == 1 )); then
  echo "[check_pqc_ct] VERDICT: LEAKY (YODO-class compiler-induced timing leak)"
  echo "[check_pqc_ct] mitigation: add '-mllvm -x86-cmov-converter=false' to your CFLAGS"
  exit 1
fi
echo "[check_pqc_ct] VERDICT: CLEAN (no YODO-class signature detected)"
exit 0
