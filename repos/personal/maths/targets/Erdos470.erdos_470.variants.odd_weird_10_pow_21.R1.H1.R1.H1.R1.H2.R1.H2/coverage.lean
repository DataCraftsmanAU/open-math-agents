import Mathlib

namespace LaneCov

open Finset Nat

/-- A complete set of nonnegative integers represents every target up to its total: induction on the
cardinality, erasing the maximum. Copied verbatim from the lane's `engine.lean` so this file stands on its
own (a filing file imports Mathlib and the reduction module only). -/
private theorem filter_lt_eq_erase_max {s : Finset ℕ} {M : ℕ} (_hM : M ∈ s)
    (hmax : ∀ x ∈ s, x ≤ M) : s.filter (fun x => x < M) = s.erase M := by
  ext x
  rw [Finset.mem_filter, Finset.mem_erase]
  constructor
  · rintro ⟨hx, hlt⟩
    exact ⟨by omega, hx⟩
  · intro h
    have hle := hmax x h.2
    exact ⟨h.2, by omega⟩

private theorem filter_lt_erase_of_lt {s : Finset ℕ} {M y : ℕ} (_hy : y ∈ s) (hym : y < M) :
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

/-- Subsums are monotone in the set they are taken from. -/
theorem subsum_mono {b : ℕ} {S : Finset ℕ} (hS : S ⊆ b.properDivisors) {t : Finset ℕ}
    (ht : t ⊆ S) (i : ℤ) (hts : ∑ d ∈ t, (d : ℤ) = i) :
    ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = i :=
  ⟨ t, ht.trans hS, hts ⟩

/-- The criterion over the integers: an integer target up to the sum of `s` is an integer subsum. -/
theorem subsums_of_complete_z {s : Finset ℕ}
    (hc : ∀ y ∈ s, y ≤ 1 + ∑ x ∈ s.filter (fun x => x < y), x) {k : ℕ}
    (hk : k ≤ ∑ x ∈ s, x) : ∃ t ⊆ s, ∑ x ∈ t, (x : ℤ) = (k : ℤ) := by
  obtain ⟨t, ht, hts⟩ := subsums_of_complete hc k hk
  refine ⟨t, ht, ?_ ⟩
  have h : ((∑ x ∈ t, x : ℕ) : ℤ) = (k : ℤ) := by exact_mod_cast hts
  rwa [Nat.cast_sum] at h

/-- **The coverage glue (`hcov` of the leaf contract).** A complete subset of `b.properDivisors` whose sum
reaches `P - E` covers the leaf's whole interval `[E, P - E]` by subsums of `b.properDivisors`. -/
theorem coverage_of_complete {b : ℕ} {S : Finset ℕ} (hS : S ⊆ b.properDivisors)
    (hc : ∀ y ∈ S, y ≤ 1 + ∑ x ∈ S.filter (fun x => x < y), x)
    {E P : ℤ} (hE : 0 ≤ E) (hsum : P - E ≤ ∑ x ∈ S, (x : ℤ)) :
    ∀ y : ℤ, E ≤ y → y ≤ P - E → ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = y := by
  intro y hyE hyP
  have hy0 : 0 ≤ y := by omega
  set k := y.toNat with hk
  have hky : (k : ℤ) = y := Int.toNat_of_nonneg hy0
  have hkb : k ≤ ∑ x ∈ S, x := by
    have h : (k : ℤ) ≤ ∑ x ∈ S, (x : ℤ) := by
      rw [hky]
      omega
    rw [← Nat.cast_sum] at h
    exact_mod_cast h
  obtain ⟨t, ht, hts⟩ := subsums_of_complete_z hc (k := k) hkb
  exact ⟨t, ht.trans hS, by rw [hky.symm]; exact hts⟩

/-- **The density glue (`hden` of the leaf contract).** If a complete subset of `b.properDivisors` reaches
`P`, every target below `P` is itself a subsum, so the leaf's density premise holds at any gap `G` with
`≤ G`: take `i = k`. -/
theorem density_of_complete {b : ℕ} {S : Finset ℕ} (hS : S ⊆ b.properDivisors)
    (hc : ∀ y ∈ S, y ≤ 1 + ∑ x ∈ S.filter (fun x => x < y), x)
    {P : ℕ} (hsum : P ≤ ∑ x ∈ S, x) (G : ℤ) (hG : 1 ≤ G) :
    ∀ k : ℤ, 0 ≤ k → k < (P : ℤ) →
      ∃ i : ℤ, (∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = i) ∧ k - G < i ∧ i ≤ k := by
  intro k hk0 hkP
  set i := k.toNat with hi
  have hki : (i : ℤ) = k := Int.toNat_of_nonneg hk0
  have hlt : i < P := by
    have h : (i : ℤ) < (P : ℤ) := by
      rw [hki]
      exact hkP
    exact_mod_cast h
  have hkb : i ≤ ∑ x ∈ S, x := Nat.le_of_lt (Nat.lt_of_lt_of_le hlt hsum)
  obtain ⟨t, ht, hts⟩ := subsums_of_complete_z hc (k := i) hkb
  refine ⟨(i : ℤ), subsum_mono hS ht i hts, ?_, ?_ ⟩
  omega
  omega

end LaneCov
