# Verification Receipt

## Environment
- Lean 4.14.0 (elan)
- Zero external dependencies (Init only)
- No Mathlib
- No Python
- No Coq in this increment (Coq sources provided as skeleton; compiler not installed)

## Build
```
lake build
Build completed successfully.
```

## Axioms (via #print axioms)
- L500_score_test3_canonical: [Lean.ofReduceBool]
- L501_normative_aborts: [Lean.ofReduceBool]
- L502_alloy_run_satisfiable: [propext]
- L503_universal_spectral_bound_false: [propext]

No custom axioms. No sorry. No Admitted.

## Coverage
- Python sequence validation: fully translated and proved for canonical Test 3.
- Alloy counter-model: translated; satisfiability and universal falsity machine-checked.
- MATLAB and original Mathlib Lean files: registered as open proof debt; originals preserved immutable.

## Fresh-clone status
This receipt is for the local worktree. Remote publication and independent fresh-clone verification remain to be performed by the repository owner.
