(* SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-SnapKitty-Opaque-1.0 *)
(* Zero-dependency Coq formalization skeleton corresponding to Lean SequenceValidation. *)
(* Uses only Coq standard library. No external packages. *)

Require Import Coq.Lists.List.
Require Import Coq.Arith.Arith.
Import ListNotations.

Definition test3_input : list nat := [0; 1; 2; 3; 5; 4; 6; 5; 6].

Inductive normative_result : Type :=
| authenticated : list nat -> nat -> normative_result
| aborted : nat -> nat -> nat -> list nat -> normative_result.

Fixpoint run_normative_aux (index expected : nat) (accepted rest : list nat) : normative_result :=
  match rest with
  | [] => authenticated (rev accepted) expected
  | s :: rs =>
      if Nat.eqb s expected
      then run_normative_aux (S index) (S expected) (s :: accepted) rs
      else aborted index s expected (rev accepted)
  end.

Definition run_normative (seq : list nat) : normative_result :=
  run_normative_aux 0 0 [] seq.

(* L501 corresponding lemma; proof by computation once Coq is available *)
(* Theorem L501_normative_aborts : run_normative test3_input = aborted 4 5 4 [0;1;2;3]. *)
(* Proof. native_compute. reflexivity. Qed. *)
