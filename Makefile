.PHONY: all lean coq verify clean

all: lean

lean:
	export PATH="$$HOME/.elan/bin:$$PATH"; lake build

coq:
	@echo "Coq not installed in this environment; skeleton in coq/ provided."
	@echo "Install Coq and run: coq_makefile -f coq/_CoqProject -o coq/Makefile && make -C coq"

verify: lean
	@echo "Lean verification complete. See audit/VERIFICATION-RECEIPT.md"
	@export PATH="$$HOME/.elan/bin:$$PATH"; LEAN_PATH=.lake/build/lib lean --stdin <<'EOF'
import SnapkittyFormalization
#print axioms SequenceValidation.L500_score_test3_canonical
EOF

clean:
	lake clean
	rm -rf coq/*.vo coq/*.glob coq/*.v.d
