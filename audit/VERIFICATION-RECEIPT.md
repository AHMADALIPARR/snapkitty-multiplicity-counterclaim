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

## Additional closure (this increment)
- L504: Generator (3,6) on curve mod 97 — proved by native_decide.
- L505: Inverse of 2 mod 97 exists — proved by native_decide.
- Spectral projection claim remains open; no fabricated operator.

## Additional increment (2026-11-30)

Closed PD-M01 through PD-M06 (Mythos 14-round manifest) and concrete elliptic double steps L506–L510.
All proved by native_decide or rfl. Zero sorry. Zero custom axioms.

Open: private-repo SF-026 items (trust_scalar et al.) and undisclosed 14R empirical bounds.
