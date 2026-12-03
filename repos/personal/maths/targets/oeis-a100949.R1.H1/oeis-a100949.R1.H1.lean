import OMAReductions.R_oeis_a100949_R1
import Mathlib

/-!
# Proof of `oeis-a100949.R1.H1`

`H1` is the range `n <= 50` of Marnell's conjecture on A100949: every `n > 10` is a sum of a
prime and a semiprime, so `a n`, which counts the primes `p < n` with `n - p` a semiprime, is
positive. One prime part per `n` is enough, and the table gives one for every `n` from 11 to
50. Per case the kernel sees three numeral facts: primality of `p` by `norm_num`, the
factor count of `n - p`, and `p < n`.
-/

namespace OMA.Proof_oeis_a100949

open OMA.S_oeis_a100949

/-- A prime part whose complement is a semiprime is a member of the counted `Finset`. -/
theorem pos_of_part {n p : ℕ} (hp : p.Prime) (hs : IsSemiprime (n - p)) (hlt : p < n) :
    0 < a n := by
  unfold a
  refine Finset.card_pos.mpr ⟨p, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hlt, ⟨hp, hs⟩⟩⟩

end OMA.Proof_oeis_a100949

theorem OMA.solution : OMA.R_oeis_a100949_R1.H1 := by
  intro n hn hpos
  interval_cases n
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 2) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 2) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 3) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 5) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 5) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 2) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 2) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 3) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 5) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 5) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 7) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 7) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 2) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 2) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 3) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 5) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 2) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 2) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 3) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 5) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 5) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 7) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 7) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 13) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 2) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 2) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 2) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 3) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 5) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 2) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 2) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 3) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 5) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 5) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 7) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 7) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 13) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 2) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 3) (by norm_num) (by decide) (by decide)
  · refine OMA.Proof_oeis_a100949.pos_of_part (p := 11) (by norm_num) (by decide) (by decide)
