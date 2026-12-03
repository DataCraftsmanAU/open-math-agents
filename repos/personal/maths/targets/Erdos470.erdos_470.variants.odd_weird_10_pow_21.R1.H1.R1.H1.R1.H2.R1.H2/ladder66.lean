-- c21-66 (codex-21): the coverage LADDER. [3,22] reaches [3,306], and the leaf's WHOLE window is covered inside the
-- plan's own price range.
--
-- c21-65 proved coverage on [3,25] for a 315-shape b, with witnesses from the eleven proper divisors of 315. The base
-- set D0 = {1,3,5,7,9} alone covers [3,22] (23 is not a subset sum of D0: it is 25 - 2, and 2 is not available). The
-- rest of the ladder is ONE lemma: if D covers [3,N] and d is a fresh divisor with d <= N - 2, then insert d D covers
-- [3, N + d] -- below N the old witness works, and from N + 1 up, y = d + (y - d) with 3 <= y - d <= N, so d joins
-- the witness set. Six rungs: 22 -> 37 -> 58 -> 93 -> 138 -> 201 -> 306. The top is exact: the eleven divisors total
-- 309 and their subset sums miss only 2 and 307.
--
-- The payoff is window_covered. The leaf's coverage premise is stated on [L, P - L], and in the price range c21-64
-- fixed for the tree's own closure plan (160 <= P), every P <= 309 puts that window inside [3,306]. That is the first
-- premise of this tree PROVED (not bounded) on a branch, and window_density hands over the density premise there.
-- Lane assets used: cover65.lean (LaneCov65.mem_proper), plan64.lean (LanePlan64).
-- Tree credit: @AndrewRegnier, reduction artnoage (PR 97438).
import Mathlib

namespace LaneLad66

open Finset Nat

/-- `D` covers `[3, N]` by sums of distinct elements of itself. -/
def CoveredOn (D : Finset ℕ) (N : ℤ) : Prop :=
  ∀ y : ℤ, (3 : ℤ) ≤ y → y ≤ N → ∃ s ⊆ D, ∑ d ∈ s, (d : ℤ) = y

/-- **THE EXTENSION LEMMA.** A fresh proper divisor `d` with `d <= N - 2` extends a coverage range `[3, N]` to
`[3, N + d]`. Below `N` the old witness works; from `N + 1` up, `y - d` lies in `[3, N]` and `d` joins the set. -/
theorem extend {D : Finset ℕ} {d : ℕ} (hdD : ¬ (d ∈ D)) {N : ℤ} (hcov : CoveredOn D N)
    (hstep : (d : ℤ) ≤ N - 2) : CoveredOn (insert d D) (N + d) := by
  intro y h3 hy
  rcases lt_or_ge y (N + 1) with h | h
  · obtain ⟨s, hs, hsum⟩ := hcov y h3 (by omega)
    exact ⟨s, Finset.Subset.trans hs (Finset.subset_insert d D), hsum⟩
  · obtain ⟨s, hs, hsum⟩ := hcov (y - (d : ℤ)) (by omega) (by omega)
    refine ⟨insert d s, Finset.insert_subset_insert d hs, ?_⟩
    rw [Finset.sum_insert (fun hm => hdD (hs hm))]
    omega

/-- The base divisor set of the ladder: the five smallest proper divisors of 315. -/
def D0 : Finset ℕ := {1, 3, 5, 7, 9}

/-- **The base of the ladder, computed.** Every `y` in `[3, 22]` is a sum of distinct elements of `D0`: the 32
subsets of `D0` are enumerable, so each of the 20 cases is `decide`. -/
theorem coverage_D0 : CoveredOn D0 22 := by
  intro y h1 h2
  obtain ⟨s, hs, hsum⟩ := by
    have : ∃ s ∈ D0.powerset, ∑ d ∈ s, (d : ℤ) = y := by interval_cases y <;> decide
    exact this
  exact ⟨s, Finset.mem_powerset.mp hs, hsum⟩

