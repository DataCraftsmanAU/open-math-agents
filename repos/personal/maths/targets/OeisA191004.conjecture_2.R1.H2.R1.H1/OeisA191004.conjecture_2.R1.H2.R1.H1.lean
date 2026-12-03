import OMAReductions.R_OeisA191004_conjecture_2_R1_H2_R1
import Mathlib

/-!
# Proof of `OeisA191004.conjecture_2.R1.H2.R1.H1`

`H1` is the range `3003 < m <= 5000`: every odd `m` outside the four exceptions is
`p + 2q` with `p`, `q` prime and `jacobiSym q p' = 1` for every prime `p'` dividing `m`.
The search keeps `q` below 920, so each Jacobi symbol is over small numbers and
`norm_num` certifies the whole bounded quantifier over `m.primeFactors`. Even `m` and the
four exceptions close on the hypotheses, which the segments take as arguments. Chunked
into 8 lemmas of 250 cases.
The witness table comes from an exhaustive search outside Lean (tmp/wit_batch22.py),
which is also the STEP 0 truth check: every case in the range is covered. Primality and
the Jacobi symbols go through `norm_num`, arithmetic through `decide`: `decide` on
`Nat.Prime` needs a recursion depth in the tens of thousands and costs a 290-case file
about 360 s against 4 s here. The cases the hypotheses exclude are closed from the
hypothesis. The theorem is top level for the desk guard.
-/

/-- The finite statement, named so the segments and the dispatcher stay short. -/
private def P (m : ℕ) : Prop :=
  ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ m = p + 2 * q ∧
    ∀ p' ∈ m.primeFactors, jacobiSym (q : ℤ) p' = 1

private theorem seg0 : ∀ k, 3004 ≤ k → k ≤ 3253 → Odd k → k ∉ ({105, 247, 255, 1105} : Finset ℕ) → P k := by
  intro k hlo hhi hodd hmem
  interval_cases k
  · exact absurd hodd (by decide)
  · exact ⟨2803, 101, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2801, 103, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2971, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3001, 5, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2711, 151, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2713, 151, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2971, 23, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2957, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2287, 367, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3019, 2, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2963, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2953, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2971, 29, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2957, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3019, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2953, 41, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2999, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3001, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3037, 2, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2957, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨1783, 631, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3041, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3011, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3037, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2887, 83, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2897, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3019, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2593, 233, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2843, 109, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2917, 73, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2887, 89, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3041, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2311, 379, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3049, 11, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2819, 127, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2953, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2803, 137, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2861, 109, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2719, 181, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3001, 41, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3023, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3001, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3079, 5, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2777, 157, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3067, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2953, 71, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3011, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3061, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2887, 107, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2801, 151, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2803, 151, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3049, 29, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3023, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2857, 127, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3067, 23, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2957, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3079, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3109, 5, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3083, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3061, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3067, 29, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2801, 163, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2467, 331, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3121, 5, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3011, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2677, 229, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3079, 29, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2777, 181, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3079, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3121, 11, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2843, 151, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3121, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2971, 89, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2729, 211, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3067, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2953, 101, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3083, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3037, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3019, 71, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3137, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2887, 139, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3163, 2, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3163, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2917, 127, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3079, 47, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3137, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2731, 223, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3061, 59, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3119, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3169, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2803, 191, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3041, 73, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3163, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3187, 2, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2999, 97, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3037, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2851, 173, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3041, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨1879, 661, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3181, 11, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2903, 151, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3181, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3163, 23, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3089, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3079, 67, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3037, 89, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3203, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2917, 151, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3187, 17, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3089, 67, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3163, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3181, 23, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3167, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2749, 241, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3019, 107, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2693, 271, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2683, 277, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3229, 5, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3083, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2689, 277, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2467, 389, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3221, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3163, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3229, 11, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3119, 67, by norm_num, by norm_num, by decide, by norm_num⟩

