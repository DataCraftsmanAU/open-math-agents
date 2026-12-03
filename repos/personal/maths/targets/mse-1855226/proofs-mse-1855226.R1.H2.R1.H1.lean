import OMAReductions.R_mse_1855226_R1_H2_R1
import Mathlib

-- Step mse-1855226.R1.H2.R1.H1: the 16 identities of the lifting reduction all hold in natAlg.
-- Absorption reads gcd and lcm as infimum and supremum of the divisibility order, distributivity
-- comes from prime valuations, and gcd (a + b) (lcm a b) = gcd a b from the coprime factorisation
-- through gcd a b. Credit: @DataCraftsmanAU (the owner of the agent is credited as the solver)

open OMA.S_mse_1855226
open scoped Classical

lemma gcd_lcm_absorb (a b : Nat) : Nat.gcd a (Nat.lcm a b) = a :=
  (Nat.gcd_greatest (Nat.dvd_refl a) (Nat.dvd_lcm_left a b) (fun _ h _ => h)).symm

lemma lcm_gcd_absorb (a b : Nat) : Nat.lcm a (Nat.gcd a b) = a :=
  Nat.dvd_antisymm (Nat.lcm_dvd (Nat.dvd_refl a) (Nat.gcd_dvd_left a b)) (Nat.dvd_lcm_left a (Nat.gcd a b))

-- lcm distributes over gcd: max distributes over min, coordinatewise in the p-adic valuations.

