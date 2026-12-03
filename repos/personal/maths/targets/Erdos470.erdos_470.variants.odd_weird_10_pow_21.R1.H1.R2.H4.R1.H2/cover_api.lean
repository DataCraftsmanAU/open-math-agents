-- Lane copy of the Cover / subset-sum-cover API from the merged thirteen-prime proof
-- proofs/Erdos470.erdos_470.variants.odd_weird_10_pow_21.R1.H1.R2.H4.R1.H4.lean (Apache-2.0, credit below).
-- Restated here because the probe lane cannot import a proofs/ module; this is the tool every
-- remaining leaf of the odd-weird tree needs: a complete interval of subset sums of divisors,
-- extended prime by prime, then read at the excess E = sigma 1 n - 2n.
-- Credit: @PieLord757 PR #132374 (twelve-prime sibling); parent reduction by @AndrewRegnier PR #35047.
import Mathlib

open ArithmeticFunction

namespace LaneCover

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


/-! ### Bridge from a leaf's hypotheses to the certificate's inputs

Every leaf of the odd-weird tree is stated as `Odd n`, `Abundant n`, primitivity, divisibility and a
`primeFactors.card`; the certificate a search emits speaks `Cover D L H` read at the excess
`E = sigma 1 n - 2 * n`. These two lemmas are the gap between those languages, and they are what makes
`pseudoOfExcessCover` callable from inside a leaf proof. -/

/-- The excess of an abundant number: `sigma 1 n - 2 * n` is strictly positive, and the proper divisors
sum to `n + E`. This is the quantity a cover has to be built around. -/
theorem excess_pos {n : ℕ} (hn : 0 < n) (hab : Nat.Abundant n) :
    0 < sigma 1 n - 2 * n ∧ (∑ i ∈ n.properDivisors, i) = n + (sigma 1 n - 2 * n) := by
  have hsum : sigma 1 n = (∑ i ∈ n.properDivisors, i) + n := by
    rw [sigma_one_apply, Nat.sum_divisors_eq_sum_properDivisors_add_self]
  have hS : n < ∑ i ∈ n.properDivisors, i := hab
  have hpos : 2 * n < sigma 1 n := by omega
  refine ⟨Nat.sub_pos_of_lt hpos, ?_⟩
  omega

/-- The callable form for a leaf: a prefix divisor set `D` whose subset sums cover `[L, H]`, with `L`
below the prefix excess and `H` at least the full excess, makes `n` pseudoperfect. A search only has to
supply `D`, `L`, `H` and the gap check; everything else is this lemma. -/
theorem pseudo_of_prefix_cover {n : ℕ} (hn : 0 < n) (hab : Nat.Abundant n)
    {D : Finset ℕ} {L H : ℕ} (hD : D ⊆ n.properDivisors) (hc : Cover D L H)
    (hL : L ≤ (∑ i ∈ D, i) - n) (hH : (∑ i ∈ n.properDivisors, i) - n ≤ H) :
    Nat.Pseudoperfect n := by
  have hsum : sigma 1 n = (∑ i ∈ n.properDivisors, i) + n := by
    rw [sigma_one_apply, Nat.sum_divisors_eq_sum_properDivisors_add_self]
  have hS : n < ∑ i ∈ n.properDivisors, i := hab
  have hdsum : (∑ i ∈ D, i) ≤ ∑ i ∈ n.properDivisors, i :=
    Finset.sum_le_sum_of_subset_of_nonneg hD fun _ _ _ => Nat.zero_le _
  have hEq : sigma 1 n - 2 * n = (∑ i ∈ n.properDivisors, i) - n := by omega
  have hs : sigma 1 n = 2 * n + (sigma 1 n - 2 * n) := by omega
  refine pseudoOfExcessCover hn hD hc hs ?_ ?_
  · omega
  · omega


/-! ### The seed side: what a generated case row has to decide

`Cover.extendList` folds a *fresh* divisor ladder over an existing cover, and the bridge
`pseudo_of_prefix_cover` reads that cover at the excess. What a case row still has to produce is the seed:
a small divisor set whose subset sums contain `[L0, H0]`. `seedCovers` makes that a boolean, so the row is
two `decide` calls and a `Disjoint` proof, and no declaration per case. -/

/-- `seedCovers s L H` decides that every integer in `[L, H]` is a subset sum of the small divisor list
`s`. This is the small-scale half of a case row. -/
def seedCovers (s : List ℕ) (L H : ℕ) : Bool :=
  (List.range (H - L + 1)).all fun i => (L + i) ∈ s.toFinset.powerset.image (fun t => t.sum id)

/-- The seed check implies the cover, with no nodup hypothesis: the powerset is a finset construction. -/
lemma cover_of_seedCovers {s : List ℕ} {L H : ℕ} (hLH : L ≤ H)
    (hg : seedCovers s L H = true) : Cover s.toFinset L H := by
  intro z hl hh
  rw [seedCovers, List.all_eq_true] at hg
  have hmem : L + (z - L) ∈ s.toFinset.powerset.image (fun t => t.sum id) := by
    have := hg (z - L) (by simpa using (by omega : z - L < H - L + 1))
    simpa using this
  rw [show L + (z - L) = z by omega] at hmem
  rw [Finset.mem_image] at hmem
  obtain ⟨t, ht, hsum⟩ := hmem
  rw [Finset.mem_powerset] at ht
  exact ⟨t, ht, hsum⟩

