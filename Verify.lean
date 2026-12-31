import MathsFactory

/-!
Run `lake env lean Verify.lean` after `lake build`.

Each line restates one claim exactly as it is defined in the matching `Statement.lean`, and Lean
accepts the proof. `#print axioms` should list only `propext`, `Classical.choice` and
`Quot.sound`, the standard axioms of Lean and Mathlib. It must not list `sorryAx`, which would
mean an unfinished proof.
-/

theorem A347095_proved : MathsFactory.OeisA347095.Claim := MathsFactory.OeisA347095.proof
theorem A319478_proved : MathsFactory.OeisA319478.Claim := MathsFactory.OeisA319478.proof
theorem A347091_proved : MathsFactory.OeisA347091.Claim := MathsFactory.OeisA347091.proof
theorem A293390_proved : MathsFactory.OeisA293390.Claim := MathsFactory.OeisA293390.proof
theorem A391734_proved : MathsFactory.OeisA391734.Claim := MathsFactory.OeisA391734.proof
theorem A393124_proved : MathsFactory.OeisA393124.Claim := MathsFactory.OeisA393124.proof
theorem A266620_proved : MathsFactory.OeisA266620.Claim := MathsFactory.OeisA266620.proof
#print axioms A347095_proved
#print axioms A319478_proved
#print axioms A347091_proved
#print axioms A293390_proved
#print axioms A391734_proved
#print axioms A393124_proved
#print axioms A266620_proved
