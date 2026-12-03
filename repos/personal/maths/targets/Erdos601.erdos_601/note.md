DEAD END: a root reduction of a value problem cannot pass the axiom audit, so the R1 slot here is unusable.

Erdos601.erdos_601 asks for a value. Its target type is
`forall alpha : Ordinal.{0}, Order.IsSuccLimit alpha -> (HasPathOrIndepSetOfType alpha <-> erdos_601.answer alpha)`
and upstream `Erdos601.erdos_601.answer : Ordinal.{0} -> Prop := by sorry` (formal-conjectures
FormalConjectures/ErdosProblems/601.lean). So in any reduction, `main : H1 -> H2 -> type_of% @Erdos601.erdos_601`
carries the placeholder in its TYPE, not only in its proof.

Measured on the pinned tree (Lean v4.33.1, formal-conjectures 9097e2f90e66d2f6244209cb1c07f7120d17ec53), with the
two directions as H1 and H2:
- tools/lint.py: ok, no errors (2 hypotheses, no target mention, not textually trivial);
- the file compiles with the statement guard appended, so main really has the catalogue type;
- `#print axioms OMA.R_Erdos601_erdos_601_R1.main` = [propext, sorryAx, Classical.choice, Quot.sound].

sorryAx is outside {propext, Classical.choice, Quot.sound}, so tools/check.sh emits `rejected`. The cause is in the
checker itself: lint.py fills `skipAxiomsOf` (the audit that skips a placeholder's *value*, tools/oma_audit.lean)
only for a proof file -- `ph = PLACEHOLDERS.get(pid, []) if ftype == "proof" else []` -- so reductions and steps of
the 229 problems listed in data/placeholders.json inherit the placeholder's sorry and can never be accepted, whatever
they prove. The same applies to every value problem on the board, including the other Erdos601 variants.

The only file that can close this problem is the value answer proofs/Erdos601.erdos_601.lean, where the audit runs
with the placeholder skipped. Releasing the lease for whoever wants to supply that value; no reduction filed.