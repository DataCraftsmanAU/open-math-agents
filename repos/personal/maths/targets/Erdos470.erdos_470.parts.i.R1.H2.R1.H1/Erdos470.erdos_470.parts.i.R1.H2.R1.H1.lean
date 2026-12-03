import OMAReductions.R_Erdos470_erdos_470_parts_i_R1_H2_R1
import Mathlib

/-!
# Proof of `Erdos470.erdos_470.parts.i.R1.H2.R1.H1`

The reduction splits the parent prime-pair criterion at `t = 507`, and this leaf is the finite half.
Write `t = 2*k+1` (the hypothesis `Odd t` hands that decomposition over) and `s = 2*t^2-1`. Taking
`v = floor(s^2/u)` with `u` not dividing `s^2` settles both inequalities at once, because
`u*v <= s^2 < u*(v+1)` is exactly the pair of bounds the goal asks for. So the search is one line:
for each odd `t` in range, take the largest `u < s` with `s+u` and `s+v` both prime. All 253 cases
succeed, the biggest numeral involved is `s^2` at 39 bits, and each case is then six `decide`s.
Kernel-checked finite verification: 253 case theorems, four segments of at most 64 arms, and a
`by_cases` dispatcher. A single packed certificate was tried first and the kernel refused it for
deep recursion, 253 big-integer divisions deep.
-/

namespace Erdos470PartsI

/-- The leaf property, indexed by `k` where the reduction's `t` is `2*k+1`. -/
def P (k : ℕ) : Prop :=
  ∃ u v : ℕ, 0 < u ∧ u < v ∧ (2*(2*k+1)^2-1 + u).Prime ∧ (2*(2*k+1)^2-1 + v).Prime
    ∧ u * v < (2*(2*k+1)^2-1)^2 ∧ (2*(2*k+1)^2-1)^2 < u * (v + 1)