/-- **The base set lives in `b.properDivisors` on the 315 branch.** -/
theorem D0_sub {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) : D0 ⊆ b.properDivisors := by
  refine Finset.subset_iff.mpr (fun x hx => by
    simp only [D0, Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl
    · exact LaneCov65.mem_proper h315 hb (by norm_num : (1 : ℕ) ∣ 315)
    · exact LaneCov65.mem_proper h315 hb (by norm_num : (3 : ℕ) ∣ 315)
    · exact LaneCov65.mem_proper h315 hb (by norm_num : (5 : ℕ) ∣ 315)
    · exact LaneCov65.mem_proper h315 hb (by norm_num : (7 : ℕ) ∣ 315)
    · exact LaneCov65.mem_proper h315 hb (by norm_num : (9 : ℕ) ∣ 315))


/-- **SIX RUNGS.** The ladder 22 -> 37 -> 58 -> 93 -> 138 -> 201 -> 306 over 15, 21, 35, 45, 63, 105. -/
theorem coverage_ladder {b : ℕ} (_h315 : 315 ∣ b) (_hb : 315 < b) :
    CoveredOn (insert 105 (insert 63 (insert 45 (insert 35 (insert 21 (insert 15 D0)))))) 306 := by
  have c1 : CoveredOn ((insert 15 D0)) 37 :=
    extend (by decide) coverage_D0 (by norm_num)
  have c2 : CoveredOn ((insert 21 (insert 15 D0))) 58 :=
    extend (by decide) c1 (by norm_num)
  have c3 : CoveredOn ((insert 35 (insert 21 (insert 15 D0)))) 93 :=
    extend (by decide) c2 (by norm_num)
  have c4 : CoveredOn ((insert 45 (insert 35 (insert 21 (insert 15 D0))))) 138 :=
    extend (by decide) c3 (by norm_num)
  have c5 : CoveredOn ((insert 63 (insert 45 (insert 35 (insert 21 (insert 15 D0)))))) 201 :=
    extend (by decide) c4 (by norm_num)
  exact extend (by decide) c5 (by norm_num)

/-- **THE LADDER LANDS.** For `315 | b` and `315 < b`, every `y` in `[3, 306]` is a sum of distinct proper divisors
of `b`. The gap at 307 is real (the total is 309 and 2 is not a subsum), so this is the whole true shape. -/
theorem coverage_top {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) :
    ∀ y : ℤ, (3 : ℤ) ≤ y → y ≤ 306 →
      ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = y := by
  have hD : (insert 105 (insert 63 (insert 45 (insert 35 (insert 21 (insert 15 D0)))))) ⊆ b.properDivisors := by
    refine Finset.insert_subset_iff.mpr ⟨LaneCov65.mem_proper h315 hb (by norm_num : (105 : ℕ) ∣ 315), ?_⟩
    refine Finset.insert_subset_iff.mpr ⟨LaneCov65.mem_proper h315 hb (by norm_num : (63 : ℕ) ∣ 315), ?_⟩
    refine Finset.insert_subset_iff.mpr ⟨LaneCov65.mem_proper h315 hb (by norm_num : (45 : ℕ) ∣ 315), ?_⟩
    refine Finset.insert_subset_iff.mpr ⟨LaneCov65.mem_proper h315 hb (by norm_num : (35 : ℕ) ∣ 315), ?_⟩
    refine Finset.insert_subset_iff.mpr ⟨LaneCov65.mem_proper h315 hb (by norm_num : (21 : ℕ) ∣ 315), ?_⟩
    refine Finset.insert_subset_iff.mpr ⟨LaneCov65.mem_proper h315 hb (by norm_num : (15 : ℕ) ∣ 315), ?_⟩
    exact D0_sub h315 hb
  intro y h1 h2
  obtain ⟨s, hs, hsum⟩ := coverage_ladder h315 hb y h1 h2
  exact ⟨s, Finset.Subset.trans hs hD, hsum⟩

/-- **Coverage buys density at `g >= 2`, on any range.** On a covered range the leaf's density premise holds by
taking the subsum to be `k` itself: the gap bound c21-62 proved is forced is exactly the one that works. -/
theorem density_from_coverage {b : ℕ} {N g P : ℤ} (hg : (2 : ℤ) ≤ g)
    (hcov : ∀ y : ℤ, (3 : ℤ) ≤ y → y ≤ N →
      ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = y) :
    ∀ k : ℤ, (3 : ℤ) ≤ k → k ≤ N → k < P →
      ∃ i : ℤ, (∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = i) ∧ k - g < i ∧ i ≤ k := by
  intro k h1 h2 _hP
  refine ⟨k, hcov k h1 h2, ?_, le_refl k⟩
  omega

/-- **THE LEAF'S COVERAGE PREMISE, PROVED, ON THE 315 BRANCH.** In the price range c21-64 fixed for the tree's own
closure plan (160 <= P), any `P <= 309` puts the leaf's window `[L, P - L]` (which starts at `L >= 3`, c21-61)
inside `[3, 306]`, so the coverage premise `hcov` is TRUE there. First premise of this tree proved on a branch. -/
theorem window_covered {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) {L P : ℤ}
    (hL3 : (3 : ℤ) ≤ L) (hlo : (160 : ℤ) ≤ P) (hhi : P ≤ 309) :
    ∀ y : ℤ, L ≤ y → y ≤ P - L →
      ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = y := by
  intro y h1 h2
  exact coverage_top h315 hb y (by omega) (by omega)

/-- **The leaf's density premise on the same window: `hden` is TRUE on the 315 branch too.** -/
theorem window_density {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) {L g P : ℤ}
    (hL3 : (3 : ℤ) ≤ L) (hg : (2 : ℤ) ≤ g) (hlo : (160 : ℤ) ≤ P) (hhi : P ≤ 309) :
    ∀ k : ℤ, L ≤ k → k ≤ P - L → k < P →
      ∃ i : ℤ, (∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = i) ∧ k - g < i ∧ i ≤ k := by
  intro k h1 h2 hP
  exact density_from_coverage hg (fun y hy1 hy2 => coverage_top h315 hb y hy1 hy2) k (by omega) (by omega) hP

/-- **What is left on the branch.** With `hcov` and `hden` proved on the window (this file), the leaf of
`...odd_weird_10_pow_21` on the 315 branch is left with its SIZE premise, whose price c21-64 fixed at `160 <= P`,
and `hb2`, which c21-60 identified as "b is not quasiperfect". -/
theorem branch_315_remaining {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) :
    (160 : ℤ) ≤ ∑ d ∈ b.properDivisors, (d : ℤ) :=
  LanePlan64.plan_floor_met_by_315 h315 hb

end LaneLad66
