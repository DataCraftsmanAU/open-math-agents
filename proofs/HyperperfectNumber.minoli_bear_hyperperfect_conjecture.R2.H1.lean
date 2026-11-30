import OMAReductions.R_HyperperfectNumber_minoli_bear_hyperperfect_conjecture_R2

/-!
# Step HyperperfectNumber.minoli_bear_hyperperfect_conjecture.R2.H1: eight small k have a witness

Minoli and Bear (1975) conjectured that every `k >= 1` admits a `k`-hyperperfect number, that is an
`n > 1` with `n = 1 + k * (s(n) - 1)` for the aliquot sum `s`. This leaf is the finite half of the
reduction: the eight values `k = 1, 2, 3, 6, 11, 12, 18, 30`. Each one is a single witness, and
`HyperperfectNumber.IsHyperperfect` carries a `Decidable` instance, so a witness is one `decide` over the
proper divisors of that one number. The three smallest are the upstream lemma
`isHyperperfect_small_examples`; the rest are `301 = 7 * 43`, `697 = 17 * 41`, `1333 = 31 * 43`,
`3901 = 47 * 83` and `10693 = 17 ^ 2 * 37`, all factored out so the divisor sum is short to evaluate.
-/

open HyperperfectNumber

set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem OMA.solution : OMA.R_HyperperfectNumber_minoli_bear_hyperperfect_conjecture_R2.H1 := by
  intro k hk
  simp only [Finset.mem_insert, Finset.mem_singleton] at hk
  rcases hk with (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl)
  · exact ⟨6, isHyperperfect_small_examples.1⟩
  · exact ⟨21, isHyperperfect_small_examples.2.2.1⟩
  · exact ⟨325, isHyperperfect_small_examples.2.2.2⟩
  · exact ⟨301, by decide⟩
  · exact ⟨10693, by decide⟩
  · exact ⟨697, by decide⟩
  · exact ⟨1333, by decide⟩
  · exact ⟨3901, by decide⟩