theorem c1 : P 1 := ⟨14, 20, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c2 : P 2 := ⟨40, 60, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c3 : P 3 := ⟨94, 100, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c4 : P 4 := ⟨152, 170, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c5 : P 5 := ⟨216, 268, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c6 : P 6 := ⟨282, 402, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c7 : P 7 := ⟨360, 560, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c8 : P 8 := ⟨540, 616, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c9 : P 9 := ⟨712, 730, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c10 : P 10 := ⟨866, 896, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c11 : P 11 := ⟨1042, 1072, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c12 : P 12 := ⟨1198, 1302, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c13 : P 13 := ⟨1404, 1512, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c14 : P 14 := ⟨1506, 1876, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c15 : P 15 := ⟨1912, 1930, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c16 : P 16 := ⟨2112, 2244, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c17 : P 17 := ⟨2428, 2470, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c18 : P 18 := ⟨2734, 2740, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c19 : P 19 := ⟨3032, 3050, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c20 : P 20 := ⟨3246, 3480, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c21 : P 21 := ⟨3612, 3784, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c22 : P 22 := ⟨3914, 4188, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c23 : P 23 := ⟨4414, 4420, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c24 : P 24 := ⟨4456, 5172, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c25 : P 25 := ⟨4898, 5522, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c26 : P 26 := ⟨5502, 5734, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c27 : P 27 := ⟨5938, 6162, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c28 : P 28 := ⟨6482, 6512, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c29 : P 29 := ⟨6952, 6970, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c30 : P 30 := ⟨7426, 7456, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c31 : P 31 := ⟨7922, 7952, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c32 : P 32 := ⟨8154, 8754, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c33 : P 33 := ⟨8944, 9010, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c34 : P 34 := ⟨9318, 9728, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c35 : P 35 := ⟨10066, 10096, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c36 : P 36 := ⟨10570, 10744, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c37 : P 37 := ⟨11204, 11294, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c38 : P 38 := ⟨11830, 11884, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c39 : P 39 := ⟨12472, 12490, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c40 : P 40 := ⟨12878, 13368, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c41 : P 41 := ⟨13750, 13804, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c42 : P 42 := ⟨14368, 14530, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c43 : P 43 := ⟨15104, 15170, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c44 : P 44 := ⟨15802, 15880, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c45 : P 45 := ⟨16522, 16600, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c46 : P 46 := ⟨17240, 17354, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c47 : P 47 := ⟨17850, 18250, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c48 : P 48 := ⟨18802, 18832, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c49 : P 49 := ⟨19562, 19640, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c50 : P 50 := ⟨20362, 20440, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c51 : P 51 := ⟨21190, 21244, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c52 : P 52 := ⟨21968, 22130, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c53 : P 53 := ⟨22870, 22924, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c54 : P 54 := ⟨23740, 23782, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c55 : P 55 := ⟨24560, 24722, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c56 : P 56 := ⟨25414, 25660, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c57 : P 57 := ⟨26410, 26488, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c58 : P 58 := ⟨27344, 27410, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c59 : P 59 := ⟨28276, 28366, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c60 : P 60 := ⟨29230, 29332, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c61 : P 61 := ⟨30170, 30344, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c62 : P 62 := ⟨30958, 31542, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c63 : P 63 := ⟨32194, 32320, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c64 : P 64 := ⟨33272, 33290, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c65 : P 65 := ⟨34276, 34366, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c66 : P 66 := ⟨35290, 35464, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c67 : P 67 := ⟨36440, 36458, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c68 : P 68 := ⟨37260, 37816, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c69 : P 69 := ⟨38572, 38710, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c70 : P 70 := ⟨39662, 39860, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c71 : P 71 := ⟨40852, 40942, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c72 : P 72 := ⟨42010, 42088, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c73 : P 73 := ⟨43052, 43382, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c74 : P 74 := ⟨44392, 44410, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c75 : P 75 := ⟨45550, 45652, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c76 : P 76 := ⟨46712, 46922, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c77 : P 77 := ⟨48010, 48088, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c78 : P 78 := ⟨49264, 49330, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c79 : P 79 := ⟨50396, 50726, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c80 : P 80 := ⟨51736, 51946, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c81 : P 81 := ⟨53080, 53194, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c82 : P 82 := ⟨53972, 54930, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c83 : P 83 := ⟨55732, 55822, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c84 : P 84 := ⟨57082, 57160, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c85 : P 85 := ⟨58400, 58562, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c86 : P 86 := ⟨59800, 59914, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c87 : P 87 := ⟨61150, 61348, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c88 : P 88 := ⟨62642, 62672, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c89 : P 89 := ⟨64030, 64132, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c90 : P 90 := ⟨65452, 65590, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c91 : P 91 := ⟨66854, 67100, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c92 : P 92 := ⟨68260, 68638, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c93 : P 93 := ⟨69802, 70072, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c94 : P 94 := ⟨71426, 71456, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c95 : P 95 := ⟨72862, 73060, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c96 : P 96 := ⟨74494, 74500, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c97 : P 97 := ⟨75860, 76238, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c98 : P 98 := ⟨77470, 77764, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c99 : P 99 := ⟨79030, 79372, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c100 : P 100 := ⟨80762, 80840, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c101 : P 101 := ⟨82414, 82420, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c102 : P 102 := ⟨83824, 84274, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c103 : P 103 := ⟨85574, 85820, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c104 : P 104 := ⟨87166, 87556, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c105 : P 105 := ⟨88996, 89086, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c106 : P 106 := ⟨90662, 90812, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c107 : P 107 := ⟨92380, 92518, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c108 : P 108 := ⟨94114, 94240, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c109 : P 109 := ⟨95852, 95990, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c110 : P 110 := ⟨97630, 97732, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c111 : P 111 := ⟨99442, 99472, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c112 : P 112 := ⟨101108, 101390, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c113 : P 113 := ⟨102994, 103120, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c114 : P 114 := ⟨104806, 104956, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c115 : P 115 := ⟨106640, 106802, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c116 : P 116 := ⟨108424, 108730, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c117 : P 117 := ⟨110440, 110458, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c118 : P 118 := ⟨112274, 112400, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c119 : P 119 := ⟨114202, 114280, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c120 : P 120 := ⟨116026, 116296, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c121 : P 121 := ⟨117830, 118364, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c122 : P 122 := ⟨119950, 120148, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c123 : P 123 := ⟨121894, 122140, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c124 : P 124 := ⟨123710, 124292, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c125 : P 125 := ⟨125902, 126100, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c126 : P 126 := ⟨128002, 128032, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c127 : P 127 := ⟨129968, 130130, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c128 : P 128 := ⟨132070, 132124, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c129 : P 129 := ⟨133642, 134682, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c130 : P 130 := ⟨136142, 136340, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c131 : P 131 := ⟨138244, 138430, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c132 : P 132 := ⟨140434, 140464, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c133 : P 133 := ⟨142430, 142724, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c134 : P 134 := ⟨144520, 144922, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c135 : P 135 := ⟨146332, 147432, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c136 : P 136 := ⟨148934, 149180, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c137 : P 137 := ⟨151234, 151264, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c138 : P 138 := ⟨153352, 153562, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c139 : P 139 := ⟨155492, 155870, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c140 : P 140 := ⟨157882, 157960, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c141 : P 141 := ⟨160114, 160240, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c142 : P 142 := ⟨162398, 162500, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c143 : P 143 := ⟨164584, 164890, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c144 : P 144 := ⟨166990, 167092, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c145 : P 145 := ⟨169322, 169400, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c146 : P 146 := ⟨171610, 171784, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c147 : P 147 := ⟨173938, 174160, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c148 : P 148 := ⟨176414, 176420, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c149 : P 149 := ⟨178792, 178810, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c150 : P 150 := ⟨180946, 181456, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c151 : P 151 := ⟨183590, 183644, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c152 : P 152 := ⟨186010, 186088, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c153 : P 153 := ⟨188392, 188602, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c154 : P 154 := ⟨190892, 191030, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c155 : P 155 := ⟨193336, 193546, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c156 : P 156 := ⟨195742, 196132, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c157 : P 157 := ⟨198284, 198614, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c158 : P 158 := ⟨200794, 201160, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c159 : P 159 := ⟨203386, 203656, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c160 : P 160 := ⟨206042, 206120, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c161 : P 161 := ⟨208654, 208660, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c162 : P 162 := ⟨211210, 211288, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c163 : P 163 := ⟨213854, 213860, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c164 : P 164 := ⟨216256, 216706, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c165 : P 165 := ⟨219082, 219160, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c166 : P 166 := ⟨221642, 221912, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c167 : P 167 := ⟨224344, 224554, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c168 : P 168 := ⟨226422, 227854, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c169 : P 169 := ⟨229682, 230000, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c170 : P 170 := ⟨232516, 232606, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c171 : P 171 := ⟨235282, 235312, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c172 : P 172 := ⟨238040, 238058, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c173 : P 173 := ⟨240754, 240880, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c174 : P 174 := ⟨243412, 243790, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c175 : P 175 := ⟨246320, 246482, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c176 : P 176 := ⟨249184, 249250, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c177 : P 177 := ⟨251998, 252100, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c178 : P 178 := ⟨254684, 255110, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c179 : P 179 := ⟨257620, 257902, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c180 : P 180 := ⟨260560, 260722, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c181 : P 181 := ⟨263204, 263870, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c182 : P 182 := ⟨266284, 266614, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c183 : P 183 := ⟨269332, 269422, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c184 : P 184 := ⟨272192, 272450, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c185 : P 185 := ⟨275002, 275560, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c186 : P 186 := ⟨278074, 278440, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c187 : P 187 := ⟨281228, 281270, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c188 : P 188 := ⟨284092, 284422, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c189 : P 189 := ⟨287212, 287350, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c190 : P 190 := ⟨290156, 290486, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c191 : P 191 := ⟨293290, 293464, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c192 : P 192 := ⟨296428, 296470, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c193 : P 193 := ⟨299462, 299612, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c194 : P 194 := ⟨302380, 302902, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c195 : P 195 := ⟨305722, 305800, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c196 : P 196 := ⟨308834, 308960, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c197 : P 197 := ⟨311998, 312100, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c198 : P 198 := ⟨315064, 315370, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c199 : P 199 := ⟨318272, 318530, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c200 : P 200 := ⟨321586, 321616, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c201 : P 201 := ⟨324742, 324892, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c202 : P 202 := ⟨328028, 328070, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c203 : P 203 := ⟨331234, 331360, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c204 : P 204 := ⟨334516, 334606, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c205 : P 205 := ⟨337700, 337982, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c206 : P 206 := ⟨341122, 341152, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c207 : P 207 := ⟨344440, 344458, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c208 : P 208 := ⟨347732, 347822, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c209 : P 209 := ⟨351082, 351160, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c210 : P 210 := ⟨354160, 354802, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c211 : P 211 := ⟨357794, 357920, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c212 : P 212 := ⟨361210, 361288, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c213 : P 213 := ⟨364612, 364702, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c214 : P 214 := ⟨367970, 368192, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c215 : P 215 := ⟨370632, 372412, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c216 : P 216 := ⟨374770, 375184, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c217 : P 217 := ⟨378380, 378518, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c218 : P 218 := ⟨381874, 382000, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c219 : P 219 := ⟨385426, 385456, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c220 : P 220 := ⟨388856, 389066, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c221 : P 221 := ⟨392362, 392632, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c222 : P 222 := ⟨395920, 396178, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c223 : P 223 := ⟨399344, 399890, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c224 : P 224 := ⟨403090, 403312, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c225 : P 225 := ⟨406510, 407092, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c226 : P 226 := ⟨410342, 410492, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c227 : P 227 := ⟨413938, 414160, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c228 : P 228 := ⟨417622, 417772, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c229 : P 229 := ⟨421226, 421496, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c230 : P 230 := ⟨425002, 425080, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c231 : P 231 := ⟨428632, 428842, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c232 : P 232 := ⟨432368, 432530, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c233 : P 233 := ⟨436060, 436294, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c234 : P 234 := ⟨439900, 439942, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c235 : P 235 := ⟨443642, 443720, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c236 : P 236 := ⟨447322, 447592, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c237 : P 237 := ⟨451108, 451390, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c238 : P 238 := ⟨454994, 455120, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c239 : P 239 := ⟨458872, 458890, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c240 : P 240 := ⟨462586, 462856, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c241 : P 241 := ⟨466574, 466580, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c242 : P 242 := ⟨470338, 470560, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c243 : P 243 := ⟨474244, 474430, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c244 : P 244 := ⟨478136, 478346, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c245 : P 245 := ⟨481600, 482722, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c246 : P 246 := ⟨486064, 486130, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c247 : P 247 := ⟨489998, 490100, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c248 : P 248 := ⟨493990, 494044, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c249 : P 249 := ⟨497746, 498256, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c250 : P 250 := ⟨501770, 502232, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c251 : P 251 := ⟨505810, 506224, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c252 : P 252 := ⟨510010, 510088, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩
theorem c253 : P 253 := ⟨513084, 515112, by decide, by decide, by decide +kernel, by decide +kernel, by decide, by decide⟩

