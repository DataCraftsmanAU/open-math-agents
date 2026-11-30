import OMAReductions.R_oeis_a193101_R1

/-!
# Step oeis-a193101.R1.H1: five A004006 values reach every n <= 300

`f m = (m^3 + 5m) / 6` is A004006, and A193101 conjectures that every n is a sum of at most five of its
values. Since `f 0 = 0`, at most five is the same as exactly five, so the finite half of the reduction is:
every `n <= 300` is `f a + f b + f c + f d + f e`.

The summands are forced: `f 13 = 377 > 300`, so only `f 0 .. f 12` can appear, which is 13 values and
6188 multisets of five. A search over those gives a representation for all 301 values of n, and each
witness is packed into one Nat as five base 16 digits, so the table is 301 numbers and the kernel check is
one `decide` over `List.range 301` that only adds, divides and takes moduli of numerals.

The statement is pure Nat arithmetic (no rationals, no casts), so this is the cheapest large leaf shape on
the desk: a search in Python, a packed table, one `decide`.
-/

namespace A193

private def c0 : List ℕ := [0, 65536, 69632, 131072, 135168, 135424, 139264, 196608, 200704, 200960, 204800, 205056, 205072, 205312, 262144, 266240, 266496, 270336, 270592, 270608, 270848, 274432, 274688, 274704, 274944, 327680, 331776, 332032, 335872, 336128, 336144, 336384]
private def c1 : List ℕ := [339968, 340224, 340240, 340480, 340496, 340497, 340512, 344064, 344320, 393216, 397312, 397568, 401408, 401664, 344832, 401920, 405504, 405760, 348160, 348416, 348432, 348672, 348688, 409600, 409856, 348928, 410112, 410128, 348960, 410144, 410368, 458752]
private def c2 : List ℕ := [462848, 463104, 466944, 467200, 467216, 467456, 471040, 471296, 471312, 471552, 471568, 349440, 349456, 475136, 475392, 475408, 475648, 475664, 417792, 418048, 475904, 418304, 418320, 475936, 479232, 479488, 479504, 479744, 524288, 528384, 528640, 532480]
private def c3 : List ℕ := [532736, 532752, 532992, 536576, 536832, 536848, 537088, 537104, 483328, 483584, 540672, 540928, 540944, 541184, 541200, 484096, 484112, 541440, 541456, 541457, 541472, 544768, 545024, 545040, 545280, 545296, 545297, 419328, 545536, 545552, 487424, 487680]
private def c4 : List ℕ := [487696, 589824, 593920, 594176, 598016, 548864, 549120, 598528, 602112, 602368, 602384, 602624, 549632, 549648, 546048, 606208, 606464, 484864, 606720, 549888, 549904, 606752, 606976, 488704, 488720, 607008, 610304, 552960, 553216, 610816, 553472, 553488]
private def c5 : List ℕ := [610848, 611072, 553728, 553744, 611104, 553760, 553761, 488960, 611328, 553984, 614400, 614656, 614672, 614912, 550400, 655360, 659456, 659712, 663552, 663808, 554240, 664064, 667648, 667904, 557056, 557312, 557328, 557568, 557584, 671744, 672000, 557824]
private def c6 : List ℕ := [618496, 618752, 618768, 619008, 672512, 672528, 558080, 619264, 675840, 676096, 676112, 676352, 676368, 558128, 619520, 676608, 676624, 558336, 558352, 615936, 615952, 619568, 676864, 676880, 679936, 680192, 554752, 680448, 680464, 622592, 622848, 680704]
private def c7 : List ℕ := [623104, 677120, 677136, 623136, 623360, 623376, 680960, 720896, 724992, 725248, 729088, 729344, 729360, 729600, 733184, 733440, 733456, 733696, 733712, 554832, 733728, 737280, 737536, 558848, 737792, 737808, 558880, 737824, 738048, 738064, 558896, 620288]
private def c8 : List ℕ := [741376, 741632, 626688, 626944, 626960, 627200, 624128, 742144, 742160, 627456, 627472, 688128, 688384, 688400, 688640, 688656, 745472, 745728, 688896, 745984, 559104, 559120, 746016, 746240, 746256, 689152, 689168, 627968, 624384, 624400, 746496, 746512]
private def c9 : List ℕ := [689200, 746528, 628016, 624432, 689408, 689424, 749568, 749824, 749840, 750080, 786432, 790528, 790784, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]

private def chunks : List (List ℕ) := [c0, c1, c2, c3, c4, c5, c6, c7, c8, c9]

/-- The packed witness for n: five base 16 digits, each an index m such that f m is a summand. -/
def W (n : ℕ) : ℕ := (chunks.getD (n / 32) ([] : List ℕ)).getD (n % 32) 0

set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
/-- One kernel check of all 301 witnesses. -/
private theorem W_ok : ∀ n ∈ List.range 301,
    n = OMA.S_oeis_a193101.f (W n % 16) + OMA.S_oeis_a193101.f ((W n / 16) % 16) + OMA.S_oeis_a193101.f ((W n / 256) % 16) + OMA.S_oeis_a193101.f ((W n / 4096) % 16) + OMA.S_oeis_a193101.f (W n / 65536) := by
  decide

end A193

open A193


theorem OMA.solution : OMA.R_oeis_a193101_R1.H1 := by
  intro n hn
  exact ⟨W n % 16, (W n / 16) % 16, (W n / 256) % 16, (W n / 4096) % 16, W n / 65536,
    A193.W_ok n (List.mem_range.mpr (by omega))⟩
