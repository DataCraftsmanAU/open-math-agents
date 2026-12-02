import OMAReductions.R_oeis_a224794_R1
import Mathlib

/-!
# Proof of `oeis-a224794.R1.H1`

`H1` is the finite range: every odd `m <= 300` that is not a cube is `2p - q^3` with `p`
and `q` both prime. Even `m` close on `Odd m` and `1, 8, 27, 64, 125, 216` on the cube
hypothesis.
The witness table comes from an exhaustive search outside Lean (tmp/wit_batch20.py),
which is also the STEP 0 truth check: every case in the range is covered. Primality is
discharged by `norm_num`, which proves an 8-digit `Nat.Prime` in tens of milliseconds;
`decide` on the same proposition needs a recursion depth in the tens of thousands and
costs a 290-case file about 360 s against 4 s here. Cases the hypotheses exclude never
appear: `interval_cases` honours the bounds in the context. The theorem is top level for
the desk guard.
-/

theorem OMA.solution : OMA.R_oeis_a224794_R1.H1 := by
  intro m hm hodd hnc
  interval_cases m
  · exact absurd hodd (by decide)
  · exact absurd (⟨1, by decide⟩ : ∃ c, 1 = c ^ 3) hnc
  · exact absurd hodd (by decide)
  · exact ⟨173, 7, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨2459, 17, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨17, 3, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨67, 5, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨19, 3, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨113497, 61, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨179, 7, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨71, 5, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨23, 3, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨73, 5, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨677, 11, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨25339, 37, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact absurd (⟨3, by decide⟩ : ∃ c, 27 = c ^ 3) hnc
  · exact absurd hodd (by decide)
  · exact ⟨74453, 53, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨29, 3, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨79, 5, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨31, 3, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨1117, 13, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨191, 7, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨83, 5, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨193, 7, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨25349, 37, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨37, 3, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨1123, 13, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨197, 7, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨89, 5, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨41, 3, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨3594557, 193, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨43, 3, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨1129, 13, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨3461, 19, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨12227, 29, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨47, 3, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨97, 5, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨701, 11, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨647551, 109, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨3467, 19, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨101, 5, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨53, 3, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨103, 5, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨1124087, 131, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨647557, 109, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨709, 11, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨107, 5, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨59, 3, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨109, 5, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨61, 3, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨113539, 61, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨6133, 23, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨113, 5, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨223, 7, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨1151, 13, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨67, 3, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨1153, 13, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨227, 7, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨12251, 29, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨71, 3, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨12253, 29, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨73, 3, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨194569, 73, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨233, 7, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact absurd (⟨5, by decide⟩ : ∃ c, 125 = c ^ 3) hnc
  · exact absurd hodd (by decide)
  · exact ⟨18132409, 331, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨127, 5, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨79, 3, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨113557, 61, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨239, 7, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨131, 5, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨83, 3, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨74509, 53, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨102761, 59, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨1171, 13, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨739, 11, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨137, 5, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨89, 3, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨139, 5, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨743, 11, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨647593, 109, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨251, 7, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨515231, 101, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨3511, 19, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨1181, 13, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨97, 3, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨25411, 37, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨257, 7, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨149, 5, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨101, 3, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨151, 5, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨103, 3, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨456427, 97, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨263, 7, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨2549, 17, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨107, 3, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨157, 5, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨109, 3, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨25423, 37, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨269, 7, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨721547, 113, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨113, 3, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨163, 5, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨179057, 71, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨1201, 13, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨769, 11, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨167, 5, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨277, 7, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨12301, 29, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨773, 11, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨6998869, 241, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨281, 7, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨173, 5, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨283, 7, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨25439, 37, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨127, 3, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨1213, 13, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨6199, 23, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨179, 5, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨131, 3, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨181, 5, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨6203, 23, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨25447, 37, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨293, 7, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨2579, 17, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨137, 3, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨1223, 13, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨139, 3, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨25453, 37, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨3557, 19, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨191, 5, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨3559, 19, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨193, 5, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨797, 11, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨1231, 13, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨6217, 23, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨197, 5, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨149, 3, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨199, 5, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨151, 3, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨1237, 13, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨311, 7, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨6324809, 233, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨313, 7, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨25469, 37, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨157, 3, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨25471, 37, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨317, 7, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨34607, 41, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨39901, 43, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨211, 5, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
  · exact ⟨163, 3, by norm_num, by norm_num, by decide⟩
  · exact absurd hodd (by decide)
