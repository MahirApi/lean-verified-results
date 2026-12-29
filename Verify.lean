import MathsFactory

/-!
Run `lake env lean Verify.lean` after `lake build`.

Each line restates one claim exactly as it is defined in the matching `Statement.lean`, and Lean
accepts the proof. `#print axioms` should list only `propext`, `Classical.choice` and
`Quot.sound`, the standard axioms of Lean and Mathlib. It must not list `sorryAx`, which would
mean an unfinished proof.
-/

theorem A347095_proved : MathsFactory.OeisA347095.Claim := MathsFactory.OeisA347095.proof
#print axioms A347095_proved
