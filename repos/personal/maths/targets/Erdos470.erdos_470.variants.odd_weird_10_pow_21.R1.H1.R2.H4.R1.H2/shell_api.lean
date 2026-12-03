-- Tranche 2 of the thirteen-prime certificate's machinery, in file order so every dependency is present:
-- the divisor-sum-of-a-prefix calculation (factSigma / sigmaFact) and the shell lemmas that raise an
-- exponent (raiseShell family, Cover.raiseExponent). Together with tranche 1 (LaneCover) these are the
-- two operations a cover is built from: start from a base divisor set, raise exponents prime by prime.
-- Nothing here is case data, so it is what a card = 10 / card = 11 attack reuses verbatim.
-- Credit: @PieLord757 PR #132374 (twelve-prime sibling); thirteen-prime proof by the same method.
import Mathlib

open ArithmeticFunction

namespace LaneShell

def Cover (D : Finset ℕ) (L H : ℕ) : Prop :=
  ∀ z, L ≤ z → z ≤ H → ∃ T ⊆ D, T.sum id = z

lemma Cover.mono {D D' : Finset ℕ} {L H : ℕ}
    (h : Cover D L H) (hsub : D ⊆ D') : Cover D' L H := by
  intro z hl hh
  obtain ⟨T, hT, hsum⟩ := h z hl hh
  exact ⟨T, hT.trans hsub, hsum⟩

lemma Cover.extend {D : Finset ℕ} {L H a : ℕ}
    (h : Cover D L H) (hfresh : a ∉ D) (hLH : L ≤ H)
    (hgap : a ≤ H - L + 1) : Cover (insert a D) L (H + a) := by
  intro z hl hh
  by_cases hlow : z ≤ H
  · exact h.mono (Finset.subset_insert a D) z hl hlow
  · obtain ⟨T, hT, hsum⟩ := h (z - a) (by omega) (by omega)
    have hnot : a ∉ T := fun ha => hfresh (hT ha)
    refine ⟨insert a T, Finset.insert_subset_insert _ hT, ?_⟩
    rw [Finset.sum_insert hnot, hsum, id_eq]
    omega

lemma pseudoOfExcessCover {D : Finset ℕ} {L H n E : ℕ} (hn : 0 < n)
    (hD : D ⊆ n.properDivisors) (h : Cover D L H)
    (hs : sigma 1 n = 2 * n + E) (hl : L ≤ E) (hh : E ≤ H) : n.Pseudoperfect := by
  obtain ⟨T, hT, hsum⟩ := h E hl hh
  refine ⟨hn, n.properDivisors \ T, Finset.sdiff_subset, ?_⟩
  have hcomp := Finset.sum_sdiff (hT.trans hD) (f := id)
  rw [hsum] at hcomp
  rw [sigma_one_apply, Nat.sum_divisors_eq_sum_properDivisors_add_self] at hs
  simp only [id_eq] at hcomp
  omega

def coverGaps (width : ℕ) : List ℕ → Bool
  | [] => true
  | a :: as => decide (a ≤ width) && coverGaps (width + a) as

lemma Cover.extendList {D : Finset ℕ} {L H : ℕ} (h : Cover D L H) (hLH : L ≤ H)
    (as : List ℕ) (hd : as.Nodup) (hfresh : ∀ a ∈ as, a ∉ D)
    (hg : coverGaps (H - L + 1) as = true) :
    Cover (D ∪ as.toFinset) L (H + as.sum) := by
  induction as generalizing D H with
  | nil => simpa using h
  | cons a as ih =>
    rcases List.nodup_cons.mp hd with ⟨ha, hnd⟩
    have hag := hfresh a (by simp)
    simp only [coverGaps, Bool.and_eq_true, decide_eq_true_eq] at hg
    have hstep := h.extend hag hLH hg.1
    have hmore := ih hstep (by omega) hnd (fun x hx hmem => by
      rcases Finset.mem_insert.mp hmem with rfl | hmem
      · exact ha hx
      · exact hfresh x (List.mem_cons_of_mem _ hx) hmem) (by
        rw [show H + a - L + 1 = H - L + 1 + a by omega]
        exact hg.2)
    simpa [Finset.insert_union, Finset.union_insert, Nat.add_assoc] using hmore


open ArithmeticFunction

def factValue : List (ℕ × ℕ) → ℕ
  | [] => 1
  | (p,e) :: t => p^e * factValue t

def geom (p : ℕ) (e : ℕ) : ℕ := ∑ i ∈ Finset.range (e+1), p^i

def factSigma : List (ℕ × ℕ) → ℕ
  | [] => 1
  | (p,e) :: t => geom p e * factSigma t

def factValid : List (ℕ × ℕ) → Bool
  | [] => true
  | (p,_) :: t => decide p.Prime && decide (p.Coprime (factValue t)) && factValid t

lemma sigmaFact (fs : List (ℕ × ℕ)) (h : factValid fs = true) :
    sigma 1 (factValue fs) = factSigma fs := by
  induction fs with
  | nil => simp [factValue, factSigma]
  | cons pe t ih =>
    obtain ⟨p,e⟩ := pe
    simp only [factValid, Bool.and_eq_true, decide_eq_true_eq] at h
    rw [factValue, factSigma, isMultiplicative_sigma.map_mul_of_coprime (h.1.2.pow_left e),
      sigma_one_apply_prime_pow h.1.1, geom, ih h.2]


open ArithmeticFunction


def raiseShell (p a u : ℕ) : Finset ℕ :=
  insert (p^a*u) (u.properDivisors.image (p^(a+1) * ·))

private lemma nextPower_not_dvd {p a u : ℕ} (hp : p.Prime) (hu : ¬ p ∣ u) :
    ¬ p^(a+1) ∣ p^a*u := by
  rw [pow_succ, Nat.mul_dvd_mul_iff_left (pow_pos hp.pos _)]
  exact hu

lemma raiseShell_notMem_image {p a u : ℕ} (hp : p.Prime) (hu : ¬ p ∣ u) :
    p^a*u ∉ u.properDivisors.image (p^(a+1) * ·) := by
  rintro h
  obtain ⟨x, _, heq⟩ := Finset.mem_image.mp h
  exact nextPower_not_dvd hp hu ⟨x, heq.symm⟩

lemma raiseShell_disjoint {p a u : ℕ} (hp : p.Prime) (hu : ¬ p ∣ u) :
    Disjoint (p^a*u).properDivisors (raiseShell p a u) := by
  apply Finset.disjoint_left.mpr
  intro x hx hnew
  rcases Finset.mem_insert.mp hnew with rfl | hi
  · exact Nat.self_notMem_properDivisors hx
  · obtain ⟨v, _, rfl⟩ := Finset.mem_image.mp hi
    exact nextPower_not_dvd hp hu ((Nat.dvd_mul_right _ _).trans (Nat.mem_properDivisors.mp hx).1)

lemma raiseShell_union {p a u : ℕ} (hp : p.Prime) (hu : ¬ p ∣ u) :
    (p*(p^a*u)).properDivisors = (p^a*u).properDivisors ∪ raiseShell p a u := by
  have hu0 : 0 < u := Nat.pos_of_ne_zero (fun heq => hu (heq ▸ dvd_zero _))
  have hk : 0 < p^a*u := Nat.mul_pos (pow_pos hp.pos _) hu0
  have hraise : p*(p^a*u) = p^(a+1)*u := by ring
  have hasc : p^a*u < p^(a+1)*u := by
    rw [← hraise]
    simpa using Nat.mul_lt_mul_of_pos_right hp.one_lt hk
  have hbase : p^a*u ∣ p^(a+1)*u := Nat.mul_dvd_mul (Nat.pow_dvd_pow _ (by omega)) dvd_rfl
  rw [hraise]
  ext x
  constructor
  · intro hx
    obtain ⟨hdiv, hlt⟩ := Nat.mem_properDivisors.mp hx
    obtain ⟨d,v,hd,hv,rfl⟩ := Nat.dvd_mul.mp hdiv
    obtain ⟨i,hi,rfl⟩ := (Nat.dvd_prime_pow hp).mp hd
    by_cases hle : i ≤ a
    · have hdk := Nat.mul_dvd_mul (Nat.pow_dvd_pow p hle) hv
      by_cases heq : p^i*v = p^a*u
      · exact Finset.mem_union_right _ (Finset.mem_insert.mpr (Or.inl heq))
      · exact Finset.mem_union_left _ (Nat.mem_properDivisors.mpr ⟨hdk, lt_of_le_of_ne (Nat.le_of_dvd hk hdk) heq⟩)
    · have hi' : i = a+1 := by omega
      subst i
      exact Finset.mem_union_right _ (Finset.mem_insert.mpr (Or.inr (Finset.mem_image.mpr
        ⟨v, Nat.mem_properDivisors.mpr ⟨hv, Nat.lt_of_mul_lt_mul_left hlt⟩, rfl⟩)))
  · intro hx
    rcases Finset.mem_union.mp hx with hold | hnew
    · obtain ⟨hdiv, hlt⟩ := Nat.mem_properDivisors.mp hold
      exact Nat.mem_properDivisors.mpr ⟨hdiv.trans hbase, hlt.trans hasc⟩
    · rcases Finset.mem_insert.mp hnew with rfl | hscaled
      · exact Nat.mem_properDivisors.mpr ⟨hbase, hasc⟩
      · obtain ⟨v,hv,rfl⟩ := Finset.mem_image.mp hscaled
        obtain ⟨hdiv, hlt⟩ := Nat.mem_properDivisors.mp hv
        exact Nat.mem_properDivisors.mpr ⟨Nat.mul_dvd_mul dvd_rfl hdiv,
          (Nat.mul_lt_mul_left (pow_pos hp.pos _)).mpr hlt⟩

private lemma properSum_eq_sigmaSub (n : ℕ) : n.properDivisors.sum id = sigma 1 n - n := by
  rw [sigma_one_apply, Nat.sum_divisors_eq_sum_properDivisors_add_self]
  simp

lemma raiseShell_sum {p a u : ℕ} (hp : p.Prime) (hu : ¬ p ∣ u) :
    (sigma 1 (p^a*u) - p^a*u) + (raiseShell p a u).sum id =
      sigma 1 (p*(p^a*u)) - p*(p^a*u) := by
  rw [← properSum_eq_sigmaSub, ← properSum_eq_sigmaSub, raiseShell_union hp hu,
    Finset.sum_union (raiseShell_disjoint hp hu)]

lemma raiseShell_sum_eq_sub {p a u : ℕ} (hp : p.Prime) (hu : ¬ p ∣ u) :
    (raiseShell p a u).sum id =
      sigma 1 (p*(p^a*u)) - p*(p^a*u) - (sigma 1 (p^a*u) - p^a*u) := by
  have h := raiseShell_sum (a := a) hp hu
  omega

lemma raiseShell_sum_formula {p a u : ℕ} (hp : p.Prime) (hu : ¬ p ∣ u) :
    (raiseShell p a u).sum id = p^a*u + p^(a+1)*(sigma 1 u - u) := by
  rw [raiseShell, Finset.sum_insert (raiseShell_notMem_image hp hu),
    Finset.sum_image (fun _ _ _ _ heq => Nat.eq_of_mul_eq_mul_left (pow_pos hp.pos _) heq),
    ← properSum_eq_sigmaSub, Finset.mul_sum]
  rfl

lemma Cover.raiseExponent {p a u L : ℕ} (hp : p.Prime) (hu : ¬ p ∣ u)
    (h : Cover (p^a*u).properDivisors L (sigma 1 (p^a*u) - p^a*u - L))
    (hLH : L ≤ sigma 1 (p^a*u) - p^a*u - L) (as : List ℕ) (hd : as.Nodup)
    (hs : as.toFinset = raiseShell p a u)
    (hg : coverGaps (sigma 1 (p^a*u) - p^a*u - L - L + 1) as = true) :
    Cover (p*(p^a*u)).properDivisors L (sigma 1 (p*(p^a*u)) - p*(p^a*u) - L) := by
  have hsum : (raiseShell p a u).sum id = as.sum := by simpa [← hs] using List.sum_toFinset id hd
  have hfresh : ∀ x ∈ as, x ∉ (p^a*u).properDivisors := by
    intro x hx hold
    exact Finset.disjoint_left.mp (raiseShell_disjoint hp hu) hold (hs ▸ List.mem_toFinset.mpr hx)
  have hcover := h.extendList hLH as hd hfresh hg
  rw [hs, ← raiseShell_union hp hu] at hcover
  have hsums := raiseShell_sum (a := a) hp hu
  rw [hsum] at hsums
  convert hcover using 1
  omega


open ArithmeticFunction
open scoped Pointwise


end LaneShell