private theorem seg1 : ∀ k, 3254 ≤ k → k ≤ 3503 → Odd k → k ∉ ({105, 247, 255, 1105} : Finset ℕ) → P k := by
  intro k hlo hhi hodd hmem
  interval_cases k
  · exact absurd hodd (by decide)
  · exact ⟨3037, 109, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3253, 2, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3221, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2803, 229, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3257, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3203, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3061, 103, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3163, 53, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2909, 181, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3259, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3253, 11, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3251, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3253, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3163, 59, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3209, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3163, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3121, 83, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨1571, 859, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3169, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3271, 11, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3257, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3163, 67, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3253, 23, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3083, 109, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3229, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3187, 59, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3221, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3187, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2677, 317, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3307, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨1657, 829, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3019, 149, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2753, 283, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3259, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3229, 47, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2243, 541, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3301, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3319, 5, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3257, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3271, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3217, 59, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3331, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3253, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3307, 17, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3257, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3307, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3313, 17, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2903, 223, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3229, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3331, 11, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2957, 199, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3343, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3301, 29, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3347, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3037, 163, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3307, 29, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2693, 337, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3331, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3361, 5, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3119, 127, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3313, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3271, 53, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2957, 211, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3079, 151, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2857, 263, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2963, 211, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3373, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3343, 23, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3329, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3187, 103, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3373, 11, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3371, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2953, 223, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3391, 5, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3329, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3187, 109, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3313, 47, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3023, 193, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3373, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3391, 11, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2957, 229, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3163, 127, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3413, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2963, 229, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3121, 151, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3307, 59, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2333, 547, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3391, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3253, 89, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3407, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3313, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3079, 179, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2741, 349, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3307, 67, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3301, 71, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3023, 211, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3433, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3343, 53, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨1613, 919, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3319, 67, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3313, 71, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3371, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3433, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3187, 137, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3449, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2803, 331, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3461, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3463, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3313, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3469, 2, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3413, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3331, 73, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3121, 179, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3467, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3457, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2767, 359, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3413, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3331, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3373, 59, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3407, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3457, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3391, 53, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3461, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3463, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3499, 2, by norm_num, by norm_num, by decide, by norm_num⟩

private theorem seg2 : ∀ k, 3504 ≤ k → k ≤ 3753 → Odd k → k ∉ ({105, 247, 255, 1105} : Finset ℕ) → P k := by
  intro k hlo hhi hodd hmem
  interval_cases k
  · exact absurd hodd (by decide)
  · exact ⟨3467, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3253, 127, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3499, 5, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3389, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3391, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3313, 101, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3511, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3217, 151, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3517, 2, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2657, 433, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2767, 379, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3313, 107, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3407, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3457, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3391, 71, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2777, 379, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3511, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3533, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3467, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3469, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3187, 179, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3533, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3463, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3517, 17, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2399, 577, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3517, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3463, 47, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3533, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3343, 109, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3541, 11, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2687, 439, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3361, 103, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3547, 11, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3533, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3511, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3217, 179, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3359, 109, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3457, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3571, 5, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3461, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3463, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3469, 59, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3583, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3037, 277, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3499, 47, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3533, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2731, 433, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3593, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2399, 601, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3517, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3547, 29, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3413, 97, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3463, 73, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3517, 47, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3607, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3457, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3613, 2, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2957, 331, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3583, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3617, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3407, 109, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3313, 157, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3583, 23, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3617, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3559, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3433, 101, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3631, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3613, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3631, 5, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3617, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3607, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3643, 2, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3371, 139, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3613, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3547, 53, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2333, 661, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3631, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3637, 11, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3359, 151, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3529, 67, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3583, 41, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3581, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3643, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3637, 17, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3539, 67, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3517, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3559, 59, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3557, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3463, 109, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3541, 71, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3323, 181, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3673, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3391, 149, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3617, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3631, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3673, 11, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3691, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3313, 193, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3691, 5, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3449, 127, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3583, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3701, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3671, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3637, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3709, 2, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3677, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3559, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3709, 5, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3527, 97, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3469, 127, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3343, 191, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3701, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3067, 331, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3517, 107, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3727, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3673, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3643, 47, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3701, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3607, 67, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3697, 23, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3083, 331, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3673, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3607, 71, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3617, 67, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3739, 7, by norm_num, by norm_num, by decide, by norm_num⟩

