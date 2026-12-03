import OMAReductions.R_oeis_a155860_R1
import Mathlib

/-!
# Proof of `oeis-a155860.R1.H1`

`H1` is the finite range: every odd `10 < m <= 300` is `p + 2^x + 3*2^y` with `p` an odd
prime and `x, y >= 1`. Even `m` contradict `Odd m` and close on that hypothesis.
The witness table comes from an exhaustive search outside Lean (tmp/gen_batch19.py),
which is also the STEP 0 truth check: every case in the range is covered. Primality is
discharged by `norm_num`, which proves each `Nat.Prime` in milliseconds, and the rest by
`decide`; `decide` on `Nat.Prime` needs a recursion depth in the tens of thousands, and a
file that asks for it costs ten times as long to elaborate. Cases the hypotheses exclude
close on the hypothesis itself. The theorem is top level for the desk guard.
-/

theorem OMA.solution : OMA.R_oeis_a155860_R1.H1 := by
  intro m hm hodd hgt
  interval_cases m
  · exact ⟨3, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨5, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨7, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨3, 1, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨11, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨13, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨13, 2, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨17, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨19, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨3, 1, 3, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨23, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨19, 1, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨19, 2, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨29, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨31, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨31, 2, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨29, 1, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨37, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨37, 2, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨41, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨43, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨3, 1, 4, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨47, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨43, 1, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨43, 2, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨53, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨37, 1, 3, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨37, 2, 3, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨59, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨61, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨61, 2, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨59, 1, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨67, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨67, 2, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨71, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨73, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨73, 2, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨71, 1, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨79, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨79, 2, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨83, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨79, 1, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨79, 2, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨89, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨73, 1, 3, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨3, 1, 5, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨89, 1, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨97, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨97, 2, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨101, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨103, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨103, 2, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨107, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨109, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨109, 2, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨113, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨109, 1, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨109, 2, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨113, 1, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨103, 1, 3, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨103, 2, 3, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨107, 1, 3, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨127, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨127, 2, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨131, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨127, 1, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨127, 2, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨137, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨139, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨139, 2, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨137, 1, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨139, 1, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨139, 2, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨149, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨151, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨151, 2, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨149, 1, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨157, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨157, 2, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨71, 1, 5, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨163, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨163, 2, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨167, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨163, 1, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨163, 2, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨173, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨157, 1, 3, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨157, 2, 3, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨179, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨181, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨181, 2, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨179, 1, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨181, 1, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨3, 1, 6, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨191, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨193, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨193, 2, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨197, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨199, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨199, 2, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨197, 1, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨199, 1, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨199, 2, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨191, 1, 3, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨211, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨211, 2, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨197, 1, 3, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨211, 1, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨211, 2, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨179, 1, 4, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨223, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨223, 2, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨227, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨229, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨229, 2, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨233, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨229, 1, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨229, 2, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨239, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨241, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨241, 2, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨239, 1, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨241, 1, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨241, 2, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨251, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨211, 1, 4, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨211, 2, 4, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨257, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨241, 1, 3, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨241, 2, 3, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨263, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨223, 1, 4, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨223, 2, 4, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨269, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨271, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨271, 2, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨269, 1, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨277, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨277, 2, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨281, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨283, 1, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨283, 2, 1, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨281, 1, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨283, 1, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨283, 2, 2, by norm_num, by decide, by decide, by decide, by decide⟩
  · exact absurd hodd (by decide)
