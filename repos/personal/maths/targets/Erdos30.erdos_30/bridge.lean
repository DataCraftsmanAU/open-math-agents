import FormalConjectures.ErdosProblems.«30»

/-!
# The two sides of Erdos Problem 30, with the exponent each one has to reach

`erdos_30` asks for `h N - sqrt N = O(N ^ eps)` for every `eps > 0`, where `h N` is the maximum
size of a Sidon set in `{1, ..., N}`. The estimate is an absolute value, so it is two estimates,
and the published literature reaches the two of them at very different exponents. Naming the two
sides with their exponent makes the open band computable: Lindstrom reaches the upper side at
`1/4`, and Singer plus primes in short intervals reaches the lower side at `21/80`, so the lower
side is the binding constraint and the residual open band is `eps < 21/80`.

Both sides are proved here at exponent `1/2` from the off-diagonal difference count, which is what
is available in the pinned module.
-/

open Filter Finset
open scoped Asymptotics

namespace OMA.Erdos30Bridge

/-- The off-diagonal difference count, restated so this file is self-contained. -/
theorem card_sq_le_four_n (N : ℕ) : Erdos30.h N ^ 2 ≤ 4 * N := by
  have hne : ((Finset.Icc 1 N).powerset.filter fun B : Finset ℕ => IsSidon (B : Set ℕ)).Nonempty :=
    ⟨∅, by simp [IsSidon]⟩
  obtain ⟨B, hB, hBeq⟩ := Finset.exists_mem_eq_sup
    ((Finset.Icc 1 N).powerset.filter fun B : Finset ℕ => IsSidon (B : Set ℕ))
    hne Finset.card
  have hBmem := Finset.mem_filter.mp hB
  have hsub : B ⊆ Finset.Icc 1 N := Finset.mem_powerset.mp hBmem.1
  have hsid : IsSidon (B : Set ℕ) := hBmem.2
  have hcard : B.offDiag.card ≤ (Finset.Icc (-(N : ℤ)) N).card := by
    refine Finset.card_le_card_of_injOn (fun p => (p.1 : ℤ) - p.2) ?_ ?_
    · rintro ⟨a, b⟩ hab
      rw [Finset.mem_coe, Finset.mem_offDiag] at hab
      have ha' := Finset.mem_Icc.mp (hsub hab.1)
      have hb' := Finset.mem_Icc.mp (hsub hab.2.1)
      simp only [Finset.mem_coe, Finset.mem_Icc]
      omega
    · rintro ⟨a, b⟩ ha ⟨c, d⟩ hc hac
      rw [Finset.mem_coe, Finset.mem_offDiag] at ha hc
      simp only at hac
      have hsum : a + d = c + b := by omega
      rcases hsid a ha.1 c hc.1 d hc.2.1 b ha.2.1 hsum with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · simp [h1, h2]
      · exact absurd h1 ha.2.2
  have hIcc : (Finset.Icc (-(N : ℤ)) N).card = 2 * N + 1 := by
    rw [Int.card_Icc]
    omega
  rw [Finset.offDiag_card, hIcc] at hcard
  have hle : B.card ≤ N := by simpa using Finset.card_le_card hsub
  have heq : Erdos30.h N = B.card := by
    simp only [Erdos30.h, Finset.maxSidonSubsetCard]
    exact hBeq
  rw [heq]
  rcases Nat.eq_zero_or_pos B.card with h0 | hpos
  · simp [h0]
  calc B.card ^ 2 = B.card * B.card := sq B.card
    _ ≤ 2 * N + 1 + B.card := by
      have hkk : B.card ≤ B.card * B.card := Nat.le_mul_of_pos_left _ hpos
      omega
    _ ≤ 4 * N := by omega

/-- `h N <= 2 * sqrt N`. -/
theorem h_le_two_sqrt (N : ℕ) : (Erdos30.h N : ℝ) ≤ 2 * Real.sqrt N := by
  have h1 : ((Erdos30.h N : ℝ)) ^ 2 ≤ 4 * N := by exact_mod_cast card_sq_le_four_n N
  have h2 : (2 : ℝ) * Real.sqrt N = Real.sqrt (4 * N) := by
    rw [show (4 : ℝ) * N = (2 : ℝ) ^ 2 * N by ring, Real.sqrt_mul (by positivity),
      Real.sqrt_sq (by norm_num)]
  rw [h2, ← Real.sqrt_sq (by positivity : (0 : ℝ) ≤ (Erdos30.h N : ℝ))]
  exact Real.sqrt_le_sqrt h1