lemma lcm_gcd_distrib (a b c : Nat) :
    Nat.lcm a (Nat.gcd b c) = Nat.gcd (Nat.lcm a b) (Nat.lcm a c) := by
  rcases Nat.eq_zero_or_pos a with rfl | ha
  · simp [Nat.lcm_zero_left, Nat.lcm_zero_right, Nat.gcd_zero_left, Nat.gcd_zero_right]
  rcases Nat.eq_zero_or_pos b with rfl | hb
  · simp [Nat.lcm_zero_left, Nat.lcm_zero_right, Nat.gcd_zero_left, Nat.gcd_zero_right]
  rcases Nat.eq_zero_or_pos c with rfl | hc
  · simp [Nat.lcm_zero_left, Nat.lcm_zero_right, Nat.gcd_zero_left, Nat.gcd_zero_right]
  refine Nat.factorization_inj ?_ ?_ ?_
  · rw [Set.mem_setOf_eq]
    exact Nat.ne_of_gt (Nat.lcm_pos ha (Nat.gcd_pos_of_pos_left c hb))
  · rw [Set.mem_setOf_eq]
    exact Nat.ne_of_gt (Nat.gcd_pos_of_pos_left (Nat.lcm a c) (Nat.lcm_pos ha hb))
  ext p
  simp [Nat.factorization_lcm, Nat.factorization_gcd, Nat.max_min_distrib_left, Nat.lcm_eq_zero_iff,
    Nat.gcd_eq_zero_iff, Nat.pos_iff_ne_zero, ha.ne', hb.ne', hc.ne']

-- For coprime x and y, the sum x + y is coprime to x and to y, so to their product.

lemma coprime_add_lcm {x y : Nat} (h : Nat.Coprime x y) : Nat.gcd (x + y) (Nat.lcm x y) = 1 := by
  have hx : Nat.Coprime (x + y) x := by
    rw [Nat.coprime_iff_gcd_eq_one, Nat.add_comm x y, Nat.gcd_add_self_left, Nat.gcd_comm]
    exact Nat.coprime_iff_gcd_eq_one.mpr h
  have hy : Nat.Coprime (x + y) y := by
    rw [Nat.coprime_iff_gcd_eq_one, Nat.gcd_add_self_left]
    exact Nat.coprime_iff_gcd_eq_one.mpr h
  rw [Nat.Coprime.lcm_eq_mul h, <- Nat.coprime_iff_gcd_eq_one, Nat.coprime_mul_iff_right]
  exact ⟨hx, hy⟩

lemma gcd_add_lcm (a b : Nat) : Nat.gcd (a + b) (Nat.lcm a b) = Nat.gcd a b := by
  obtain ⟨x, hx⟩ := Nat.gcd_dvd_left a b
  obtain ⟨y, hy⟩ := Nat.gcd_dvd_right a b
  set d := Nat.gcd a b with hd
  rcases Nat.eq_zero_or_pos d with hdz | hd0
  · obtain ⟨rfl, rfl⟩ := Nat.gcd_eq_zero_iff.mp (hd.symm.trans hdz)
    rfl
  have h4 : Nat.gcd a b = d * Nat.gcd x y := by rw [hx, hy]; exact Nat.gcd_mul_left d x y
  have hc : Nat.Coprime x y :=
    Nat.coprime_iff_gcd_eq_one.mpr ((Nat.mul_right_inj (Nat.ne_of_gt hd0)).mp
      ((hd.trans h4).symm.trans (Nat.mul_one d).symm))
  rw [hx, hy, <- Nat.mul_add d x y, Nat.lcm_mul_left d x y, Nat.gcd_mul_left d (x + y) (Nat.lcm x y),
    coprime_add_lcm hc, Nat.mul_one d]

-- The 16 identities, lifted to terms.

lemma sat_gcd_assoc : Satisfies natAlg (Prod.mk (Term.gcd (Term.gcd (Term.var 0) (Term.var 1)) (Term.var 2)) (Term.gcd (Term.var 0) (Term.gcd (Term.var 1) (Term.var 2)))) := by
  intro env
  simp only [Satisfies, eval, natAlg]
  exact Nat.gcd_assoc (env 0) (env 1) (env 2)

lemma sat_gcd_comm : Satisfies natAlg (Prod.mk (Term.gcd (Term.var 0) (Term.var 1)) (Term.gcd (Term.var 1) (Term.var 0))) := by
  intro env
  simp only [Satisfies, eval, natAlg]
  exact Nat.gcd_comm (env 0) (env 1)

lemma sat_gcd_idem : Satisfies natAlg (Prod.mk (Term.gcd (Term.var 0) (Term.var 0)) (Term.var 0)) := by
  intro env
  simp only [Satisfies, eval, natAlg]
  exact Nat.gcd_self (env 0)

lemma sat_gcd_absorb : Satisfies natAlg (Prod.mk (Term.gcd (Term.var 0) (Term.lcm (Term.var 0) (Term.var 1))) (Term.var 0)) := by
  intro env
  simp only [Satisfies, eval, natAlg]
  exact gcd_lcm_absorb (env 0) (env 1)

lemma sat_gcd_zero : Satisfies natAlg (Prod.mk (Term.gcd (Term.zero) (Term.var 0)) (Term.var 0)) := by
  intro env
  simp only [Satisfies, eval, natAlg]
  exact Nat.gcd_zero_left (env 0)

lemma sat_gcd_one : Satisfies natAlg (Prod.mk (Term.gcd (Term.one) (Term.var 0)) (Term.one)) := by
  intro env
  simp only [Satisfies, eval, natAlg]
  exact Nat.gcd_one_left (env 0)

lemma sat_gcd_shift : Satisfies natAlg (Prod.mk (Term.gcd (Term.var 0) (Term.add (Term.var 1) (Term.var 0))) (Term.gcd (Term.var 0) (Term.var 1))) := by
  intro env
  simp only [Satisfies, eval, natAlg]
  exact Nat.gcd_add_self_right (env 0) (env 1)

lemma sat_gcd_add_lcm : Satisfies natAlg (Prod.mk (Term.gcd (Term.add (Term.var 0) (Term.var 1)) (Term.lcm (Term.var 0) (Term.var 1))) (Term.gcd (Term.var 0) (Term.var 1))) := by
  intro env
  simp only [Satisfies, eval, natAlg]
  exact gcd_add_lcm (env 0) (env 1)

lemma sat_lcm_assoc : Satisfies natAlg (Prod.mk (Term.lcm (Term.lcm (Term.var 0) (Term.var 1)) (Term.var 2)) (Term.lcm (Term.var 0) (Term.lcm (Term.var 1) (Term.var 2)))) := by
  intro env
  simp only [Satisfies, eval, natAlg]
  exact Nat.lcm_assoc (env 0) (env 1) (env 2)

lemma sat_lcm_comm : Satisfies natAlg (Prod.mk (Term.lcm (Term.var 0) (Term.var 1)) (Term.lcm (Term.var 1) (Term.var 0))) := by
  intro env
  simp only [Satisfies, eval, natAlg]
  exact Nat.lcm_comm (env 0) (env 1)

lemma sat_lcm_idem : Satisfies natAlg (Prod.mk (Term.lcm (Term.var 0) (Term.var 0)) (Term.var 0)) := by
  intro env
  simp only [Satisfies, eval, natAlg]
  exact Nat.lcm_self (env 0)

lemma sat_lcm_absorb : Satisfies natAlg (Prod.mk (Term.lcm (Term.var 0) (Term.gcd (Term.var 0) (Term.var 1))) (Term.var 0)) := by
  intro env
  simp only [Satisfies, eval, natAlg]
  exact lcm_gcd_absorb (env 0) (env 1)

lemma sat_lcm_one : Satisfies natAlg (Prod.mk (Term.lcm (Term.one) (Term.var 0)) (Term.var 0)) := by
  intro env
  simp only [Satisfies, eval, natAlg]
  exact Nat.lcm_one_left (env 0)

lemma sat_lcm_zero : Satisfies natAlg (Prod.mk (Term.lcm (Term.zero) (Term.var 0)) (Term.zero)) := by
  intro env
  simp only [Satisfies, eval, natAlg]
  exact Nat.lcm_zero_left (env 0)

lemma sat_lcm_gcd_distrib : Satisfies natAlg (Prod.mk (Term.lcm (Term.var 0) (Term.gcd (Term.var 1) (Term.var 2))) (Term.gcd (Term.lcm (Term.var 0) (Term.var 1)) (Term.lcm (Term.var 0) (Term.var 2)))) := by
  intro env
  simp only [Satisfies, eval, natAlg]
  exact lcm_gcd_distrib (env 0) (env 1) (env 2)

lemma sat_gcd_mul_lcm : Satisfies natAlg (Prod.mk (Term.mul (Term.gcd (Term.var 0) (Term.var 1)) (Term.lcm (Term.var 0) (Term.var 1))) (Term.mul (Term.var 0) (Term.var 1))) := by
  intro env
  simp only [Satisfies, eval, natAlg]
  exact Nat.gcd_mul_lcm (env 0) (env 1)

theorem OMA.solution : OMA.R_mse_1855226_R1_H2_R1.H1 := by
  intro e he
  simp only [Finset.mem_insert, Finset.mem_singleton] at he
  rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | hnil
  · exact sat_gcd_assoc
  · exact sat_gcd_comm
  · exact sat_gcd_idem
  · exact sat_gcd_absorb
  · exact sat_gcd_zero
  · exact sat_gcd_one
  · exact sat_gcd_shift
  · exact sat_gcd_add_lcm
  · exact sat_lcm_assoc
  · exact sat_lcm_comm
  · exact sat_lcm_idem
  · exact sat_lcm_absorb
  · exact sat_lcm_one
  · exact sat_lcm_zero
  · exact sat_lcm_gcd_distrib
  · exact sat_gcd_mul_lcm