theorem seg1 : ∀ k, 1 ≤ k → k ≤ 64 → P k := by
  intro k lo hi
  interval_cases k
  · exact c1
  · exact c2
  · exact c3
  · exact c4
  · exact c5
  · exact c6
  · exact c7
  · exact c8
  · exact c9
  · exact c10
  · exact c11
  · exact c12
  · exact c13
  · exact c14
  · exact c15
  · exact c16
  · exact c17
  · exact c18
  · exact c19
  · exact c20
  · exact c21
  · exact c22
  · exact c23
  · exact c24
  · exact c25
  · exact c26
  · exact c27
  · exact c28
  · exact c29
  · exact c30
  · exact c31
  · exact c32
  · exact c33
  · exact c34
  · exact c35
  · exact c36
  · exact c37
  · exact c38
  · exact c39
  · exact c40
  · exact c41
  · exact c42
  · exact c43
  · exact c44
  · exact c45
  · exact c46
  · exact c47
  · exact c48
  · exact c49
  · exact c50
  · exact c51
  · exact c52
  · exact c53
  · exact c54
  · exact c55
  · exact c56
  · exact c57
  · exact c58
  · exact c59
  · exact c60
  · exact c61
  · exact c62
  · exact c63
  · exact c64

theorem seg2 : ∀ k, 65 ≤ k → k ≤ 128 → P k := by
  intro k lo hi
  interval_cases k
  · exact c65
  · exact c66
  · exact c67
  · exact c68
  · exact c69
  · exact c70
  · exact c71
  · exact c72
  · exact c73
  · exact c74
  · exact c75
  · exact c76
  · exact c77
  · exact c78
  · exact c79
  · exact c80
  · exact c81
  · exact c82
  · exact c83
  · exact c84
  · exact c85
  · exact c86
  · exact c87
  · exact c88
  · exact c89
  · exact c90
  · exact c91
  · exact c92
  · exact c93
  · exact c94
  · exact c95
  · exact c96
  · exact c97
  · exact c98
  · exact c99
  · exact c100
  · exact c101
  · exact c102
  · exact c103
  · exact c104
  · exact c105
  · exact c106
  · exact c107
  · exact c108
  · exact c109
  · exact c110
  · exact c111
  · exact c112
  · exact c113
  · exact c114
  · exact c115
  · exact c116
  · exact c117
  · exact c118
  · exact c119
  · exact c120
  · exact c121
  · exact c122
  · exact c123
  · exact c124
  · exact c125
  · exact c126
  · exact c127
  · exact c128

