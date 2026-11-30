import OMAReductions.R_oeis_a343268_R1
import Mathlib

/-
A343268, hypothesis H1: 1772 is not a sum of four terms of A020330.

A term of A020330 is m * (2 ^ k + 1) with 1 <= k and 2 ^ (k - 1) <= m < 2 ^ k, so a term at most
1772 has k <= 5: at k = 6 the smallest term is 2 ^ 5 * (2 ^ 6 + 1) = 2080. BS is the list of the 31
terms this leaves, proved complete by mem_BS, and PS is the list of the 334 distinct sums of two of
them. Two kernel computations do the rest: close_pair says every sum of two members of BS is in PS,
and no_pair says no member s of PS has 1772 - s in PS. If 1772 were a sum a + b + c + d of four
terms, then a + b and c + d would be two members of PS summing to 1772, which no_pair forbids.
-/

namespace OMA.A343268

private def BS : List ℕ :=
  [3, 10, 15, 36, 45, 54, 63, 136, 153, 170, 187, 204, 221, 238, 255, 528, 561, 594, 627, 660,
    693, 726, 759, 792, 825, 858, 891, 924, 957, 990, 1023]

set_option maxRecDepth 4000 in

private def PS : List ℕ :=
  [6, 13, 18, 20, 25, 30, 39, 46, 48, 51, 55, 57, 60, 64, 66, 69, 72, 73, 78, 81, 90, 99, 108,
    117, 126, 139, 146, 151, 156, 163, 168, 172, 173, 180, 181, 185, 189, 190, 197, 198, 199,
    202, 206, 207, 214, 215, 216, 219, 223, 224, 231, 232, 233, 236, 240, 241, 248, 249, 250,
    253, 257, 258, 265, 266, 267, 270, 272, 274, 275, 283, 284, 289, 291, 292, 300, 301, 306,
    309, 318, 323, 340, 357, 374, 391, 408, 425, 442, 459, 476, 493, 510, 531, 538, 543, 564,
    571, 573, 576, 582, 591, 597, 604, 606, 609, 615, 624, 630, 637, 639, 642, 648, 657, 663,
    664, 670, 672, 675, 681, 690, 696, 697, 698, 703, 705, 708, 714, 715, 723, 729, 730, 731,
    732, 736, 738, 741, 747, 748, 749, 756, 762, 763, 764, 765, 766, 769, 771, 774, 780, 781,
    782, 783, 789, 795, 796, 797, 798, 799, 802, 804, 807, 813, 814, 815, 816, 822, 828, 829,
    830, 831, 832, 835, 837, 840, 846, 847, 848, 849, 855, 861, 862, 863, 864, 865, 868, 870,
    873, 879, 880, 881, 882, 888, 894, 895, 896, 897, 898, 901, 903, 906, 912, 913, 914, 915,
    921, 927, 928, 929, 930, 931, 934, 936, 939, 945, 946, 947, 948, 954, 960, 961, 962, 963,
    964, 967, 969, 972, 978, 979, 980, 981, 987, 993, 994, 995, 996, 997, 1000, 1002, 1005,
    1011, 1012, 1013, 1014, 1020, 1026, 1027, 1028, 1029, 1030, 1033, 1035, 1038, 1044, 1045,
    1046, 1047, 1053, 1056, 1059, 1060, 1061, 1062, 1063, 1068, 1077, 1078, 1079, 1080, 1086,
    1089, 1093, 1094, 1095, 1096, 1110, 1111, 1112, 1113, 1122, 1126, 1127, 1128, 1129, 1143,
    1144, 1145, 1146, 1155, 1159, 1160, 1161, 1162, 1176, 1177, 1178, 1179, 1188, 1193, 1194,
    1195, 1210, 1211, 1212, 1221, 1227, 1228, 1244, 1245, 1254, 1261, 1278, 1287, 1320, 1353,
    1386, 1419, 1452, 1485, 1518, 1551, 1584, 1617, 1650, 1683, 1716, 1749, 1782, 1815, 1848,
    1881, 1914, 1947, 1980, 2013, 2046]