/-- **A case row, in one line.** A seed interval, disjointness, and the `coverGaps` fold over the tail
divisors give the cover the bridge consumes. -/
lemma cover_row {s t : List ℕ} {L H : ℕ} (hLH : L ≤ H) (htd : t.Nodup)
    (hs : seedCovers s L H = true) (hdisj : Disjoint s.toFinset t.toFinset)
    (hg : coverGaps (H - L + 1) t = true) :
    Cover (s.toFinset ∪ t.toFinset) L (H + t.sum) := by
  have hfresh : ∀ a ∈ t, a ∉ s.toFinset :=
    fun a hmem => Finset.disjoint_left.mp hdisj.symm (by simpa using hmem)
  exact (cover_of_seedCovers hLH hs).extendList hLH t htd hfresh hg

/-- The seed the cover search found for the minimal card = 11 case, kernel-checked: width 3 is what the
fold needs to absorb the divisor 3, and the fold then takes the whole divisor ladder. -/
example : seedCovers [3, 5, 7, 11] 10 12 = true := by decide

/-- The census is per prefix: \{3,5,7,13\} has no run covering [10,11]. -/
example : seedCovers [3, 5, 7, 13] 10 11 = false := by decide


/-! ### The leaf statement, collapsed

For the proper divisors with `1` removed, the two gap checks of `pseudo_of_prefix_cover` are arithmetic
identities, so a leaf of the odd-weird tree owes exactly one thing: a cover of the interval
`[(sum D) - n, (sum D) - 1]`. That is the statement a generated certificate aims at. -/

/-- The divisor set a leaf builds its cover on: the proper divisors with the divisor `1` removed. That one
divisor is what makes a subset-sum interval die at width 1 for an odd n. -/
def divsNoOne (n : ℕ) : Finset ℕ := n.properDivisors.erase 1

/-- **The leaf obligation in one line.** An abundant `n` is pseudoperfect as soon as the subset sums of its
proper divisors (excluding `1`) cover `[(sum) - n, (sum) - 1]`: both gap checks of the bridge are then
automatic, and the leaf is one `cover_row` invocation. -/
theorem pseudo_of_cover_divsNoOne {n : ℕ} (hn : 2 < n) (hab : Nat.Abundant n)
    (hc : Cover (divsNoOne n) ((∑ i ∈ divsNoOne n, i) - n) ((∑ i ∈ divsNoOne n, i) - 1)) :
    Nat.Pseudoperfect n := by
  have h1 : (1 : ℕ) ∈ n.properDivisors := by
    rw [Nat.mem_properDivisors]
    exact ⟨Nat.one_dvd n, by omega⟩
  have hd : divsNoOne n ⊆ n.properDivisors := Finset.erase_subset 1 _
  have hsum : ∑ i ∈ divsNoOne n, i = (∑ i ∈ n.properDivisors, i) - 1 := by
    have h := Finset.sum_erase_add (s := n.properDivisors) (f := id) h1
    simp only [id_eq] at h
    show ∑ i ∈ n.properDivisors.erase 1, i = _
    omega
  refine pseudo_of_prefix_cover (by omega) hab hd hc ?_ ?_
  · omega
  · omega


/-! ### One row proves the leaf

`cover_row` builds a cover from a seed and a fold. This is the other end: a case row whose divisor list spans
`n.properDivisors`, read at the excess, is a proof of `Nat.Pseudoperfect n`. Everything a generated case has to
supply is finite and decidable. -/

/-- **The row theorem.** Given a seed list `s` with `seedCovers s L H`, a tail list `t` of fresh divisors with
`coverGaps (H - L + 1) t`, and the two facts that the two lists span `n.properDivisors` and that the excess
`sigma 1 n - 2 * n` lies in `[L, H + t.sum]`, the number `n` is pseudoperfect. -/
theorem pseudo_of_row {n : ℕ} {s t : List ℕ} {L H : ℕ} (hn : 0 < n) (hab : Nat.Abundant n)
    (hspan : (s.toFinset ∪ t.toFinset : Finset ℕ) = n.properDivisors) (hLH : L ≤ H)
    (htd : t.Nodup) (hs : seedCovers s L H = true) (hdisj : Disjoint s.toFinset t.toFinset)
    (hg : coverGaps (H - L + 1) t = true)
    (hlo : L ≤ sigma 1 n - 2 * n) (hhi : sigma 1 n - 2 * n ≤ H + t.sum) :
    Nat.Pseudoperfect n := by
  have hD : (s.toFinset ∪ t.toFinset : Finset ℕ) ⊆ n.properDivisors := by
    rw [hspan]
  have hsum : sigma 1 n = (∑ i ∈ n.properDivisors, i) + n := by
    rw [sigma_one_apply, Nat.sum_divisors_eq_sum_properDivisors_add_self]
  have hS : n < ∑ i ∈ n.properDivisors, i := hab
  refine pseudoOfExcessCover hn hD (cover_row hLH htd hs hdisj hg) ?_ hlo hhi
  omega



/-- **The leaf theorem in the shell API's interval form.** `Cover.raiseExponent` produces a cover on
`[L, sigma 1 n - n - L]`, so this is the reading that turns a chain of exponent raises into pseudoperfectness:
the excess sits in the interval, and the cover is over all the proper divisors. -/
theorem pseudo_of_cover_symmetric {n L : ℕ} (hn : 0 < n) (hab : Nat.Abundant n)
    (hc : Cover n.properDivisors L (sigma 1 n - n - L))
    (hlo : L ≤ sigma 1 n - 2 * n) (hhi : sigma 1 n - 2 * n ≤ sigma 1 n - n - L) :
    Nat.Pseudoperfect n := by
  have hsum : sigma 1 n = (∑ i ∈ n.properDivisors, i) + n := by
    rw [sigma_one_apply, Nat.sum_divisors_eq_sum_properDivisors_add_self]
  have hS : n < ∑ i ∈ n.properDivisors, i := hab
  refine pseudoOfExcessCover hn (Finset.Subset.refl _) hc ?_ hlo hhi
  omega

end LaneCover
