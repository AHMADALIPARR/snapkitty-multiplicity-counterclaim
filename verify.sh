#!/usr/bin/env bash
set -euo pipefail
export PATH="$HOME/.elan/bin:$PATH"
cd "$(dirname "$0")"
echo "=== Lean build ==="
lake build
echo "=== Axiom inspection ==="
LEAN_PATH=.lake/build/lib lean --stdin <<'EOF'
import SnapkittyFormalization
#print axioms SequenceValidation.L500_score_test3_canonical
#print axioms SequenceValidation.L501_normative_aborts
#print axioms AlloyCounter.L502_alloy_run_satisfiable
#print axioms AlloyCounter.L503_universal_spectral_bound_false
EOF
echo "=== Verification complete ==="
cat audit/VERIFICATION-RECEIPT.md