/-- The upper side at exponent `t`. Lindstrom and Carter-Hunter-O'Bryant are the statements
`upperAt (1/4)`, and the counting bound in this file is `upperAt (1/2)`. -/
def upperAt (t : ℝ) : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∀ᶠ N : ℕ in atTop, (Erdos30.h N : ℝ) ≤ (N : ℝ).sqrt + C * (N : ℝ) ^ t

/-- The lower side at exponent `s`. Singer's construction on its own gives `(1 - o 1) * sqrt N <= h N`,
which is strictly weaker than `lowerAt s` for every `s < 1/2`: reaching `s` needs the Singer
parameters inside a short interval, that is, a prime in `[sqrt N - N ^ s, sqrt N]`. -/
def lowerAt (s : ℝ) : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∀ᶠ N : ℕ in atTop, (N : ℝ).sqrt ≤ (Erdos30.h N : ℝ) + C * (N : ℝ) ^ s

/-- The upper side at `1/2`, from the counting bound. -/
theorem upperAt_half : upperAt (1 / 2) := by
  refine ⟨1, by norm_num, eventually_atTop.mpr ⟨1, fun N _hN => ?_⟩⟩
  have hsr : (N : ℝ) ^ (1 / 2 : ℝ) = Real.sqrt N := (Real.sqrt_eq_rpow (N : ℝ)).symm
  have hle := h_le_two_sqrt N
  linarith

/-- The lower side at `1/2`, which costs nothing: `h N` is a cardinality. -/
theorem lowerAt_half : lowerAt (1 / 2) := by
  refine ⟨1, by norm_num, eventually_atTop.mpr ⟨1, fun N _hN => ?_⟩⟩
  have hsr : (N : ℝ) ^ (1 / 2 : ℝ) = Real.sqrt N := (Real.sqrt_eq_rpow (N : ℝ)).symm
  have hpos : 0 ≤ (Erdos30.h N : ℝ) := by positivity
  linarith

/-- **The decomposition.** Each side at its own exponent gives the conjecture at the larger
exponent. Read it with the published inputs: Lindstrom is `upperAt (1/4)` and Singer with
Baker-Harman-Pintz primes in short intervals is `lowerAt (21/80)`, so the conjecture is a theorem
for every `eps >= 21/80` and the open band is `eps < 21/80`, governed by prime gaps and not by the
Sidon upper bound. -/
theorem target_of {t s : ℝ} (hu : upperAt t) (hl : lowerAt s) :
    ∀ ε : ℝ, max t s ≤ ε →
      (fun N => Erdos30.h N - (N : ℝ).sqrt) =O[atTop] fun N => (N : ℝ) ^ ε := by
  intro ε hε
  have htε : t ≤ ε := le_trans (le_max_left _ _) hε
  have hsε : s ≤ ε := le_trans (le_max_right _ _) hε
  obtain ⟨Cu, huC, huev⟩ := hu
  obtain ⟨Cl, hlC, hlev⟩ := hl
  refine Asymptotics.IsBigO.of_bound (Cu + Cl) ?_
  filter_upwards [huev, hlev, eventually_ge_atTop 2] with N hup hlo hN
  have hge1 : (1 : ℝ) ≤ (N : ℝ) := by exact_mod_cast (show 1 ≤ N from by omega)
  have htE : (N : ℝ) ^ t ≤ (N : ℝ) ^ ε := Real.rpow_le_rpow_of_exponent_le hge1 htε
  have hsE : (N : ℝ) ^ s ≤ (N : ℝ) ^ ε := Real.rpow_le_rpow_of_exponent_le hge1 hsε
  have hn0 : (0 : ℝ) ≤ (N : ℝ) ^ ε := by positivity
  have htE' : (Cu : ℝ) * (N : ℝ) ^ t ≤ Cu * (N : ℝ) ^ ε :=
    mul_le_mul_of_nonneg_left htE huC.le
  have hsE' : (Cl : ℝ) * (N : ℝ) ^ s ≤ Cl * (N : ℝ) ^ ε :=
    mul_le_mul_of_nonneg_left hsE hlC.le
  have hg : ‖((N : ℝ) ^ ε : ℝ)‖ = (N : ℝ) ^ ε := by
    rw [Real.norm_eq_abs, abs_of_nonneg hn0]
  rw [Real.norm_eq_abs, hg, abs_le]
  refine ⟨?_, ?_⟩
  · nlinarith [hlo, hsE', hn0]
  · nlinarith [hup, htE', hn0]

/-- The conjecture at every exponent at least `1/2`, as the corollary of the decomposition. -/
theorem target_at (ε : ℝ) (hε : (1 : ℝ) / 2 ≤ ε) :
    (fun N => Erdos30.h N - (N : ℝ).sqrt) =O[atTop] fun N => (N : ℝ) ^ ε :=
  target_of upperAt_half lowerAt_half ε (by simpa using hε)

end OMA.Erdos30Bridge
