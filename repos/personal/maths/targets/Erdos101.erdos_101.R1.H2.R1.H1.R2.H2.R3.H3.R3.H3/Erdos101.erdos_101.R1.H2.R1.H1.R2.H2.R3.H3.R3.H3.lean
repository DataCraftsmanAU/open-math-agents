import OMAReductions.R_Erdos101_erdos_101_R1_H2_R1_H1_R2_H2_R3_H3_R3
-- Adapted for Erdos101.erdos_101.R1.H2.R1.H1.R2.H2.R3.H3.R3.H3 from the merged proof proofs/Erdos101.erdos_101.R1.H2.R1.H1.R2.H1.R2.H3.R3.H3.lean (same hypothesis, Apache-2.0); credits below are kept.

open MvPolynomial

theorem OMA.solution : OMA.R_Erdos101_erdos_101_R1_H2_R1_H1_R2_H2_R3_H3_R3.H3 := by
  intro F
  conv_lhs => rw [F.as_sum, map_sum]
  refine totalDegree_finsetSum_le fun m hm => ?_
  rw [pderiv_monomial]
  refine (totalDegree_monomial_le _ _).trans (le_trans ?_ (le_totalDegree hm))
  rw [Finsupp.sum_fintype _ _ (fun _ => rfl), Finsupp.sum_fintype _ _ (fun _ => rfl)]
  exact Finset.sum_le_sum fun j _ => by simp [Finsupp.tsub_apply]