private theorem seg3 : ∀ k, 3754 ≤ k → k ≤ 4003 → Odd k → k ∉ ({105, 247, 255, 1105} : Finset ℕ) → P k := by
  intro k hlo hhi hodd hmem
  interval_cases k
  · exact absurd hodd (by decide)
  · exact ⟨3637, 59, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3671, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3673, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3727, 17, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3677, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3607, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3761, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3623, 73, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3697, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3727, 23, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2897, 439, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3691, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3769, 5, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3767, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3697, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3607, 89, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3701, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3727, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3697, 47, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3767, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3733, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3583, 107, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3581, 109, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3727, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3797, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3767, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3793, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3343, 233, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3797, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3607, 103, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3673, 71, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3359, 229, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3673, 73, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3739, 41, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3797, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3163, 331, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3793, 17, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2687, 571, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3793, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3727, 53, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3677, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3823, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3833, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3779, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3517, 163, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3583, 131, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3821, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3823, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3793, 29, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3847, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3793, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3559, 149, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3821, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3547, 157, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3697, 83, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3203, 331, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3853, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3691, 89, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2957, 457, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3847, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3793, 41, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3851, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3433, 223, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3877, 2, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3221, 331, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3583, 151, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3881, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3767, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3877, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3727, 83, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3617, 139, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3823, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3673, 113, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3779, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3877, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3727, 89, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3821, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3691, 109, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3907, 2, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3659, 127, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3697, 109, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3823, 47, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3797, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3907, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3917, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3863, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3793, 67, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3919, 5, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3797, 67, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3607, 163, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3877, 29, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3623, 157, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3853, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3919, 11, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3917, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3823, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3853, 47, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3943, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3733, 109, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3919, 17, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3533, 211, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3943, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3877, 41, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3923, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3889, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3607, 179, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3929, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3643, 163, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3877, 47, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3767, 103, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3517, 229, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3583, 197, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3917, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3823, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3769, 107, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3863, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3853, 67, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3931, 29, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3833, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3931, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3877, 59, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3923, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3793, 103, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3943, 29, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3989, 7, by norm_num, by norm_num, by decide, by norm_num⟩

private theorem seg4 : ∀ k, 4004 ≤ k → k ≤ 4253 → Odd k → k ∉ ({105, 247, 255, 1105} : Finset ℕ) → P k := by
  intro k hlo hhi hodd hmem
  interval_cases k
  · exact absurd hodd (by decide)
  · exact ⟨3847, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4003, 2, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3923, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3877, 67, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3931, 41, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2777, 619, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3739, 139, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4013, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3947, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3889, 67, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3967, 29, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4001, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4003, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4021, 5, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4027, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3877, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3943, 47, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2957, 541, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4027, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3697, 173, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4007, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3733, 157, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4027, 11, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3989, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3967, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3877, 89, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4051, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3853, 103, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4051, 5, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3929, 67, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4003, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4021, 23, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3911, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3793, 139, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4051, 11, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3677, 199, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4003, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4073, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4007, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4057, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3607, 239, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4049, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3607, 241, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3793, 149, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3779, 157, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3673, 211, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4093, 2, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4073, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3967, 67, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3301, 401, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3947, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4093, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4051, 29, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3413, 349, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4099, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3853, 131, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4111, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4057, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3919, 101, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3797, 163, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3727, 199, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4093, 17, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4091, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4093, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4099, 17, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4073, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4051, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4133, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4079, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4129, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4027, 59, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2381, 883, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4111, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4093, 29, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4139, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3733, 211, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3691, 233, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4133, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3463, 349, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4157, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3863, 151, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4021, 73, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4159, 5, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4013, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4051, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4153, 11, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4139, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4093, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4159, 11, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3989, 97, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3967, 109, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3253, 467, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3191, 499, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4129, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4051, 71, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4157, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4159, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3697, 251, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4139, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4177, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3907, 149, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4133, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3331, 439, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4201, 5, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4079, 67, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4153, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4099, 59, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4157, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3967, 127, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4219, 2, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3947, 139, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4153, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4219, 5, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4217, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3931, 151, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4093, 71, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4091, 73, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4201, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4231, 5, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4157, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3943, 151, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4243, 2, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4091, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4129, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4111, 71, by norm_num, by norm_num, by decide, by norm_num⟩

