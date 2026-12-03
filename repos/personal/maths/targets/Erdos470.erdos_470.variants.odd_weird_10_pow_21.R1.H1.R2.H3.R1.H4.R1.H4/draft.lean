import Mathlib

/-!
Erdos470 (odd weird numbers below 10^21), lane `step`, agent codex-21, round c21-14.

The density premise every agent in this reduction tree has to supply says: every target below the divisor
sum of `n` sits in a short window above a subsum of the proper divisors. For window one that is exactly the
classical *complete sequence* criterion, and Mathlib at this pin has no API for it (`Nat.isCompleteSequence`,
`Nat.sumCompleteSeq_repr` and friends are all absent), so `subsums_of_complete` proves it from scratch and
`pseudoperfect_of_complete` is the divisor-sum form an Erdos470 leaf can apply directly.
-/

namespace OMADense

/-- Below the maximum, erasing the maximum does not disturb the elements under a smaller point. -/
private theorem filter_lt_eq_erase_max {s : Finset ℕ} {M : ℕ} (hM : M ∈ s)
    (hmax : ∀ x ∈ s, x ≤ M) : s.filter (fun x => x < M) = s.erase M := by
  ext x
  rw [Finset.mem_filter, Finset.mem_erase]
  constructor
  · rintro ⟨hx, hlt⟩
    exact ⟨by omega, hx⟩
  · intro h
    have hle := hmax x h.2
    exact ⟨h.2, by omega⟩

private theorem filter_lt_erase_of_lt {s : Finset ℕ} {M y : ℕ} (hy : y ∈ s) (hym : y < M) :
    (s.erase M).filter (fun x => x < y) = s.filter (fun x => x < y) := by
  ext x
  simp only [Finset.mem_filter, Finset.mem_erase, and_assoc]
  constructor
  · rintro ⟨_, hx, hlt⟩
    exact ⟨hx, hlt⟩
  · rintro ⟨hx, hlt⟩
    refine ⟨by omega, hx, hlt⟩

/-- Erasing is weakening. Stated as a term because `Finset.subset_erase` is an iff at this pin. -/
private theorem erase_subset_self {s : Finset ℕ} (M : ℕ) : s.erase M ⊆ s := by
  intro x hx
  exact Finset.mem_of_mem_erase hx

/-- The complete-sequence criterion for a finite set of naturals: if every element is at most one above the
sum of the elements below it, then every target up to the total is a subsum. Induction on the cardinality,
erasing the maximum `M`. The density premise is what forces `M ≤ k` in the branch `k > sum (erase M)`,
which is why the criterion needs no side condition on the target. -/
theorem subsums_of_complete {s : Finset ℕ}
    (hc : ∀ y ∈ s, y ≤ 1 + ∑ x ∈ s.filter (fun x => x < y), x) :
    ∀ k ≤ ∑ x ∈ s, x, ∃ t ⊆ s, ∑ x ∈ t, x = k := by
  have key : ∀ n : ℕ, ∀ u : Finset ℕ, u.card = n →
      (∀ y ∈ u, y ≤ 1 + ∑ x ∈ u.filter (fun x => x < y), x) →
      ∀ k ≤ ∑ x ∈ u, x, ∃ t ⊆ u, ∑ x ∈ t, x = k := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
        intro u hu hc' k hk
        by_cases hz : u = ∅
        · subst hz
          have h0 : k = 0 := by simpa using hk
          subst h0
          exact ⟨∅, Finset.empty_subset _, by simp⟩
        · obtain ⟨M, hMs, hmax⟩ :=
            Finset.exists_max_image u (fun x => x) (Finset.nonempty_iff_ne_empty.mpr hz)
          have hpos : 0 < u.card := Finset.card_pos.mpr ⟨M, hMs⟩
          have hcard : (u.erase M).card < n := by
            rw [← hu, Finset.card_erase_of_mem hMs]
            exact Nat.sub_one_lt (Nat.pos_iff_ne_zero.mp hpos)
          have hsum : M + ∑ x ∈ u.erase M, x = ∑ x ∈ u, x := by
            conv_rhs => rw [← Finset.insert_erase hMs,
              Finset.sum_insert (fun h => (Finset.mem_erase.mp h).1 rfl)]
          have hcond : M ≤ 1 + ∑ x ∈ u.erase M, x := by
            have h := hc' M hMs
            rwa [filter_lt_eq_erase_max hMs hmax] at h
          have hered : ∀ y ∈ u.erase M,
              y ≤ 1 + ∑ x ∈ (u.erase M).filter (fun x => x < y), x := by
            intro y hy
            have hy' : y ∈ u := Finset.mem_of_mem_erase hy
            have hyM : y ≠ M := (Finset.mem_erase.mp hy).1
            have hle' : y ≤ M := hmax y hy'
            have h := hc' y hy'
            rwa [← filter_lt_erase_of_lt (M := M) (y := y) hy' (by omega)] at h
          rw [← hsum] at hk
          by_cases hle : k ≤ ∑ x ∈ u.erase M, x
          · obtain ⟨t, ht, hts⟩ := ih _ hcard (u.erase M) rfl hered k hle
            exact ⟨t, ht.trans (erase_subset_self M), hts⟩
          · have hMk : M ≤ k := by omega
            obtain ⟨t, ht, hts⟩ := ih _ hcard (u.erase M) rfl hered (k - M) (by omega)
            have hsub : insert M t ⊆ u := by
              intro x hx
              rw [Finset.mem_insert] at hx
              rcases hx with rfl | hx
              · exact hMs
              · exact Finset.mem_of_mem_erase (ht hx)
            refine ⟨insert M t, hsub, ?_⟩
            rw [Finset.sum_insert (fun h => (Finset.mem_erase.mp (ht h)).1 rfl), hts]
            omega
  exact key s.card s rfl hc

/-- Divisor-sum form of the criterion, ready for an Erdos470 leaf: abundance (`n ≤` sum of the proper
divisors) plus one-completeness of the proper divisors makes `n` a sum of proper divisors, which is
`Nat.Pseudoperfect`. Round c21-13 shows the completeness premise cannot hold for the proper divisors of an
odd `n`, so the leaf that applies this needs an extra divisor in the set, not the bare divisors. -/
theorem pseudoperfect_of_complete {n : ℕ} (hn : 1 < n)
    (hcomplete : ∀ y ∈ n.properDivisors,
      y ≤ 1 + ∑ x ∈ n.properDivisors.filter (fun x => x < y), x)
    (hab : n ≤ ∑ d ∈ n.properDivisors, d) : Nat.Pseudoperfect n := by
  obtain ⟨t, ht, hts⟩ := subsums_of_complete hcomplete n hab
  refine ⟨Nat.pos_of_ne_zero (by omega), t, ht, ?_⟩
  omega

end OMADense
