import OMAReductions.R_Erdos7_erdos_7_R1_H1_R1
import Mathlib

-- Reduction Erdos7.erdos_7.R1.H1.R1.H2.R2 of step Erdos7.erdos_7.R1.H1.R1.H2
-- Credit: @DataCraftsmanAU

/-!
# Covering by residue classes: reduce to prime moduli

The step says that no assignment of residues to a finite set of moduli that are all odd and
coprime to three can cover the integers. This splits it at the point where the arithmetic of the
moduli enters, leaving one deep leaf and one elementary one.

* `H1` is the case where every modulus is prime: residue classes at primes above three never
  cover `ℤ`, even when the same prime is used with several residues. This is Hough's theorem
  (arXiv:1703.02133, Theorem 1) in the form Zudilin asked for it, and it is the whole analytic
  content of the step.
* `H2` is the elementary passage from composite moduli to prime ones: a cover by classes
  `x ≡ r d (mod d)` gives a cover by classes at one prime divisor of each `d`. It is one line
  with `Nat.minFac`, and the lemma `exists_prime_lift` below proves it, so the leaf is stated at
  the strength it is used at and no further.

The fold from the merged reduction (BBMST distortion) works with prime powers inside its analytic
leaf; this one moves them out, so the two routes to the step are independent.
-/

namespace OMA.R_Erdos7_erdos_7_R1_H1_R1_H2_R2

/-- Classes at primes above three do not cover the integers. -/
def H1 : Prop := ∀ P : Finset (ℕ × ℤ),
  (∀ q ∈ P, q.1.Prime ∧ Odd q.1 ∧ ¬ 3 ∣ q.1) →
  ∃ z : ℤ, ∀ q ∈ P, ¬ (q.1 : ℤ) ∣ z - q.2

/-- One prime divisor of each modulus carries any cover the moduli carry. -/
def H2 : Prop := ∀ (D : Finset ℕ) (r : ℕ → ℤ), (∀ d ∈ D, 1 < d) →
  ∃ P : Finset (ℕ × ℤ),
    (∀ q ∈ P, ∃ d ∈ D, q.1.Prime ∧ q.1 ∣ d ∧ (q.1 : ℤ) ∣ r d - q.2) ∧
    (∀ x : ℤ, (∃ d ∈ D, (d : ℤ) ∣ x - r d) → ∃ q ∈ P, (q.1 : ℤ) ∣ x - q.2)

/-- The passage to prime moduli: keep one prime divisor of every modulus, and reduce the residue
modulo it. A class covers a subsequence of the class at its prime divisor, so a cover survives. -/
lemma exists_prime_lift {D : Finset ℕ} (hD : ∀ d ∈ D, 1 < d) (r : ℕ → ℤ) :
    ∃ P : Finset (ℕ × ℤ),
      (∀ q ∈ P, ∃ d ∈ D, q.1.Prime ∧ q.1 ∣ d ∧ (q.1 : ℤ) ∣ r d - q.2) ∧
      (∀ x : ℤ, (∃ d ∈ D, (d : ℤ) ∣ x - r d) → ∃ q ∈ P, (q.1 : ℤ) ∣ x - q.2) := by
  classical
  let f : { d // d ∈ D } → ℕ × ℤ :=
    fun d => (Nat.minFac d.val, r d.val % (Nat.minFac d.val : ℤ))
  refine ⟨Finset.image f Finset.univ, ?_, ?_⟩
  · intro q hq
    obtain ⟨d, _, rfl⟩ := Finset.mem_image.mp hq
    refine ⟨d.val, d.prop, Nat.minFac_prime (hD d.val d.prop), Nat.minFac_dvd d.val, ?_⟩
    have h := Int.emod_add_ediv (r d.val) (Nat.minFac d.val : ℤ)
    exact ⟨r d.val / (Nat.minFac d.val : ℤ), by linarith⟩
  · intro x hx
    obtain ⟨d, hd, hdiv⟩ := hx
    refine ⟨f ⟨d, hd⟩, Finset.mem_image_of_mem _ (Finset.mem_univ _), ?_⟩
    have hres : (Nat.minFac d : ℤ) ∣ r d - r d % (Nat.minFac d : ℤ) := by
      have h := Int.emod_add_ediv (r d) (Nat.minFac d : ℤ)
      exact ⟨r d / (Nat.minFac d : ℤ), by linarith⟩
    exact dvd_add (Int.coeNat_dvd.mpr (Nat.minFac_dvd d) |>.trans hdiv) hres

theorem main : H1 → H2 → OMA.R_Erdos7_erdos_7_R1_H1_R1.H2 := by
  intro h1 h2 D r hD
  obtain ⟨P, hP, hcov⟩ := h2 D r fun d hd => (hD d hd).1
  have hPR : ∀ q ∈ P, q.1.Prime ∧ Odd q.1 ∧ ¬ 3 ∣ q.1 := by
    intro q hq
    obtain ⟨d, hd, hpr, hpd, _⟩ := hP q hq
    obtain ⟨-, hodd, h3⟩ := hD d hd
    have h2q : q.1 ≠ 2 := by
      intro h
      exact (Nat.not_even_iff_odd.mpr hodd) (even_iff_two_dvd.mpr (by rwa [h] at hpd))
    rcases Nat.Prime.eq_two_or_odd hpr with heq | ho
    · exact absurd heq h2q
    · refine ⟨hpr, ho, fun h => h3 (dvd_trans h hpd)⟩
  obtain ⟨z, hz⟩ := h1 P hPR
  refine ⟨z, fun d hd hdiv => ?_⟩
  obtain ⟨q, hq, hqz⟩ := hcov z ⟨d, hd, hdiv⟩
  exact hz q hq hqz

end OMA.R_Erdos7_erdos_7_R1_H1_R1_H2_R2