private theorem seg5 : ∀ k, 4254 ≤ k → k ≤ 4503 → Odd k → k ∉ ({105, 247, 255, 1105} : Finset ℕ) → P k := by
  intro k hlo hhi hodd hmem
  interval_cases k
  · exact absurd hodd (by decide)
  · exact ⟨3833, 211, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4051, 103, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4253, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4139, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4129, 67, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3547, 359, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4241, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3907, 181, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4261, 5, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4019, 127, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4153, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3583, 347, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3917, 181, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4243, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4177, 53, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4127, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4273, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4111, 89, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4217, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4219, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4177, 59, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4211, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4273, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3943, 179, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4217, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3547, 379, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3793, 257, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3923, 193, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4297, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4219, 47, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4253, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4243, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4297, 11, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2939, 691, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3529, 397, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4243, 41, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4289, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4051, 139, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3469, 431, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4259, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4297, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4231, 53, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4253, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4327, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4297, 23, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4283, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4093, 127, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4339, 5, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4229, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4231, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4297, 29, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4283, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4201, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4357, 2, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4289, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4243, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4273, 47, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3923, 223, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4357, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4339, 17, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4217, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4363, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4261, 59, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4019, 181, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4261, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4327, 29, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3821, 283, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3463, 463, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4297, 47, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4007, 193, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4273, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4231, 83, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4001, 199, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4099, 151, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4297, 53, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4283, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4153, 127, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4363, 23, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4049, 181, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4339, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4357, 29, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4283, 67, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4357, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4363, 29, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4409, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4027, 199, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3709, 359, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4271, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4357, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4051, 191, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4397, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4231, 103, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4177, 131, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4139, 151, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4129, 157, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4423, 11, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4421, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4423, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4441, 5, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4447, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4093, 181, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4231, 113, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4373, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4447, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4457, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3923, 271, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4153, 157, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4243, 113, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4157, 157, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3919, 277, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4357, 59, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4019, 229, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4441, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4339, 71, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4349, 67, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3607, 439, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4483, 2, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4451, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4357, 67, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4447, 23, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3797, 349, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4339, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4493, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4079, 211, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4357, 73, by norm_num, by norm_num, by decide, by norm_num⟩

private theorem seg6 : ∀ k, 4504 ≤ k → k ≤ 4753 → Odd k → k ∉ ({105, 247, 255, 1105} : Finset ℕ) → P k := by
  intro k hlo hhi hodd hmem
  interval_cases k
  · exact absurd hodd (by decide)
  · exact ⟨4327, 89, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4493, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4447, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4297, 107, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4507, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4357, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4339, 89, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4457, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4447, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4517, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3527, 499, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4513, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4423, 53, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3557, 487, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4519, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4357, 89, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4259, 139, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4093, 223, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4519, 11, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4217, 163, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4507, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4513, 17, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4523, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4297, 127, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4219, 167, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4517, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4423, 67, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4357, 101, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4547, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4441, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4447, 59, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4493, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4483, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4549, 11, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4547, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4357, 109, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4519, 29, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4457, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4507, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4561, 11, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4283, 151, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4513, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4363, 113, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4517, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4567, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4297, 149, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4591, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4441, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4519, 41, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4517, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4567, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4603, 2, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4603, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4597, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4591, 11, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4457, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4603, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4273, 173, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4583, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4297, 163, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4603, 11, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4409, 109, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4603, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4621, 5, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4079, 277, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4597, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4603, 17, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4517, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨2803, 919, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4637, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4523, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4561, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4639, 5, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4637, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4447, 103, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4357, 149, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4651, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4441, 109, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4651, 5, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4637, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4507, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4621, 23, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3671, 499, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4597, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4651, 11, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4217, 229, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4663, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4673, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4643, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4597, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4507, 89, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4493, 97, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4663, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4657, 17, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4139, 277, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4657, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4423, 137, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4157, 271, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4639, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4657, 23, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4547, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4621, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4591, 59, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4637, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4651, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4597, 59, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4523, 97, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4513, 103, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4663, 29, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4517, 103, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4567, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4621, 53, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4723, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4273, 229, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4651, 41, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4673, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4663, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4597, 71, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4547, 97, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4129, 307, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4243, 251, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4673, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4723, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4729, 11, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4451, 151, by norm_num, by norm_num, by decide, by norm_num⟩