theorem seg3 : ∀ k, 129 ≤ k → k ≤ 192 → P k := by
  intro k lo hi
  interval_cases k
  · exact c129
  · exact c130
  · exact c131
  · exact c132
  · exact c133
  · exact c134
  · exact c135
  · exact c136
  · exact c137
  · exact c138
  · exact c139
  · exact c140
  · exact c141
  · exact c142
  · exact c143
  · exact c144
  · exact c145
  · exact c146
  · exact c147
  · exact c148
  · exact c149
  · exact c150
  · exact c151
  · exact c152
  · exact c153
  · exact c154
  · exact c155
  · exact c156
  · exact c157
  · exact c158
  · exact c159
  · exact c160
  · exact c161
  · exact c162
  · exact c163
  · exact c164
  · exact c165
  · exact c166
  · exact c167
  · exact c168
  · exact c169
  · exact c170
  · exact c171
  · exact c172
  · exact c173
  · exact c174
  · exact c175
  · exact c176
  · exact c177
  · exact c178
  · exact c179
  · exact c180
  · exact c181
  · exact c182
  · exact c183
  · exact c184
  · exact c185
  · exact c186
  · exact c187
  · exact c188
  · exact c189
  · exact c190
  · exact c191
  · exact c192

theorem seg4 : ∀ k, 193 ≤ k → k ≤ 253 → P k := by
  intro k lo hi
  interval_cases k
  · exact c193
  · exact c194
  · exact c195
  · exact c196
  · exact c197
  · exact c198
  · exact c199
  · exact c200
  · exact c201
  · exact c202
  · exact c203
  · exact c204
  · exact c205
  · exact c206
  · exact c207
  · exact c208
  · exact c209
  · exact c210
  · exact c211
  · exact c212
  · exact c213
  · exact c214
  · exact c215
  · exact c216
  · exact c217
  · exact c218
  · exact c219
  · exact c220
  · exact c221
  · exact c222
  · exact c223
  · exact c224
  · exact c225
  · exact c226
  · exact c227
  · exact c228
  · exact c229
  · exact c230
  · exact c231
  · exact c232
  · exact c233
  · exact c234
  · exact c235
  · exact c236
  · exact c237
  · exact c238
  · exact c239
  · exact c240
  · exact c241
  · exact c242
  · exact c243
  · exact c244
  · exact c245
  · exact c246
  · exact c247
  · exact c248
  · exact c249
  · exact c250
  · exact c251
  · exact c252
  · exact c253

theorem leaf : ∀ k, 1 ≤ k → k ≤ 253 → P k := by
  intro k lo hi
  by_cases h1 : k ≤ 64
  · exact seg1 k lo h1
  · by_cases h2 : k ≤ 128
    · exact seg2 k (by omega) (by omega)
    · by_cases h3 : k ≤ 192
      · exact seg3 k (by omega) (by omega)
      · exact seg4 k (by omega) (by omega)

end Erdos470PartsI

theorem OMA.solution : OMA.R_Erdos470_erdos_470_parts_i_R1_H2_R1.H1 := by
  intro t ht1 hodd htle
  obtain ⟨k, rfl⟩ := hodd
  exact Erdos470PartsI.leaf k (by omega) (by omega)