set_option maxRecDepth 20000 in
/-- Every sum of two A020330 terms of `BS` is a pair sum in `PS`. -/
private theorem close_pair : ∀ a ∈ BS, ∀ b ∈ BS, a + b ∈ PS := by decide

set_option maxRecDepth 20000 in
/-- No pair sum has its complement to 1772 among the pair sums. -/
private theorem no_pair : ∀ s ∈ PS, (1772 : ℕ) - s ∉ PS := by decide

/-- The A020330 terms at most 1772 are exactly the members of `BS`. -/
private theorem mem_BS {a : ℕ} (h : OMA.S_oeis_a343268.IsBinSquare a) (hb : a ≤ 1772) : a ∈ BS := by
  obtain ⟨k, m, hk, hlo, hhi, heq⟩ := h
  rw [heq]
  have hb' : m * (2 ^ k + 1) ≤ 1772 := by omega
  have hk11 : k ≤ 11 := by
    by_contra hc
    have hp : (2048 : ℕ) ≤ 2 ^ (k - 1) := by
      have h2 : 2 ^ 11 = (2048 : ℕ) := by norm_num
      rw [← h2]
      exact pow_le_pow_right' (by norm_num : (1 : ℕ) ≤ 2) (by omega : 11 ≤ k - 1)
    nlinarith [hlo, hp, hb']
  interval_cases k
  · have hm : m ≤ 1 := by omega
    interval_cases m
    all_goals decide
  · have hm : m ≤ 3 := by omega
    interval_cases m
    all_goals decide
  · have hm : m ≤ 7 := by omega
    interval_cases m
    all_goals decide
  · have hm : m ≤ 15 := by omega
    interval_cases m
    all_goals decide
  · have hm : m ≤ 31 := by omega
    interval_cases m
    all_goals decide
  · norm_num at hlo hhi hb'
    omega
  · norm_num at hlo hhi hb'
    omega
  · norm_num at hlo hhi hb'
    omega
  · norm_num at hlo hhi hb'
    omega
  · norm_num at hlo hhi hb'
    omega
  · norm_num at hlo hhi hb'
    omega

end OMA.A343268

theorem OMA.solution : OMA.R_oeis_a343268_R1.H1 := by
  show ¬ ∃ a b c d : ℕ, OMA.S_oeis_a343268.IsBinSquare a ∧ OMA.S_oeis_a343268.IsBinSquare b
    ∧ OMA.S_oeis_a343268.IsBinSquare c ∧ OMA.S_oeis_a343268.IsBinSquare d ∧ a + b + c + d = 1772
  rintro ⟨a, b, c, d, ha, hb, hc, hd, hsum⟩
  have ha' : a ≤ 1772 := by omega
  have hb' : b ≤ 1772 := by omega
  have hc' : c ≤ 1772 := by omega
  have hd' : d ≤ 1772 := by omega
  have h1 : a ∈ OMA.A343268.BS := OMA.A343268.mem_BS ha ha'
  have h2 : b ∈ OMA.A343268.BS := OMA.A343268.mem_BS hb hb'
  have h3 : c ∈ OMA.A343268.BS := OMA.A343268.mem_BS hc hc'
  have h4 : d ∈ OMA.A343268.BS := OMA.A343268.mem_BS hd hd'
  have hab : a + b ∈ OMA.A343268.PS := OMA.A343268.close_pair a h1 b h2
  have hcd : c + d ∈ OMA.A343268.PS := OMA.A343268.close_pair c h3 d h4
  have hcomp : (1772 : ℕ) - (a + b) = c + d := by omega
  rw [← hcomp] at hcd
  exact OMA.A343268.no_pair (a + b) hab hcd