private theorem seg7 : ∀ k, 4754 ≤ k → k ≤ 5000 → Odd k → k ∉ ({105, 247, 255, 1105} : Finset ℕ) → P k := by
  intro k hlo hhi hodd hmem
  interval_cases k
  · exact absurd hodd (by decide)
  · exact ⟨4597, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4591, 83, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4733, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4507, 127, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4657, 53, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4547, 109, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4549, 109, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4759, 5, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4649, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4639, 67, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4657, 59, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4691, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4621, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4723, 29, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4637, 73, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4423, 181, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4621, 83, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4783, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4729, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4789, 2, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4493, 151, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4591, 103, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4793, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4583, 109, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4729, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4723, 41, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4481, 163, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4723, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4297, 257, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4799, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4657, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4813, 2, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4793, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4759, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4597, 113, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4547, 139, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4801, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4723, 53, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4673, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4447, 193, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4813, 11, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4751, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4813, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4723, 59, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4481, 181, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3583, 631, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3529, 659, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4643, 103, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4093, 379, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4759, 47, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4817, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4783, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4513, 173, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4799, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4801, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4723, 71, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4733, 67, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4831, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4861, 5, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4799, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4597, 139, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4831, 23, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4793, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4759, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4861, 11, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4127, 379, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4861, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4783, 53, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4817, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4231, 331, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4357, 269, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4643, 127, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4597, 151, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3607, 647, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4889, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4783, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4441, 233, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4903, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4657, 127, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4909, 2, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4877, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4783, 67, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4909, 5, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3779, 571, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4789, 67, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4723, 101, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4721, 103, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4603, 163, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4813, 59, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4871, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4273, 331, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4933, 2, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4481, 229, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4903, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4937, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨3863, 541, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4861, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4903, 23, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4889, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4831, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4813, 71, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4951, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4561, 199, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4951, 5, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4877, 43, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4903, 31, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4861, 53, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4943, 13, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4933, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4951, 11, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4817, 79, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4651, 163, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4973, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4523, 229, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4909, 37, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4783, 101, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4973, 7, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4951, 19, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4987, 2, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4987, 3, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4297, 349, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4951, 23, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)
  · exact ⟨4877, 61, by norm_num, by norm_num, by decide, by norm_num⟩
  · exact absurd hodd (by decide)

theorem OMA.solution : OMA.R_OeisA191004_conjecture_2_R1_H2_R1.H1 := by
  intro m c0 c1 c2 c3
  show P m
  by_cases h0 : m ≤ 3253
  { exact seg0 m (by omega) h0 c1 c2 }
  by_cases h1 : m ≤ 3503
  { exact seg1 m (by omega) h1 c1 c2 }
  by_cases h2 : m ≤ 3753
  { exact seg2 m (by omega) h2 c1 c2 }
  by_cases h3 : m ≤ 4003
  { exact seg3 m (by omega) h3 c1 c2 }
  by_cases h4 : m ≤ 4253
  { exact seg4 m (by omega) h4 c1 c2 }
  by_cases h5 : m ≤ 4503
  { exact seg5 m (by omega) h5 c1 c2 }
  by_cases h6 : m ≤ 4753
  { exact seg6 m (by omega) h6 c1 c2 }
  exact seg7 m (by omega) c1 c2 c3
