import OMAReductions.R_OeisA230507_conjecture_1_R1_H2_R1

/-!
# Step OeisA230507.conjecture_1.R1.H2.R1.H1: a(n) > 0 for 201 <= n <= 1200

`a n` counts the triples `x <= y <= z` with `x + y + z = n` such that `2m + 1` and `2m^3 + 1` are both prime for
every `m` in the triple. Every case carries an explicit triple, and the shape is the one merged in the sibling
step `OeisA230507.conjecture_1.R1.H1`: two `Finset.sum_pos'` steps put the triple inside the two summation
ranges. The whole window needs only 76 primality facts, so each is proved once as its own lemma, the largest
being `2 * 1196 ^ 3 + 1 = 3421555073` by trial division, and an arm of the sweep only has to cite them.

The core (`n > 1200`) is the open conjecture and stays on the board.
-/

namespace C19A230507
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P1 : (2 * 1 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q1 : (2 * 1 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P2 : (2 * 2 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q2 : (2 * 2 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P5 : (2 * 5 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q5 : (2 * 5 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P6 : (2 * 6 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q6 : (2 * 6 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P9 : (2 * 9 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q9 : (2 * 9 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P11 : (2 * 11 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q11 : (2 * 11 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P20 : (2 * 20 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q20 : (2 * 20 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P21 : (2 * 21 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q21 : (2 * 21 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P26 : (2 * 26 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q26 : (2 * 26 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P29 : (2 * 29 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q29 : (2 * 29 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P30 : (2 * 30 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q30 : (2 * 30 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P35 : (2 * 35 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q35 : (2 * 35 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P44 : (2 * 44 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q44 : (2 * 44 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P86 : (2 * 86 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q86 : (2 * 86 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P95 : (2 * 95 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q95 : (2 * 95 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P96 : (2 * 96 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q96 : (2 * 96 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P99 : (2 * 99 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q99 : (2 * 99 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P111 : (2 * 111 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q111 : (2 * 111 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P120 : (2 * 120 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q120 : (2 * 120 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P134 : (2 * 134 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q134 : (2 * 134 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P140 : (2 * 140 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q140 : (2 * 140 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P165 : (2 * 165 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q165 : (2 * 165 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P186 : (2 * 186 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q186 : (2 * 186 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P191 : (2 * 191 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q191 : (2 * 191 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P204 : (2 * 204 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q204 : (2 * 204 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P221 : (2 * 221 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q221 : (2 * 221 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P231 : (2 * 231 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q231 : (2 * 231 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P249 : (2 * 249 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q249 : (2 * 249 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P260 : (2 * 260 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q260 : (2 * 260 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P299 : (2 * 299 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q299 : (2 * 299 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P321 : (2 * 321 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q321 : (2 * 321 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P330 : (2 * 330 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q330 : (2 * 330 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P354 : (2 * 354 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q354 : (2 * 354 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P375 : (2 * 375 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q375 : (2 * 375 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P380 : (2 * 380 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q380 : (2 * 380 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P384 : (2 * 384 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q384 : (2 * 384 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P386 : (2 * 386 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q386 : (2 * 386 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P431 : (2 * 431 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q431 : (2 * 431 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P440 : (2 * 440 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q440 : (2 * 440 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P455 : (2 * 455 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q455 : (2 * 455 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P485 : (2 * 485 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q485 : (2 * 485 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P491 : (2 * 491 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q491 : (2 * 491 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P506 : (2 * 506 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q506 : (2 * 506 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P515 : (2 * 515 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q515 : (2 * 515 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P545 : (2 * 545 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q545 : (2 * 545 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P551 : (2 * 551 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q551 : (2 * 551 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P554 : (2 * 554 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q554 : (2 * 554 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P596 : (2 * 596 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q596 : (2 * 596 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P600 : (2 * 600 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q600 : (2 * 600 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P629 : (2 * 629 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q629 : (2 * 629 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P639 : (2 * 639 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q639 : (2 * 639 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P644 : (2 * 644 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q644 : (2 * 644 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P650 : (2 * 650 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q650 : (2 * 650 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P690 : (2 * 690 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q690 : (2 * 690 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P711 : (2 * 711 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q711 : (2 * 711 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P714 : (2 * 714 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q714 : (2 * 714 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P744 : (2 * 744 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q744 : (2 * 744 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P771 : (2 * 771 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q771 : (2 * 771 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P776 : (2 * 776 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q776 : (2 * 776 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P804 : (2 * 804 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q804 : (2 * 804 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P831 : (2 * 831 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q831 : (2 * 831 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P834 : (2 * 834 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q834 : (2 * 834 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P846 : (2 * 846 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q846 : (2 * 846 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P915 : (2 * 915 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q915 : (2 * 915 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P936 : (2 * 936 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q936 : (2 * 936 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P944 : (2 * 944 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q944 : (2 * 944 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P956 : (2 * 956 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q956 : (2 * 956 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P974 : (2 * 974 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q974 : (2 * 974 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P1019 : (2 * 1019 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q1019 : (2 * 1019 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P1049 : (2 * 1049 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q1049 : (2 * 1049 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P1064 : (2 * 1064 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q1064 : (2 * 1064 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P1065 : (2 * 1065 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q1065 : (2 * 1065 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P1080 : (2 * 1080 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q1080 : (2 * 1080 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P1121 : (2 * 1121 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q1121 : (2 * 1121 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P1134 : (2 * 1134 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q1134 : (2 * 1134 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem P1196 : (2 * 1196 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem Q1196 : (2 * 1196 ^ 3 + 1).Prime := by norm_num
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in

theorem key (n x y z : ℕ) (h1 : 1 ≤ x) (hxy : x ≤ y) (hyz : y ≤ z) (hsum : x + y + z = n)
    (px : (2 * x + 1).Prime) (px3 : (2 * x ^ 3 + 1).Prime)
    (py : (2 * y + 1).Prime) (py3 : (2 * y ^ 3 + 1).Prime)
    (pz : (2 * z + 1).Prime) (pz3 : (2 * z ^ 3 + 1).Prime) : 0 < OeisA230507.a n := by
  have hz : z = n - x - y := by omega
  have h3x : x * 3 ≤ n := by omega
  have h2y : y * 2 ≤ n - x := by omega
  have hxm : x ∈ Finset.Icc 1 (n / 3) :=
    Finset.mem_Icc.mpr ⟨h1, Nat.le_div_iff_mul_le (by norm_num : 0 < 3) |>.mpr h3x⟩
  have hym : y ∈ Finset.Icc x ((n - x) / 2) :=
    Finset.mem_Icc.mpr ⟨hxy, Nat.le_div_iff_mul_le (by norm_num : 0 < 2) |>.mpr h2y⟩
  unfold OeisA230507.a
  refine Finset.sum_pos' (fun _ _ => Nat.zero_le _) ⟨x, hxm, ?_⟩
  refine Finset.sum_pos' (fun _ _ => Nat.zero_le _) ⟨y, hym, ?_⟩
  dsimp only
  have hall : (2 * x + 1).Prime ∧ (2 * x ^ 3 + 1).Prime ∧ (2 * y + 1).Prime ∧
      (2 * y ^ 3 + 1).Prime ∧ (2 * (n - x - y) + 1).Prime ∧ (2 * (n - x - y) ^ 3 + 1).Prime :=
    ⟨px, px3, py, py3, by rwa [← hz], by rwa [← hz]⟩
  rw [if_pos hall]
  norm_num

end C19A230507
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem OMA.solution : OMA.R_OeisA230507_conjecture_1_R1_H2_R1.H1 := by
  intro n h0 hN
  interval_cases n
  · exact C19A230507.key 201 1 9 191 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P191 C19A230507.Q191
  · exact C19A230507.key 202 2 9 191 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P9 C19A230507.Q9 C19A230507.P191 C19A230507.Q191
  · exact C19A230507.key 203 1 11 191 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P191 C19A230507.Q191
  · exact C19A230507.key 204 2 11 191 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P11 C19A230507.Q11 C19A230507.P191 C19A230507.Q191
  · exact C19A230507.key 205 5 9 191 (by decide) (by decide) (by decide) (by decide) C19A230507.P5 C19A230507.Q5 C19A230507.P9 C19A230507.Q9 C19A230507.P191 C19A230507.Q191
  · exact C19A230507.key 206 1 1 204 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P204 C19A230507.Q204
  · exact C19A230507.key 207 1 2 204 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P204 C19A230507.Q204
  · exact C19A230507.key 208 1 21 186 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P186 C19A230507.Q186
  · exact C19A230507.key 209 2 21 186 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P21 C19A230507.Q21 C19A230507.P186 C19A230507.Q186
  · exact C19A230507.key 210 1 5 204 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P204 C19A230507.Q204
  · exact C19A230507.key 211 1 6 204 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P204 C19A230507.Q204
  · exact C19A230507.key 212 1 20 191 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P191 C19A230507.Q191
  · exact C19A230507.key 213 1 21 191 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P191 C19A230507.Q191
  · exact C19A230507.key 214 1 9 204 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P204 C19A230507.Q204
  · exact C19A230507.key 215 2 9 204 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P9 C19A230507.Q9 C19A230507.P204 C19A230507.Q204
  · exact C19A230507.key 216 1 11 204 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P204 C19A230507.Q204
  · exact C19A230507.key 217 1 30 186 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P30 C19A230507.Q30 C19A230507.P186 C19A230507.Q186
  · exact C19A230507.key 218 1 26 191 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P26 C19A230507.Q26 C19A230507.P191 C19A230507.Q191
  · exact C19A230507.key 219 2 26 191 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P26 C19A230507.Q26 C19A230507.P191 C19A230507.Q191
  · exact C19A230507.key 220 1 99 120 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P99 C19A230507.Q99 C19A230507.P120 C19A230507.Q120
  · exact C19A230507.key 221 1 29 191 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P29 C19A230507.Q29 C19A230507.P191 C19A230507.Q191
  · exact C19A230507.key 222 1 30 191 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P30 C19A230507.Q30 C19A230507.P191 C19A230507.Q191
  · exact C19A230507.key 223 1 1 221 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P221 C19A230507.Q221
  · exact C19A230507.key 224 1 2 221 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P221 C19A230507.Q221
  · exact C19A230507.key 225 1 20 204 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P204 C19A230507.Q204
  · exact C19A230507.key 226 1 21 204 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P204 C19A230507.Q204
  · exact C19A230507.key 227 1 5 221 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P221 C19A230507.Q221
  · exact C19A230507.key 228 1 6 221 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P221 C19A230507.Q221
  · exact C19A230507.key 229 2 6 221 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P6 C19A230507.Q6 C19A230507.P221 C19A230507.Q221
  · exact C19A230507.key 230 1 95 134 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P95 C19A230507.Q95 C19A230507.P134 C19A230507.Q134
  · exact C19A230507.key 231 1 9 221 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P221 C19A230507.Q221
  · exact C19A230507.key 232 1 111 120 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P111 C19A230507.Q111 C19A230507.P120 C19A230507.Q120
  · exact C19A230507.key 233 1 1 231 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P231 C19A230507.Q231
  · exact C19A230507.key 234 1 2 231 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P231 C19A230507.Q231
  · exact C19A230507.key 235 1 30 204 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P30 C19A230507.Q30 C19A230507.P204 C19A230507.Q204
  · exact C19A230507.key 236 1 44 191 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P44 C19A230507.Q44 C19A230507.P191 C19A230507.Q191
  · exact C19A230507.key 237 1 5 231 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P231 C19A230507.Q231
  · exact C19A230507.key 238 1 6 231 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P231 C19A230507.Q231
  · exact C19A230507.key 239 2 6 231 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P6 C19A230507.Q6 C19A230507.P231 C19A230507.Q231
  · exact C19A230507.key 240 1 35 204 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P35 C19A230507.Q35 C19A230507.P204 C19A230507.Q204
  · exact C19A230507.key 241 1 9 231 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P231 C19A230507.Q231
  · exact C19A230507.key 242 1 20 221 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P221 C19A230507.Q221
  · exact C19A230507.key 243 1 11 231 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P231 C19A230507.Q231
  · exact C19A230507.key 244 2 11 231 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P11 C19A230507.Q11 C19A230507.P231 C19A230507.Q231
  · exact C19A230507.key 245 5 9 231 (by decide) (by decide) (by decide) (by decide) C19A230507.P5 C19A230507.Q5 C19A230507.P9 C19A230507.Q9 C19A230507.P231 C19A230507.Q231
  · exact C19A230507.key 246 1 111 134 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P111 C19A230507.Q111 C19A230507.P134 C19A230507.Q134
  · exact C19A230507.key 247 2 111 134 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P111 C19A230507.Q111 C19A230507.P134 C19A230507.Q134
  · exact C19A230507.key 248 1 26 221 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P26 C19A230507.Q26 C19A230507.P221 C19A230507.Q221
  · exact C19A230507.key 249 1 44 204 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P44 C19A230507.Q44 C19A230507.P204 C19A230507.Q204
  · exact C19A230507.key 250 2 44 204 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P44 C19A230507.Q44 C19A230507.P204 C19A230507.Q204
  · exact C19A230507.key 251 1 1 249 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P249 C19A230507.Q249
  · exact C19A230507.key 252 1 2 249 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P249 C19A230507.Q249
  · exact C19A230507.key 253 1 21 231 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P231 C19A230507.Q231
  · exact C19A230507.key 254 2 21 231 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P21 C19A230507.Q21 C19A230507.P231 C19A230507.Q231
  · exact C19A230507.key 255 1 5 249 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P249 C19A230507.Q249
  · exact C19A230507.key 256 1 6 249 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P249 C19A230507.Q249
  · exact C19A230507.key 257 1 35 221 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P35 C19A230507.Q35 C19A230507.P221 C19A230507.Q221
  · exact C19A230507.key 258 1 26 231 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P26 C19A230507.Q26 C19A230507.P231 C19A230507.Q231
  · exact C19A230507.key 259 1 9 249 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P249 C19A230507.Q249
  · exact C19A230507.key 260 2 9 249 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P9 C19A230507.Q9 C19A230507.P249 C19A230507.Q249
  · exact C19A230507.key 261 1 11 249 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P249 C19A230507.Q249
  · exact C19A230507.key 262 1 1 260 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P260 C19A230507.Q260
  · exact C19A230507.key 263 1 2 260 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P260 C19A230507.Q260
  · exact C19A230507.key 264 2 2 260 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P2 C19A230507.Q2 C19A230507.P260 C19A230507.Q260
  · exact C19A230507.key 265 1 99 165 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P99 C19A230507.Q99 C19A230507.P165 C19A230507.Q165
  · exact C19A230507.key 266 1 5 260 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P260 C19A230507.Q260
  · exact C19A230507.key 267 1 6 260 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P260 C19A230507.Q260
  · exact C19A230507.key 268 2 6 260 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P6 C19A230507.Q6 C19A230507.P260 C19A230507.Q260
  · exact C19A230507.key 269 1 134 134 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P134 C19A230507.Q134 C19A230507.P134 C19A230507.Q134
  · exact C19A230507.key 270 1 9 260 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P260 C19A230507.Q260
  · exact C19A230507.key 271 1 21 249 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P249 C19A230507.Q249
  · exact C19A230507.key 272 1 11 260 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P260 C19A230507.Q260
  · exact C19A230507.key 273 1 86 186 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P86 C19A230507.Q86 C19A230507.P186 C19A230507.Q186
  · exact C19A230507.key 274 2 86 186 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P86 C19A230507.Q86 C19A230507.P186 C19A230507.Q186
  · exact C19A230507.key 275 1 134 140 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P134 C19A230507.Q134 C19A230507.P140 C19A230507.Q140
  · exact C19A230507.key 276 1 26 249 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P26 C19A230507.Q26 C19A230507.P249 C19A230507.Q249
  · exact C19A230507.key 277 1 111 165 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P111 C19A230507.Q111 C19A230507.P165 C19A230507.Q165
  · exact C19A230507.key 278 1 86 191 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P86 C19A230507.Q86 C19A230507.P191 C19A230507.Q191
  · exact C19A230507.key 279 1 29 249 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P29 C19A230507.Q29 C19A230507.P249 C19A230507.Q249
  · exact C19A230507.key 280 1 30 249 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P30 C19A230507.Q30 C19A230507.P249 C19A230507.Q249
  · exact C19A230507.key 281 1 20 260 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P260 C19A230507.Q260
  · exact C19A230507.key 282 1 21 260 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P260 C19A230507.Q260
  · exact C19A230507.key 283 1 96 186 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P96 C19A230507.Q96 C19A230507.P186 C19A230507.Q186
  · exact C19A230507.key 284 2 96 186 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P96 C19A230507.Q96 C19A230507.P186 C19A230507.Q186
  · exact C19A230507.key 285 1 35 249 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P35 C19A230507.Q35 C19A230507.P249 C19A230507.Q249
  · exact C19A230507.key 286 1 99 186 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P99 C19A230507.Q99 C19A230507.P186 C19A230507.Q186
  · exact C19A230507.key 287 1 26 260 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P26 C19A230507.Q26 C19A230507.P260 C19A230507.Q260
  · exact C19A230507.key 288 1 96 191 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P96 C19A230507.Q96 C19A230507.P191 C19A230507.Q191
  · exact C19A230507.key 289 2 96 191 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P96 C19A230507.Q96 C19A230507.P191 C19A230507.Q191
  · exact C19A230507.key 290 1 29 260 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P29 C19A230507.Q29 C19A230507.P260 C19A230507.Q260
  · exact C19A230507.key 291 1 30 260 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P30 C19A230507.Q30 C19A230507.P260 C19A230507.Q260
  · exact C19A230507.key 292 2 30 260 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P30 C19A230507.Q30 C19A230507.P260 C19A230507.Q260
  · exact C19A230507.key 293 6 96 191 (by decide) (by decide) (by decide) (by decide) C19A230507.P6 C19A230507.Q6 C19A230507.P96 C19A230507.Q96 C19A230507.P191 C19A230507.Q191
  · exact C19A230507.key 294 1 44 249 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P44 C19A230507.Q44 C19A230507.P249 C19A230507.Q249
  · exact C19A230507.key 295 2 44 249 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P44 C19A230507.Q44 C19A230507.P249 C19A230507.Q249
  · exact C19A230507.key 296 1 35 260 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P35 C19A230507.Q35 C19A230507.P260 C19A230507.Q260
  · exact C19A230507.key 297 2 35 260 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P35 C19A230507.Q35 C19A230507.P260 C19A230507.Q260
  · exact C19A230507.key 298 1 111 186 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P111 C19A230507.Q111 C19A230507.P186 C19A230507.Q186
  · exact C19A230507.key 299 2 111 186 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P111 C19A230507.Q111 C19A230507.P186 C19A230507.Q186
  · exact C19A230507.key 300 1 95 204 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P95 C19A230507.Q95 C19A230507.P204 C19A230507.Q204
  · exact C19A230507.key 301 1 1 299 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P299 C19A230507.Q299
  · exact C19A230507.key 302 1 2 299 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P299 C19A230507.Q299
  · exact C19A230507.key 303 1 111 191 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P111 C19A230507.Q111 C19A230507.P191 C19A230507.Q191
  · exact C19A230507.key 304 1 99 204 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P99 C19A230507.Q99 C19A230507.P204 C19A230507.Q204
  · exact C19A230507.key 305 1 5 299 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P299 C19A230507.Q299
  · exact C19A230507.key 306 1 6 299 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P299 C19A230507.Q299
  · exact C19A230507.key 307 1 120 186 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P120 C19A230507.Q120 C19A230507.P186 C19A230507.Q186
  · exact C19A230507.key 308 1 86 221 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P86 C19A230507.Q86 C19A230507.P221 C19A230507.Q221
  · exact C19A230507.key 309 1 9 299 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P299 C19A230507.Q299
  · exact C19A230507.key 310 2 9 299 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P9 C19A230507.Q9 C19A230507.P299 C19A230507.Q299
  · exact C19A230507.key 311 1 11 299 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P299 C19A230507.Q299
  · exact C19A230507.key 312 1 120 191 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P120 C19A230507.Q120 C19A230507.P191 C19A230507.Q191
  · exact C19A230507.key 313 2 120 191 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P120 C19A230507.Q120 C19A230507.P191 C19A230507.Q191
  · exact C19A230507.key 314 6 9 299 (by decide) (by decide) (by decide) (by decide) C19A230507.P6 C19A230507.Q6 C19A230507.P9 C19A230507.Q9 C19A230507.P299 C19A230507.Q299
  · exact C19A230507.key 315 5 11 299 (by decide) (by decide) (by decide) (by decide) C19A230507.P5 C19A230507.Q5 C19A230507.P11 C19A230507.Q11 C19A230507.P299 C19A230507.Q299
  · exact C19A230507.key 316 1 111 204 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P111 C19A230507.Q111 C19A230507.P204 C19A230507.Q204
  · exact C19A230507.key 317 1 95 221 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P95 C19A230507.Q95 C19A230507.P221 C19A230507.Q221
  · exact C19A230507.key 318 1 86 231 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P86 C19A230507.Q86 C19A230507.P231 C19A230507.Q231
  · exact C19A230507.key 319 2 86 231 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P86 C19A230507.Q86 C19A230507.P231 C19A230507.Q231
  · exact C19A230507.key 320 1 20 299 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P299 C19A230507.Q299
  · exact C19A230507.key 321 1 21 299 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P299 C19A230507.Q299
  · exact C19A230507.key 322 2 21 299 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P21 C19A230507.Q21 C19A230507.P299 C19A230507.Q299
  · exact C19A230507.key 323 1 1 321 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P321 C19A230507.Q321
  · exact C19A230507.key 324 1 2 321 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P321 C19A230507.Q321
  · exact C19A230507.key 325 1 120 204 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P120 C19A230507.Q120 C19A230507.P204 C19A230507.Q204
  · exact C19A230507.key 326 1 26 299 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P26 C19A230507.Q26 C19A230507.P299 C19A230507.Q299
  · exact C19A230507.key 327 1 5 321 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P321 C19A230507.Q321
  · exact C19A230507.key 328 1 6 321 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P321 C19A230507.Q321
  · exact C19A230507.key 329 1 29 299 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P29 C19A230507.Q29 C19A230507.P299 C19A230507.Q299
  · exact C19A230507.key 330 1 30 299 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P30 C19A230507.Q30 C19A230507.P299 C19A230507.Q299
  · exact C19A230507.key 331 1 9 321 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P321 C19A230507.Q321
  · exact C19A230507.key 332 1 1 330 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P330 C19A230507.Q330
  · exact C19A230507.key 333 1 2 330 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P330 C19A230507.Q330
  · exact C19A230507.key 334 2 2 330 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P2 C19A230507.Q2 C19A230507.P330 C19A230507.Q330
  · exact C19A230507.key 335 1 35 299 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P35 C19A230507.Q35 C19A230507.P299 C19A230507.Q299
  · exact C19A230507.key 336 1 5 330 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P330 C19A230507.Q330
  · exact C19A230507.key 337 1 6 330 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P330 C19A230507.Q330
  · exact C19A230507.key 338 2 6 330 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P6 C19A230507.Q6 C19A230507.P330 C19A230507.Q330
  · exact C19A230507.key 339 1 134 204 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P134 C19A230507.Q134 C19A230507.P204 C19A230507.Q204
  · exact C19A230507.key 340 1 9 330 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P330 C19A230507.Q330
  · exact C19A230507.key 341 2 9 330 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P9 C19A230507.Q9 C19A230507.P330 C19A230507.Q330
  · exact C19A230507.key 342 1 11 330 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P330 C19A230507.Q330
  · exact C19A230507.key 343 1 21 321 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P321 C19A230507.Q321
  · exact C19A230507.key 344 1 44 299 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P44 C19A230507.Q44 C19A230507.P299 C19A230507.Q299
  · exact C19A230507.key 345 1 95 249 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P95 C19A230507.Q95 C19A230507.P249 C19A230507.Q249
  · exact C19A230507.key 346 1 96 249 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P96 C19A230507.Q96 C19A230507.P249 C19A230507.Q249
  · exact C19A230507.key 347 1 86 260 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P86 C19A230507.Q86 C19A230507.P260 C19A230507.Q260
  · exact C19A230507.key 348 1 26 321 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P26 C19A230507.Q26 C19A230507.P321 C19A230507.Q321
  · exact C19A230507.key 349 1 99 249 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P99 C19A230507.Q99 C19A230507.P249 C19A230507.Q249
  · exact C19A230507.key 350 2 99 249 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P99 C19A230507.Q99 C19A230507.P249 C19A230507.Q249
  · exact C19A230507.key 351 1 20 330 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P330 C19A230507.Q330
  · exact C19A230507.key 352 1 21 330 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P330 C19A230507.Q330
  · exact C19A230507.key 353 2 21 330 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P21 C19A230507.Q21 C19A230507.P330 C19A230507.Q330
  · exact C19A230507.key 354 6 99 249 (by decide) (by decide) (by decide) (by decide) C19A230507.P6 C19A230507.Q6 C19A230507.P99 C19A230507.Q99 C19A230507.P249 C19A230507.Q249
  · exact C19A230507.key 355 5 20 330 (by decide) (by decide) (by decide) (by decide) C19A230507.P5 C19A230507.Q5 C19A230507.P20 C19A230507.Q20 C19A230507.P330 C19A230507.Q330
  · exact C19A230507.key 356 1 1 354 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P354 C19A230507.Q354
  · exact C19A230507.key 357 1 2 354 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P354 C19A230507.Q354
  · exact C19A230507.key 358 2 2 354 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P2 C19A230507.Q2 C19A230507.P354 C19A230507.Q354
  · exact C19A230507.key 359 9 20 330 (by decide) (by decide) (by decide) (by decide) C19A230507.P9 C19A230507.Q9 C19A230507.P20 C19A230507.Q20 C19A230507.P330 C19A230507.Q330
  · exact C19A230507.key 360 1 5 354 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P354 C19A230507.Q354
  · exact C19A230507.key 361 1 6 354 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P354 C19A230507.Q354
  · exact C19A230507.key 362 1 140 221 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P140 C19A230507.Q140 C19A230507.P221 C19A230507.Q221
  · exact C19A230507.key 363 2 140 221 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P140 C19A230507.Q140 C19A230507.P221 C19A230507.Q221
  · exact C19A230507.key 364 1 9 354 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P354 C19A230507.Q354
  · exact C19A230507.key 365 2 9 354 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P9 C19A230507.Q9 C19A230507.P354 C19A230507.Q354
  · exact C19A230507.key 366 1 11 354 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P354 C19A230507.Q354
  · exact C19A230507.key 367 2 11 354 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P11 C19A230507.Q11 C19A230507.P354 C19A230507.Q354
  · exact C19A230507.key 368 5 9 354 (by decide) (by decide) (by decide) (by decide) C19A230507.P5 C19A230507.Q5 C19A230507.P9 C19A230507.Q9 C19A230507.P354 C19A230507.Q354
  · exact C19A230507.key 369 6 9 354 (by decide) (by decide) (by decide) (by decide) C19A230507.P6 C19A230507.Q6 C19A230507.P9 C19A230507.Q9 C19A230507.P354 C19A230507.Q354
  · exact C19A230507.key 370 1 120 249 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P120 C19A230507.Q120 C19A230507.P249 C19A230507.Q249
  · exact C19A230507.key 371 2 120 249 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P120 C19A230507.Q120 C19A230507.P249 C19A230507.Q249
  · exact C19A230507.key 372 1 111 260 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P111 C19A230507.Q111 C19A230507.P260 C19A230507.Q260
  · exact C19A230507.key 373 1 186 186 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P186 C19A230507.Q186 C19A230507.P186 C19A230507.Q186
  · exact C19A230507.key 374 2 186 186 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P186 C19A230507.Q186 C19A230507.P186 C19A230507.Q186
  · exact C19A230507.key 375 1 20 354 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P354 C19A230507.Q354
  · exact C19A230507.key 376 1 21 354 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P354 C19A230507.Q354
  · exact C19A230507.key 377 1 1 375 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P375 C19A230507.Q375
  · exact C19A230507.key 378 1 2 375 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P375 C19A230507.Q375
  · exact C19A230507.key 379 2 2 375 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P2 C19A230507.Q2 C19A230507.P375 C19A230507.Q375
  · exact C19A230507.key 380 5 21 354 (by decide) (by decide) (by decide) (by decide) C19A230507.P5 C19A230507.Q5 C19A230507.P21 C19A230507.Q21 C19A230507.P354 C19A230507.Q354
  · exact C19A230507.key 381 1 5 375 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P375 C19A230507.Q375
  · exact C19A230507.key 382 1 1 380 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P380 C19A230507.Q380
  · exact C19A230507.key 383 1 2 380 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P380 C19A230507.Q380
  · exact C19A230507.key 384 1 29 354 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P29 C19A230507.Q29 C19A230507.P354 C19A230507.Q354
  · exact C19A230507.key 385 1 9 375 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P375 C19A230507.Q375
  · exact C19A230507.key 386 1 1 384 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P384 C19A230507.Q384
  · exact C19A230507.key 387 1 2 384 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P384 C19A230507.Q384
  · exact C19A230507.key 388 1 1 386 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P386 C19A230507.Q386
  · exact C19A230507.key 389 1 2 386 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P386 C19A230507.Q386
  · exact C19A230507.key 390 1 5 384 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P384 C19A230507.Q384
  · exact C19A230507.key 391 1 6 384 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P384 C19A230507.Q384
  · exact C19A230507.key 392 1 5 386 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P386 C19A230507.Q386
  · exact C19A230507.key 393 1 6 386 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P386 C19A230507.Q386
  · exact C19A230507.key 394 1 9 384 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P384 C19A230507.Q384
  · exact C19A230507.key 395 1 95 299 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P95 C19A230507.Q95 C19A230507.P299 C19A230507.Q299
  · exact C19A230507.key 396 1 9 386 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P386 C19A230507.Q386
  · exact C19A230507.key 397 1 21 375 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P375 C19A230507.Q375
  · exact C19A230507.key 398 1 11 386 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P386 C19A230507.Q386
  · exact C19A230507.key 399 1 44 354 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P44 C19A230507.Q44 C19A230507.P354 C19A230507.Q354
  · exact C19A230507.key 400 2 44 354 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P44 C19A230507.Q44 C19A230507.P354 C19A230507.Q354
  · exact C19A230507.key 401 1 20 380 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P380 C19A230507.Q380
  · exact C19A230507.key 402 1 21 380 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P380 C19A230507.Q380
  · exact C19A230507.key 403 2 21 380 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P21 C19A230507.Q21 C19A230507.P380 C19A230507.Q380
  · exact C19A230507.key 404 6 44 354 (by decide) (by decide) (by decide) (by decide) C19A230507.P6 C19A230507.Q6 C19A230507.P44 C19A230507.Q44 C19A230507.P354 C19A230507.Q354
  · exact C19A230507.key 405 1 20 384 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P384 C19A230507.Q384
  · exact C19A230507.key 406 1 21 384 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P384 C19A230507.Q384
  · exact C19A230507.key 407 1 20 386 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P386 C19A230507.Q386
  · exact C19A230507.key 408 1 21 386 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P386 C19A230507.Q386
  · exact C19A230507.key 409 1 204 204 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P204 C19A230507.Q204 C19A230507.P204 C19A230507.Q204
  · exact C19A230507.key 410 1 29 380 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P29 C19A230507.Q29 C19A230507.P380 C19A230507.Q380
  · exact C19A230507.key 411 1 26 384 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P26 C19A230507.Q26 C19A230507.P384 C19A230507.Q384
  · exact C19A230507.key 412 2 26 384 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P26 C19A230507.Q26 C19A230507.P384 C19A230507.Q384
  · exact C19A230507.key 413 1 26 386 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P26 C19A230507.Q26 C19A230507.P386 C19A230507.Q386
  · exact C19A230507.key 414 1 29 384 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P29 C19A230507.Q29 C19A230507.P384 C19A230507.Q384
  · exact C19A230507.key 415 1 30 384 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P30 C19A230507.Q30 C19A230507.P384 C19A230507.Q384
  · exact C19A230507.key 416 1 29 386 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P29 C19A230507.Q29 C19A230507.P386 C19A230507.Q386
  · exact C19A230507.key 417 1 30 386 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P30 C19A230507.Q30 C19A230507.P386 C19A230507.Q386
  · exact C19A230507.key 418 1 96 321 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P96 C19A230507.Q96 C19A230507.P321 C19A230507.Q321
  · exact C19A230507.key 419 2 96 321 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P96 C19A230507.Q96 C19A230507.P321 C19A230507.Q321
  · exact C19A230507.key 420 1 35 384 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P35 C19A230507.Q35 C19A230507.P384 C19A230507.Q384
  · exact C19A230507.key 421 1 99 321 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P99 C19A230507.Q99 C19A230507.P321 C19A230507.Q321
  · exact C19A230507.key 422 1 35 386 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P35 C19A230507.Q35 C19A230507.P386 C19A230507.Q386
  · exact C19A230507.key 423 1 191 231 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P191 C19A230507.Q191 C19A230507.P231 C19A230507.Q231
  · exact C19A230507.key 424 2 191 231 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P191 C19A230507.Q191 C19A230507.P231 C19A230507.Q231
  · exact C19A230507.key 425 1 44 380 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P44 C19A230507.Q44 C19A230507.P380 C19A230507.Q380
  · exact C19A230507.key 426 1 95 330 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P95 C19A230507.Q95 C19A230507.P330 C19A230507.Q330
  · exact C19A230507.key 427 1 96 330 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P96 C19A230507.Q96 C19A230507.P330 C19A230507.Q330
  · exact C19A230507.key 428 2 96 330 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P96 C19A230507.Q96 C19A230507.P330 C19A230507.Q330
  · exact C19A230507.key 429 1 44 384 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P44 C19A230507.Q44 C19A230507.P384 C19A230507.Q384
  · exact C19A230507.key 430 1 99 330 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P99 C19A230507.Q99 C19A230507.P330 C19A230507.Q330
  · exact C19A230507.key 431 1 44 386 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P44 C19A230507.Q44 C19A230507.P386 C19A230507.Q386
  · exact C19A230507.key 432 2 44 386 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P44 C19A230507.Q44 C19A230507.P386 C19A230507.Q386
  · exact C19A230507.key 433 1 1 431 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P431 C19A230507.Q431
  · exact C19A230507.key 434 1 2 431 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P431 C19A230507.Q431
  · exact C19A230507.key 435 2 2 431 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P2 C19A230507.Q2 C19A230507.P431 C19A230507.Q431
  · exact C19A230507.key 436 1 186 249 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P186 C19A230507.Q186 C19A230507.P249 C19A230507.Q249
  · exact C19A230507.key 437 1 5 431 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P431 C19A230507.Q431
  · exact C19A230507.key 438 1 6 431 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P431 C19A230507.Q431
  · exact C19A230507.key 439 2 6 431 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P6 C19A230507.Q6 C19A230507.P431 C19A230507.Q431
  · exact C19A230507.key 440 1 140 299 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P140 C19A230507.Q140 C19A230507.P299 C19A230507.Q299
  · exact C19A230507.key 441 1 9 431 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P431 C19A230507.Q431
  · exact C19A230507.key 442 1 1 440 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P440 C19A230507.Q440
  · exact C19A230507.key 443 1 2 440 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P440 C19A230507.Q440
  · exact C19A230507.key 444 2 2 440 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P2 C19A230507.Q2 C19A230507.P440 C19A230507.Q440
  · exact C19A230507.key 445 5 9 431 (by decide) (by decide) (by decide) (by decide) C19A230507.P5 C19A230507.Q5 C19A230507.P9 C19A230507.Q9 C19A230507.P431 C19A230507.Q431
  · exact C19A230507.key 446 1 5 440 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P440 C19A230507.Q440
  · exact C19A230507.key 447 1 6 440 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P440 C19A230507.Q440
  · exact C19A230507.key 448 2 6 440 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P6 C19A230507.Q6 C19A230507.P440 C19A230507.Q440
  · exact C19A230507.key 449 9 9 431 (by decide) (by decide) (by decide) (by decide) C19A230507.P9 C19A230507.Q9 C19A230507.P9 C19A230507.Q9 C19A230507.P431 C19A230507.Q431
  · exact C19A230507.key 450 1 9 440 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P440 C19A230507.Q440
  · exact C19A230507.key 451 1 96 354 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P96 C19A230507.Q96 C19A230507.P354 C19A230507.Q354
  · exact C19A230507.key 452 1 11 440 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P440 C19A230507.Q440
  · exact C19A230507.key 453 1 21 431 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P431 C19A230507.Q431
  · exact C19A230507.key 454 1 99 354 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P99 C19A230507.Q99 C19A230507.P354 C19A230507.Q354
  · exact C19A230507.key 455 2 99 354 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P99 C19A230507.Q99 C19A230507.P354 C19A230507.Q354
  · exact C19A230507.key 456 1 134 321 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P134 C19A230507.Q134 C19A230507.P321 C19A230507.Q321
  · exact C19A230507.key 457 1 1 455 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P455 C19A230507.Q455
  · exact C19A230507.key 458 1 2 455 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P455 C19A230507.Q455
  · exact C19A230507.key 459 2 2 455 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P2 C19A230507.Q2 C19A230507.P455 C19A230507.Q455
  · exact C19A230507.key 460 5 134 321 (by decide) (by decide) (by decide) (by decide) C19A230507.P5 C19A230507.Q5 C19A230507.P134 C19A230507.Q134 C19A230507.P321 C19A230507.Q321
  · exact C19A230507.key 461 1 5 455 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P455 C19A230507.Q455
  · exact C19A230507.key 462 1 6 455 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P455 C19A230507.Q455
  · exact C19A230507.key 463 1 231 231 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P231 C19A230507.Q231 C19A230507.P231 C19A230507.Q231
  · exact C19A230507.key 464 2 231 231 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P231 C19A230507.Q231 C19A230507.P231 C19A230507.Q231
  · exact C19A230507.key 465 1 9 455 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P455 C19A230507.Q455
  · exact C19A230507.key 466 1 111 354 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P111 C19A230507.Q111 C19A230507.P354 C19A230507.Q354
  · exact C19A230507.key 467 1 11 455 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P455 C19A230507.Q455
  · exact C19A230507.key 468 2 11 455 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P11 C19A230507.Q11 C19A230507.P455 C19A230507.Q455
  · exact C19A230507.key 469 5 9 455 (by decide) (by decide) (by decide) (by decide) C19A230507.P5 C19A230507.Q5 C19A230507.P9 C19A230507.Q9 C19A230507.P455 C19A230507.Q455
  · exact C19A230507.key 470 1 29 440 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P29 C19A230507.Q29 C19A230507.P440 C19A230507.Q440
  · exact C19A230507.key 471 1 30 440 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P30 C19A230507.Q30 C19A230507.P440 C19A230507.Q440
  · exact C19A230507.key 472 1 96 375 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P96 C19A230507.Q96 C19A230507.P375 C19A230507.Q375
  · exact C19A230507.key 473 1 86 386 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P86 C19A230507.Q86 C19A230507.P386 C19A230507.Q386
  · exact C19A230507.key 474 2 86 386 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P86 C19A230507.Q86 C19A230507.P386 C19A230507.Q386
  · exact C19A230507.key 475 1 99 375 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P99 C19A230507.Q99 C19A230507.P375 C19A230507.Q375
  · exact C19A230507.key 476 1 20 455 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P455 C19A230507.Q455
  · exact C19A230507.key 477 1 21 455 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P455 C19A230507.Q455
  · exact C19A230507.key 478 2 21 455 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P21 C19A230507.Q21 C19A230507.P455 C19A230507.Q455
  · exact C19A230507.key 479 5 99 375 (by decide) (by decide) (by decide) (by decide) C19A230507.P5 C19A230507.Q5 C19A230507.P99 C19A230507.Q99 C19A230507.P375 C19A230507.Q375
  · exact C19A230507.key 480 1 95 384 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P95 C19A230507.Q95 C19A230507.P384 C19A230507.Q384
  · exact C19A230507.key 481 1 96 384 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P96 C19A230507.Q96 C19A230507.P384 C19A230507.Q384
  · exact C19A230507.key 482 1 26 455 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P26 C19A230507.Q26 C19A230507.P455 C19A230507.Q455
  · exact C19A230507.key 483 1 96 386 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P96 C19A230507.Q96 C19A230507.P386 C19A230507.Q386
  · exact C19A230507.key 484 1 99 384 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P99 C19A230507.Q99 C19A230507.P384 C19A230507.Q384
  · exact C19A230507.key 485 1 29 455 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P29 C19A230507.Q29 C19A230507.P455 C19A230507.Q455
  · exact C19A230507.key 486 1 30 455 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P30 C19A230507.Q30 C19A230507.P455 C19A230507.Q455
  · exact C19A230507.key 487 1 1 485 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P485 C19A230507.Q485
  · exact C19A230507.key 488 1 2 485 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P485 C19A230507.Q485
  · exact C19A230507.key 489 1 134 354 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P134 C19A230507.Q134 C19A230507.P354 C19A230507.Q354
  · exact C19A230507.key 490 2 134 354 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P134 C19A230507.Q134 C19A230507.P354 C19A230507.Q354
  · exact C19A230507.key 491 1 5 485 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P485 C19A230507.Q485
  · exact C19A230507.key 492 1 6 485 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P485 C19A230507.Q485
  · exact C19A230507.key 493 1 1 491 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P491 C19A230507.Q491
  · exact C19A230507.key 494 1 2 491 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P491 C19A230507.Q491
  · exact C19A230507.key 495 1 9 485 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P485 C19A230507.Q485
  · exact C19A230507.key 496 1 111 384 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P111 C19A230507.Q111 C19A230507.P384 C19A230507.Q384
  · exact C19A230507.key 497 1 5 491 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P491 C19A230507.Q491
  · exact C19A230507.key 498 1 6 491 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P491 C19A230507.Q491
  · exact C19A230507.key 499 1 249 249 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P249 C19A230507.Q249 C19A230507.P249 C19A230507.Q249
  · exact C19A230507.key 500 1 44 455 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P44 C19A230507.Q44 C19A230507.P455 C19A230507.Q455
  · exact C19A230507.key 501 1 9 491 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P491 C19A230507.Q491
  · exact C19A230507.key 502 2 9 491 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P9 C19A230507.Q9 C19A230507.P491 C19A230507.Q491
  · exact C19A230507.key 503 1 11 491 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P491 C19A230507.Q491
  · exact C19A230507.key 504 1 204 299 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P204 C19A230507.Q204 C19A230507.P299 C19A230507.Q299
  · exact C19A230507.key 505 1 120 384 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P120 C19A230507.Q120 C19A230507.P384 C19A230507.Q384
  · exact C19A230507.key 506 1 20 485 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P485 C19A230507.Q485
  · exact C19A230507.key 507 1 21 485 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P485 C19A230507.Q485
  · exact C19A230507.key 508 1 1 506 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P506 C19A230507.Q506
  · exact C19A230507.key 509 1 2 506 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P506 C19A230507.Q506
  · exact C19A230507.key 510 1 134 375 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P134 C19A230507.Q134 C19A230507.P375 C19A230507.Q375
  · exact C19A230507.key 511 2 134 375 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P134 C19A230507.Q134 C19A230507.P375 C19A230507.Q375
  · exact C19A230507.key 512 1 5 506 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P506 C19A230507.Q506
  · exact C19A230507.key 513 1 6 506 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P506 C19A230507.Q506
  · exact C19A230507.key 514 2 6 506 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P6 C19A230507.Q6 C19A230507.P506 C19A230507.Q506
  · exact C19A230507.key 515 1 29 485 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P29 C19A230507.Q29 C19A230507.P485 C19A230507.Q485
  · exact C19A230507.key 516 1 9 506 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P506 C19A230507.Q506
  · exact C19A230507.key 517 1 1 515 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P515 C19A230507.Q515
  · exact C19A230507.key 518 1 2 515 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P515 C19A230507.Q515
  · exact C19A230507.key 519 1 134 384 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P134 C19A230507.Q134 C19A230507.P384 C19A230507.Q384
  · exact C19A230507.key 520 1 165 354 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P165 C19A230507.Q165 C19A230507.P354 C19A230507.Q354
  · exact C19A230507.key 521 1 5 515 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P515 C19A230507.Q515
  · exact C19A230507.key 522 1 6 515 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P515 C19A230507.Q515
  · exact C19A230507.key 523 2 6 515 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P6 C19A230507.Q6 C19A230507.P515 C19A230507.Q515
  · exact C19A230507.key 524 5 165 354 (by decide) (by decide) (by decide) (by decide) C19A230507.P5 C19A230507.Q5 C19A230507.P165 C19A230507.Q165 C19A230507.P354 C19A230507.Q354
  · exact C19A230507.key 525 1 9 515 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P515 C19A230507.Q515
  · exact C19A230507.key 526 1 204 321 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P204 C19A230507.Q204 C19A230507.P321 C19A230507.Q321
  · exact C19A230507.key 527 1 11 515 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P515 C19A230507.Q515
  · exact C19A230507.key 528 1 21 506 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P506 C19A230507.Q506
  · exact C19A230507.key 529 2 21 506 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P21 C19A230507.Q21 C19A230507.P506 C19A230507.Q506
  · exact C19A230507.key 530 1 44 485 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P44 C19A230507.Q44 C19A230507.P485 C19A230507.Q485
  · exact C19A230507.key 531 1 99 431 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P99 C19A230507.Q99 C19A230507.P431 C19A230507.Q431
  · exact C19A230507.key 532 2 99 431 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P99 C19A230507.Q99 C19A230507.P431 C19A230507.Q431
  · exact C19A230507.key 533 1 26 506 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P26 C19A230507.Q26 C19A230507.P506 C19A230507.Q506
  · exact C19A230507.key 534 2 26 506 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P26 C19A230507.Q26 C19A230507.P506 C19A230507.Q506
  · exact C19A230507.key 535 1 204 330 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P204 C19A230507.Q204 C19A230507.P330 C19A230507.Q330
  · exact C19A230507.key 536 1 20 515 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P515 C19A230507.Q515
  · exact C19A230507.key 537 1 21 515 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P515 C19A230507.Q515
  · exact C19A230507.key 538 2 21 515 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P21 C19A230507.Q21 C19A230507.P515 C19A230507.Q515
  · exact C19A230507.key 539 5 204 330 (by decide) (by decide) (by decide) (by decide) C19A230507.P5 C19A230507.Q5 C19A230507.P204 C19A230507.Q204 C19A230507.P330 C19A230507.Q330
  · exact C19A230507.key 540 1 99 440 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P99 C19A230507.Q99 C19A230507.P440 C19A230507.Q440
  · exact C19A230507.key 541 1 165 375 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P165 C19A230507.Q165 C19A230507.P375 C19A230507.Q375
  · exact C19A230507.key 542 1 26 515 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P26 C19A230507.Q26 C19A230507.P515 C19A230507.Q515
  · exact C19A230507.key 543 1 111 431 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P111 C19A230507.Q111 C19A230507.P431 C19A230507.Q431
  · exact C19A230507.key 544 2 111 431 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P111 C19A230507.Q111 C19A230507.P431 C19A230507.Q431
  · exact C19A230507.key 545 1 29 515 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P29 C19A230507.Q29 C19A230507.P515 C19A230507.Q515
  · exact C19A230507.key 546 1 30 515 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P30 C19A230507.Q30 C19A230507.P515 C19A230507.Q515
  · exact C19A230507.key 547 1 1 545 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P545 C19A230507.Q545
  · exact C19A230507.key 548 1 2 545 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P545 C19A230507.Q545
  · exact C19A230507.key 549 1 249 299 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P249 C19A230507.Q249 C19A230507.P299 C19A230507.Q299
  · exact C19A230507.key 550 1 165 384 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P165 C19A230507.Q165 C19A230507.P384 C19A230507.Q384
  · exact C19A230507.key 551 1 5 545 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P545 C19A230507.Q545
  · exact C19A230507.key 552 1 6 545 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P545 C19A230507.Q545
  · exact C19A230507.key 553 1 1 551 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P551 C19A230507.Q551
  · exact C19A230507.key 554 1 2 551 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P551 C19A230507.Q551
  · exact C19A230507.key 555 1 9 545 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P545 C19A230507.Q545
  · exact C19A230507.key 556 1 1 554 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P554 C19A230507.Q554
  · exact C19A230507.key 557 1 2 554 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P554 C19A230507.Q554
  · exact C19A230507.key 558 1 6 551 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P551 C19A230507.Q551
  · exact C19A230507.key 559 1 204 354 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P204 C19A230507.Q204 C19A230507.P354 C19A230507.Q354
  · exact C19A230507.key 560 1 5 554 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P554 C19A230507.Q554
  · exact C19A230507.key 561 1 6 554 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P554 C19A230507.Q554
  · exact C19A230507.key 562 1 186 375 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P186 C19A230507.Q186 C19A230507.P375 C19A230507.Q375
  · exact C19A230507.key 563 1 11 551 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P551 C19A230507.Q551
  · exact C19A230507.key 564 1 9 554 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P554 C19A230507.Q554
  · exact C19A230507.key 565 2 9 554 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P9 C19A230507.Q9 C19A230507.P554 C19A230507.Q554
  · exact C19A230507.key 566 1 11 554 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P554 C19A230507.Q554
  · exact C19A230507.key 567 1 21 545 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P545 C19A230507.Q545
  · exact C19A230507.key 568 2 21 545 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P21 C19A230507.Q21 C19A230507.P545 C19A230507.Q545
  · exact C19A230507.key 569 6 9 554 (by decide) (by decide) (by decide) (by decide) C19A230507.P6 C19A230507.Q6 C19A230507.P9 C19A230507.Q9 C19A230507.P554 C19A230507.Q554
  · exact C19A230507.key 570 5 11 554 (by decide) (by decide) (by decide) (by decide) C19A230507.P5 C19A230507.Q5 C19A230507.P11 C19A230507.Q11 C19A230507.P554 C19A230507.Q554
  · exact C19A230507.key 571 1 186 384 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P186 C19A230507.Q186 C19A230507.P384 C19A230507.Q384
  · exact C19A230507.key 572 1 20 551 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P551 C19A230507.Q551
  · exact C19A230507.key 573 1 21 551 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P551 C19A230507.Q551
  · exact C19A230507.key 574 2 21 551 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P21 C19A230507.Q21 C19A230507.P551 C19A230507.Q551
  · exact C19A230507.key 575 1 20 554 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P554 C19A230507.Q554
  · exact C19A230507.key 576 1 21 554 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P554 C19A230507.Q554
  · exact C19A230507.key 577 2 21 554 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P21 C19A230507.Q21 C19A230507.P554 C19A230507.Q554
  · exact C19A230507.key 578 1 26 551 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P26 C19A230507.Q26 C19A230507.P551 C19A230507.Q551
  · exact C19A230507.key 579 2 26 551 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P26 C19A230507.Q26 C19A230507.P551 C19A230507.Q551
  · exact C19A230507.key 580 1 204 375 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P204 C19A230507.Q204 C19A230507.P375 C19A230507.Q375
  · exact C19A230507.key 581 1 26 554 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P26 C19A230507.Q26 C19A230507.P554 C19A230507.Q554
  · exact C19A230507.key 582 1 30 551 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P30 C19A230507.Q30 C19A230507.P551 C19A230507.Q551
  · exact C19A230507.key 583 2 30 551 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P30 C19A230507.Q30 C19A230507.P551 C19A230507.Q551
  · exact C19A230507.key 584 1 29 554 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P29 C19A230507.Q29 C19A230507.P554 C19A230507.Q554
  · exact C19A230507.key 585 1 30 554 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P30 C19A230507.Q30 C19A230507.P554 C19A230507.Q554
  · exact C19A230507.key 586 1 231 354 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P231 C19A230507.Q231 C19A230507.P354 C19A230507.Q354
  · exact C19A230507.key 587 1 35 551 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P35 C19A230507.Q35 C19A230507.P551 C19A230507.Q551
  · exact C19A230507.key 588 1 96 491 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P96 C19A230507.Q96 C19A230507.P491 C19A230507.Q491
  · exact C19A230507.key 589 1 204 384 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P204 C19A230507.Q204 C19A230507.P384 C19A230507.Q384
  · exact C19A230507.key 590 1 35 554 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P35 C19A230507.Q35 C19A230507.P554 C19A230507.Q554
  · exact C19A230507.key 591 1 99 491 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P99 C19A230507.Q99 C19A230507.P491 C19A230507.Q491
  · exact C19A230507.key 592 2 99 491 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P99 C19A230507.Q99 C19A230507.P491 C19A230507.Q491
  · exact C19A230507.key 593 1 86 506 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P86 C19A230507.Q86 C19A230507.P506 C19A230507.Q506
  · exact C19A230507.key 594 2 86 506 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P86 C19A230507.Q86 C19A230507.P506 C19A230507.Q506
  · exact C19A230507.key 595 5 99 491 (by decide) (by decide) (by decide) (by decide) C19A230507.P5 C19A230507.Q5 C19A230507.P99 C19A230507.Q99 C19A230507.P491 C19A230507.Q491
  · exact C19A230507.key 596 1 44 551 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P44 C19A230507.Q44 C19A230507.P551 C19A230507.Q551
  · exact C19A230507.key 597 1 111 485 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P111 C19A230507.Q111 C19A230507.P485 C19A230507.Q485
  · exact C19A230507.key 598 1 1 596 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P596 C19A230507.Q596
  · exact C19A230507.key 599 1 2 596 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P596 C19A230507.Q596
  · exact C19A230507.key 600 2 2 596 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P2 C19A230507.Q2 C19A230507.P596 C19A230507.Q596
  · exact C19A230507.key 601 5 111 485 (by decide) (by decide) (by decide) (by decide) C19A230507.P5 C19A230507.Q5 C19A230507.P111 C19A230507.Q111 C19A230507.P485 C19A230507.Q485
  · exact C19A230507.key 602 1 1 600 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P600 C19A230507.Q600
  · exact C19A230507.key 603 1 2 600 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P600 C19A230507.Q600
  · exact C19A230507.key 604 1 249 354 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P249 C19A230507.Q249 C19A230507.P354 C19A230507.Q354
  · exact C19A230507.key 605 2 249 354 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P249 C19A230507.Q249 C19A230507.P354 C19A230507.Q354
  · exact C19A230507.key 606 1 5 600 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P600 C19A230507.Q600
  · exact C19A230507.key 607 1 6 600 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P600 C19A230507.Q600
  · exact C19A230507.key 608 1 11 596 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P596 C19A230507.Q596
  · exact C19A230507.key 609 2 11 596 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P11 C19A230507.Q11 C19A230507.P596 C19A230507.Q596
  · exact C19A230507.key 610 1 9 600 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P600 C19A230507.Q600
  · exact C19A230507.key 611 1 95 515 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P95 C19A230507.Q95 C19A230507.P515 C19A230507.Q515
  · exact C19A230507.key 612 1 11 600 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P600 C19A230507.Q600
  · exact C19A230507.key 613 2 11 600 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P11 C19A230507.Q11 C19A230507.P600 C19A230507.Q600
  · exact C19A230507.key 614 5 9 600 (by decide) (by decide) (by decide) (by decide) C19A230507.P5 C19A230507.Q5 C19A230507.P9 C19A230507.Q9 C19A230507.P600 C19A230507.Q600
  · exact C19A230507.key 615 1 99 515 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P99 C19A230507.Q99 C19A230507.P515 C19A230507.Q515
  · exact C19A230507.key 616 1 231 384 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P231 C19A230507.Q231 C19A230507.P384 C19A230507.Q384
  · exact C19A230507.key 617 1 20 596 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P596 C19A230507.Q596
  · exact C19A230507.key 618 1 21 596 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P596 C19A230507.Q596
  · exact C19A230507.key 619 2 21 596 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P21 C19A230507.Q21 C19A230507.P596 C19A230507.Q596
  · exact C19A230507.key 620 1 134 485 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P134 C19A230507.Q134 C19A230507.P485 C19A230507.Q485
  · exact C19A230507.key 621 1 20 600 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P600 C19A230507.Q600
  · exact C19A230507.key 622 1 21 600 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P600 C19A230507.Q600
  · exact C19A230507.key 623 1 26 596 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P26 C19A230507.Q26 C19A230507.P596 C19A230507.Q596
  · exact C19A230507.key 624 2 26 596 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P26 C19A230507.Q26 C19A230507.P596 C19A230507.Q596
  · exact C19A230507.key 625 1 249 375 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P249 C19A230507.Q249 C19A230507.P375 C19A230507.Q375
  · exact C19A230507.key 626 1 29 596 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P29 C19A230507.Q29 C19A230507.P596 C19A230507.Q596
  · exact C19A230507.key 627 1 26 600 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P26 C19A230507.Q26 C19A230507.P600 C19A230507.Q600
  · exact C19A230507.key 628 2 26 600 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P26 C19A230507.Q26 C19A230507.P600 C19A230507.Q600
  · exact C19A230507.key 629 5 249 375 (by decide) (by decide) (by decide) (by decide) C19A230507.P5 C19A230507.Q5 C19A230507.P249 C19A230507.Q249 C19A230507.P375 C19A230507.Q375
  · exact C19A230507.key 630 1 29 600 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P29 C19A230507.Q29 C19A230507.P600 C19A230507.Q600
  · exact C19A230507.key 631 1 1 629 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P629 C19A230507.Q629
  · exact C19A230507.key 632 1 2 629 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P629 C19A230507.Q629
  · exact C19A230507.key 633 2 2 629 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P2 C19A230507.Q2 C19A230507.P629 C19A230507.Q629
  · exact C19A230507.key 634 1 249 384 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P249 C19A230507.Q249 C19A230507.P384 C19A230507.Q384
  · exact C19A230507.key 635 1 5 629 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P629 C19A230507.Q629
  · exact C19A230507.key 636 1 6 629 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P629 C19A230507.Q629
  · exact C19A230507.key 637 2 6 629 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P6 C19A230507.Q6 C19A230507.P629 C19A230507.Q629
  · exact C19A230507.key 638 1 86 551 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P86 C19A230507.Q86 C19A230507.P551 C19A230507.Q551
  · exact C19A230507.key 639 1 9 629 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P629 C19A230507.Q629
  · exact C19A230507.key 640 2 9 629 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P9 C19A230507.Q9 C19A230507.P629 C19A230507.Q629
  · exact C19A230507.key 641 1 1 639 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P639 C19A230507.Q639
  · exact C19A230507.key 642 1 2 639 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P639 C19A230507.Q639
  · exact C19A230507.key 643 1 321 321 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P321 C19A230507.Q321 C19A230507.P321 C19A230507.Q321
  · exact C19A230507.key 644 2 321 321 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P321 C19A230507.Q321 C19A230507.P321 C19A230507.Q321
  · exact C19A230507.key 645 1 5 639 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P639 C19A230507.Q639
  · exact C19A230507.key 646 1 1 644 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P644 C19A230507.Q644
  · exact C19A230507.key 647 1 2 644 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P644 C19A230507.Q644
  · exact C19A230507.key 648 1 96 551 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P96 C19A230507.Q96 C19A230507.P551 C19A230507.Q551
  · exact C19A230507.key 649 1 9 639 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P639 C19A230507.Q639
  · exact C19A230507.key 650 1 5 644 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P644 C19A230507.Q644
  · exact C19A230507.key 651 1 6 644 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P644 C19A230507.Q644
  · exact C19A230507.key 652 1 1 650 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P650 C19A230507.Q650
  · exact C19A230507.key 653 1 2 650 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P650 C19A230507.Q650
  · exact C19A230507.key 654 1 9 644 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P644 C19A230507.Q644
  · exact C19A230507.key 655 2 9 644 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P9 C19A230507.Q9 C19A230507.P644 C19A230507.Q644
  · exact C19A230507.key 656 1 5 650 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P650 C19A230507.Q650
  · exact C19A230507.key 657 1 6 650 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P650 C19A230507.Q650
  · exact C19A230507.key 658 2 6 650 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P6 C19A230507.Q6 C19A230507.P650 C19A230507.Q650
  · exact C19A230507.key 659 1 29 629 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P29 C19A230507.Q29 C19A230507.P629 C19A230507.Q629
  · exact C19A230507.key 660 1 9 650 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P650 C19A230507.Q650
  · exact C19A230507.key 661 1 21 639 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P639 C19A230507.Q639
  · exact C19A230507.key 662 1 11 650 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P650 C19A230507.Q650
  · exact C19A230507.key 663 1 111 551 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P111 C19A230507.Q111 C19A230507.P551 C19A230507.Q551
  · exact C19A230507.key 664 2 111 551 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P111 C19A230507.Q111 C19A230507.P551 C19A230507.Q551
  · exact C19A230507.key 665 1 20 644 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P644 C19A230507.Q644
  · exact C19A230507.key 666 1 21 644 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P644 C19A230507.Q644
  · exact C19A230507.key 667 2 21 644 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P21 C19A230507.Q21 C19A230507.P644 C19A230507.Q644
  · exact C19A230507.key 668 6 111 551 (by decide) (by decide) (by decide) (by decide) C19A230507.P6 C19A230507.Q6 C19A230507.P111 C19A230507.Q111 C19A230507.P551 C19A230507.Q551
  · exact C19A230507.key 669 1 29 639 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P29 C19A230507.Q29 C19A230507.P639 C19A230507.Q639
  · exact C19A230507.key 670 1 30 639 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P30 C19A230507.Q30 C19A230507.P639 C19A230507.Q639
  · exact C19A230507.key 671 1 20 650 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P650 C19A230507.Q650
  · exact C19A230507.key 672 1 21 650 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P650 C19A230507.Q650
  · exact C19A230507.key 673 2 21 650 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P21 C19A230507.Q21 C19A230507.P650 C19A230507.Q650
  · exact C19A230507.key 674 1 29 644 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P29 C19A230507.Q29 C19A230507.P644 C19A230507.Q644
  · exact C19A230507.key 675 1 30 644 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P30 C19A230507.Q30 C19A230507.P644 C19A230507.Q644
  · exact C19A230507.key 676 1 321 354 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P321 C19A230507.Q321 C19A230507.P354 C19A230507.Q354
  · exact C19A230507.key 677 1 26 650 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P26 C19A230507.Q26 C19A230507.P650 C19A230507.Q650
  · exact C19A230507.key 678 1 186 491 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P186 C19A230507.Q186 C19A230507.P491 C19A230507.Q491
  · exact C19A230507.key 679 2 186 491 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P186 C19A230507.Q186 C19A230507.P491 C19A230507.Q491
  · exact C19A230507.key 680 1 29 650 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P29 C19A230507.Q29 C19A230507.P650 C19A230507.Q650
  · exact C19A230507.key 681 1 30 650 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P30 C19A230507.Q30 C19A230507.P650 C19A230507.Q650
  · exact C19A230507.key 682 2 30 650 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P30 C19A230507.Q30 C19A230507.P650 C19A230507.Q650
  · exact C19A230507.key 683 1 86 596 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P86 C19A230507.Q86 C19A230507.P596 C19A230507.Q596
  · exact C19A230507.key 684 1 44 639 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P44 C19A230507.Q44 C19A230507.P639 C19A230507.Q639
  · exact C19A230507.key 685 1 330 354 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P330 C19A230507.Q330 C19A230507.P354 C19A230507.Q354
  · exact C19A230507.key 686 1 35 650 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P35 C19A230507.Q35 C19A230507.P650 C19A230507.Q650
  · exact C19A230507.key 687 1 86 600 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P86 C19A230507.Q86 C19A230507.P600 C19A230507.Q600
  · exact C19A230507.key 688 2 86 600 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P86 C19A230507.Q86 C19A230507.P600 C19A230507.Q600
  · exact C19A230507.key 689 1 44 644 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P44 C19A230507.Q44 C19A230507.P644 C19A230507.Q644
  · exact C19A230507.key 690 1 204 485 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P204 C19A230507.Q204 C19A230507.P485 C19A230507.Q485
  · exact C19A230507.key 691 2 204 485 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P204 C19A230507.Q204 C19A230507.P485 C19A230507.Q485
  · exact C19A230507.key 692 1 1 690 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P690 C19A230507.Q690
  · exact C19A230507.key 693 1 2 690 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P690 C19A230507.Q690
  · exact C19A230507.key 694 2 2 690 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P2 C19A230507.Q2 C19A230507.P690 C19A230507.Q690
  · exact C19A230507.key 695 1 44 650 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P44 C19A230507.Q44 C19A230507.P650 C19A230507.Q650
  · exact C19A230507.key 696 1 5 690 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P690 C19A230507.Q690
  · exact C19A230507.key 697 1 6 690 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P690 C19A230507.Q690
  · exact C19A230507.key 698 1 191 506 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P191 C19A230507.Q191 C19A230507.P506 C19A230507.Q506
  · exact C19A230507.key 699 2 191 506 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P191 C19A230507.Q191 C19A230507.P506 C19A230507.Q506
  · exact C19A230507.key 700 1 9 690 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P690 C19A230507.Q690
  · exact C19A230507.key 701 1 260 440 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P260 C19A230507.Q260 C19A230507.P440 C19A230507.Q440
  · exact C19A230507.key 702 1 11 690 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P690 C19A230507.Q690
  · exact C19A230507.key 703 2 11 690 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P11 C19A230507.Q11 C19A230507.P690 C19A230507.Q690
  · exact C19A230507.key 704 5 9 690 (by decide) (by decide) (by decide) (by decide) C19A230507.P5 C19A230507.Q5 C19A230507.P9 C19A230507.Q9 C19A230507.P690 C19A230507.Q690
  · exact C19A230507.key 705 1 249 455 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P249 C19A230507.Q249 C19A230507.P455 C19A230507.Q455
  · exact C19A230507.key 706 1 321 384 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P321 C19A230507.Q321 C19A230507.P384 C19A230507.Q384
  · exact C19A230507.key 707 1 191 515 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P191 C19A230507.Q191 C19A230507.P515 C19A230507.Q515
  · exact C19A230507.key 708 1 111 596 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P111 C19A230507.Q111 C19A230507.P596 C19A230507.Q596
  · exact C19A230507.key 709 1 354 354 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P354 C19A230507.Q354 C19A230507.P354 C19A230507.Q354
  · exact C19A230507.key 710 2 354 354 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P354 C19A230507.Q354 C19A230507.P354 C19A230507.Q354
  · exact C19A230507.key 711 1 20 690 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P690 C19A230507.Q690
  · exact C19A230507.key 712 1 21 690 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P690 C19A230507.Q690
  · exact C19A230507.key 713 1 1 711 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P711 C19A230507.Q711
  · exact C19A230507.key 714 1 2 711 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P711 C19A230507.Q711
  · exact C19A230507.key 715 1 330 384 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P330 C19A230507.Q330 C19A230507.P384 C19A230507.Q384
  · exact C19A230507.key 716 1 1 714 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P714 C19A230507.Q714
  · exact C19A230507.key 717 1 2 714 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P714 C19A230507.Q714
  · exact C19A230507.key 718 1 6 711 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P711 C19A230507.Q711
  · exact C19A230507.key 719 2 6 711 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P6 C19A230507.Q6 C19A230507.P711 C19A230507.Q711
  · exact C19A230507.key 720 1 5 714 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P714 C19A230507.Q714
  · exact C19A230507.key 721 1 6 714 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P714 C19A230507.Q714
  · exact C19A230507.key 722 2 6 714 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P6 C19A230507.Q6 C19A230507.P714 C19A230507.Q714
  · exact C19A230507.key 723 1 11 711 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P711 C19A230507.Q711
  · exact C19A230507.key 724 1 9 714 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P714 C19A230507.Q714
  · exact C19A230507.key 725 1 95 629 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P95 C19A230507.Q95 C19A230507.P629 C19A230507.Q629
  · exact C19A230507.key 726 1 11 714 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P714 C19A230507.Q714
  · exact C19A230507.key 727 2 11 714 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P11 C19A230507.Q11 C19A230507.P714 C19A230507.Q714
  · exact C19A230507.key 728 1 221 506 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P221 C19A230507.Q221 C19A230507.P506 C19A230507.Q506
  · exact C19A230507.key 729 1 99 629 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P99 C19A230507.Q99 C19A230507.P629 C19A230507.Q629
  · exact C19A230507.key 730 1 354 375 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P354 C19A230507.Q354 C19A230507.P375 C19A230507.Q375
  · exact C19A230507.key 731 1 86 644 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P86 C19A230507.Q86 C19A230507.P644 C19A230507.Q644
  · exact C19A230507.key 732 1 20 711 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P711 C19A230507.Q711
  · exact C19A230507.key 733 1 21 711 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P711 C19A230507.Q711
  · exact C19A230507.key 734 2 21 711 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P21 C19A230507.Q21 C19A230507.P711 C19A230507.Q711
  · exact C19A230507.key 735 1 20 714 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P714 C19A230507.Q714
  · exact C19A230507.key 736 1 21 714 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P714 C19A230507.Q714
  · exact C19A230507.key 737 1 86 650 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P86 C19A230507.Q86 C19A230507.P650 C19A230507.Q650
  · exact C19A230507.key 738 1 26 711 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P26 C19A230507.Q26 C19A230507.P711 C19A230507.Q711
  · exact C19A230507.key 739 1 99 639 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P99 C19A230507.Q99 C19A230507.P639 C19A230507.Q639
  · exact C19A230507.key 740 1 95 644 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P95 C19A230507.Q95 C19A230507.P644 C19A230507.Q644
  · exact C19A230507.key 741 1 26 714 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P26 C19A230507.Q26 C19A230507.P714 C19A230507.Q714
  · exact C19A230507.key 742 1 30 711 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P30 C19A230507.Q30 C19A230507.P711 C19A230507.Q711
  · exact C19A230507.key 743 1 191 551 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P191 C19A230507.Q191 C19A230507.P551 C19A230507.Q551
  · exact C19A230507.key 744 1 29 714 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P29 C19A230507.Q29 C19A230507.P714 C19A230507.Q714
  · exact C19A230507.key 745 1 30 714 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P30 C19A230507.Q30 C19A230507.P714 C19A230507.Q714
  · exact C19A230507.key 746 1 1 744 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P744 C19A230507.Q744
  · exact C19A230507.key 747 1 2 744 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P744 C19A230507.Q744
  · exact C19A230507.key 748 2 2 744 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P2 C19A230507.Q2 C19A230507.P744 C19A230507.Q744
  · exact C19A230507.key 749 5 30 714 (by decide) (by decide) (by decide) (by decide) C19A230507.P5 C19A230507.Q5 C19A230507.P30 C19A230507.Q30 C19A230507.P714 C19A230507.Q714
  · exact C19A230507.key 750 1 5 744 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P744 C19A230507.Q744
  · exact C19A230507.key 751 1 6 744 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P744 C19A230507.Q744
  · exact C19A230507.key 752 1 260 491 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P260 C19A230507.Q260 C19A230507.P491 C19A230507.Q491
  · exact C19A230507.key 753 1 321 431 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P321 C19A230507.Q321 C19A230507.P431 C19A230507.Q431
  · exact C19A230507.key 754 1 9 744 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P744 C19A230507.Q744
  · exact C19A230507.key 755 1 299 455 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P299 C19A230507.Q299 C19A230507.P455 C19A230507.Q455
  · exact C19A230507.key 756 1 11 744 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P744 C19A230507.Q744
  · exact C19A230507.key 757 2 11 744 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P11 C19A230507.Q11 C19A230507.P744 C19A230507.Q744
  · exact C19A230507.key 758 5 9 744 (by decide) (by decide) (by decide) (by decide) C19A230507.P5 C19A230507.Q5 C19A230507.P9 C19A230507.Q9 C19A230507.P744 C19A230507.Q744
  · exact C19A230507.key 759 1 44 714 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P44 C19A230507.Q44 C19A230507.P714 C19A230507.Q714
  · exact C19A230507.key 760 1 120 639 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P120 C19A230507.Q120 C19A230507.P639 C19A230507.Q639
  · exact C19A230507.key 761 1 380 380 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P380 C19A230507.Q380 C19A230507.P380 C19A230507.Q380
  · exact C19A230507.key 762 1 111 650 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P111 C19A230507.Q111 C19A230507.P650 C19A230507.Q650
  · exact C19A230507.key 763 2 111 650 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P111 C19A230507.Q111 C19A230507.P650 C19A230507.Q650
  · exact C19A230507.key 764 1 134 629 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P134 C19A230507.Q134 C19A230507.P629 C19A230507.Q629
  · exact C19A230507.key 765 1 20 744 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P744 C19A230507.Q744
  · exact C19A230507.key 766 1 21 744 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P744 C19A230507.Q744
  · exact C19A230507.key 767 1 221 545 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P221 C19A230507.Q221 C19A230507.P545 C19A230507.Q545
  · exact C19A230507.key 768 2 221 545 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P221 C19A230507.Q221 C19A230507.P545 C19A230507.Q545
  · exact C19A230507.key 769 1 384 384 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P384 C19A230507.Q384 C19A230507.P384 C19A230507.Q384
  · exact C19A230507.key 770 1 140 629 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P140 C19A230507.Q140 C19A230507.P629 C19A230507.Q629
  · exact C19A230507.key 771 1 26 744 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P26 C19A230507.Q26 C19A230507.P744 C19A230507.Q744
  · exact C19A230507.key 772 2 26 744 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P26 C19A230507.Q26 C19A230507.P744 C19A230507.Q744
  · exact C19A230507.key 773 1 1 771 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P771 C19A230507.Q771
  · exact C19A230507.key 774 1 2 771 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P771 C19A230507.Q771
  · exact C19A230507.key 775 1 30 744 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P30 C19A230507.Q30 C19A230507.P744 C19A230507.Q744
  · exact C19A230507.key 776 1 221 554 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P221 C19A230507.Q221 C19A230507.P554 C19A230507.Q554
  · exact C19A230507.key 777 1 5 771 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P771 C19A230507.Q771
  · exact C19A230507.key 778 1 1 776 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P776 C19A230507.Q776
  · exact C19A230507.key 779 1 2 776 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P776 C19A230507.Q776
  · exact C19A230507.key 780 1 35 744 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P35 C19A230507.Q35 C19A230507.P744 C19A230507.Q744
  · exact C19A230507.key 781 1 9 771 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P771 C19A230507.Q771
  · exact C19A230507.key 782 1 5 776 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P776 C19A230507.Q776
  · exact C19A230507.key 783 1 6 776 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P776 C19A230507.Q776
  · exact C19A230507.key 784 2 6 776 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P6 C19A230507.Q6 C19A230507.P776 C19A230507.Q776
  · exact C19A230507.key 785 1 134 650 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P134 C19A230507.Q134 C19A230507.P650 C19A230507.Q650
  · exact C19A230507.key 786 1 9 776 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P776 C19A230507.Q776
  · exact C19A230507.key 787 1 96 690 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P96 C19A230507.Q96 C19A230507.P690 C19A230507.Q690
  · exact C19A230507.key 788 1 11 776 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P776 C19A230507.Q776
  · exact C19A230507.key 789 1 44 744 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P44 C19A230507.Q44 C19A230507.P744 C19A230507.Q744
  · exact C19A230507.key 790 1 99 690 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P99 C19A230507.Q99 C19A230507.P690 C19A230507.Q690
  · exact C19A230507.key 791 1 140 650 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P140 C19A230507.Q140 C19A230507.P650 C19A230507.Q650
  · exact C19A230507.key 792 1 20 771 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P771 C19A230507.Q771
  · exact C19A230507.key 793 1 21 771 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P771 C19A230507.Q771
  · exact C19A230507.key 794 2 21 771 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P21 C19A230507.Q21 C19A230507.P771 C19A230507.Q771
  · exact C19A230507.key 795 1 165 629 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P165 C19A230507.Q165 C19A230507.P629 C19A230507.Q629
  · exact C19A230507.key 796 2 165 629 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P165 C19A230507.Q165 C19A230507.P629 C19A230507.Q629
  · exact C19A230507.key 797 1 20 776 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P776 C19A230507.Q776
  · exact C19A230507.key 798 1 21 776 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P776 C19A230507.Q776
  · exact C19A230507.key 799 2 21 776 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P21 C19A230507.Q21 C19A230507.P776 C19A230507.Q776
  · exact C19A230507.key 800 6 165 629 (by decide) (by decide) (by decide) (by decide) C19A230507.P6 C19A230507.Q6 C19A230507.P165 C19A230507.Q165 C19A230507.P629 C19A230507.Q629
  · exact C19A230507.key 801 1 29 771 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P29 C19A230507.Q29 C19A230507.P771 C19A230507.Q771
  · exact C19A230507.key 802 1 30 771 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P30 C19A230507.Q30 C19A230507.P771 C19A230507.Q771
  · exact C19A230507.key 803 1 26 776 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P26 C19A230507.Q26 C19A230507.P776 C19A230507.Q776
  · exact C19A230507.key 804 1 249 554 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P249 C19A230507.Q249 C19A230507.P554 C19A230507.Q554
  · exact C19A230507.key 805 1 165 639 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P165 C19A230507.Q165 C19A230507.P639 C19A230507.Q639
  · exact C19A230507.key 806 1 1 804 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P804 C19A230507.Q804
  · exact C19A230507.key 807 1 2 804 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P804 C19A230507.Q804
  · exact C19A230507.key 808 1 96 711 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P96 C19A230507.Q96 C19A230507.P711 C19A230507.Q711
  · exact C19A230507.key 809 2 96 711 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P96 C19A230507.Q96 C19A230507.P711 C19A230507.Q711
  · exact C19A230507.key 810 1 5 804 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P804 C19A230507.Q804
  · exact C19A230507.key 811 1 6 804 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P804 C19A230507.Q804
  · exact C19A230507.key 812 1 35 776 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P35 C19A230507.Q35 C19A230507.P776 C19A230507.Q776
  · exact C19A230507.key 813 1 321 491 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P321 C19A230507.Q321 C19A230507.P491 C19A230507.Q491
  · exact C19A230507.key 814 1 9 804 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P804 C19A230507.Q804
  · exact C19A230507.key 815 1 260 554 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P260 C19A230507.Q260 C19A230507.P554 C19A230507.Q554
  · exact C19A230507.key 816 1 11 804 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P804 C19A230507.Q804
  · exact C19A230507.key 817 2 11 804 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P11 C19A230507.Q11 C19A230507.P804 C19A230507.Q804
  · exact C19A230507.key 818 1 221 596 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P221 C19A230507.Q221 C19A230507.P596 C19A230507.Q596
  · exact C19A230507.key 819 2 221 596 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P221 C19A230507.Q221 C19A230507.P596 C19A230507.Q596
  · exact C19A230507.key 820 5 11 804 (by decide) (by decide) (by decide) (by decide) C19A230507.P5 C19A230507.Q5 C19A230507.P11 C19A230507.Q11 C19A230507.P804 C19A230507.Q804
  · exact C19A230507.key 821 1 44 776 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P44 C19A230507.Q44 C19A230507.P776 C19A230507.Q776
  · exact C19A230507.key 822 1 221 600 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P221 C19A230507.Q221 C19A230507.P600 C19A230507.Q600
  · exact C19A230507.key 823 1 111 711 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P111 C19A230507.Q111 C19A230507.P711 C19A230507.Q711
  · exact C19A230507.key 824 2 111 711 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P111 C19A230507.Q111 C19A230507.P711 C19A230507.Q711
  · exact C19A230507.key 825 1 20 804 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P804 C19A230507.Q804
  · exact C19A230507.key 826 1 21 804 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P804 C19A230507.Q804
  · exact C19A230507.key 827 1 386 440 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P386 C19A230507.Q386 C19A230507.P440 C19A230507.Q440
  · exact C19A230507.key 828 1 231 596 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P231 C19A230507.Q231 C19A230507.P596 C19A230507.Q596
  · exact C19A230507.key 829 2 231 596 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P231 C19A230507.Q231 C19A230507.P596 C19A230507.Q596
  · exact C19A230507.key 830 5 21 804 (by decide) (by decide) (by decide) (by decide) C19A230507.P5 C19A230507.Q5 C19A230507.P21 C19A230507.Q21 C19A230507.P804 C19A230507.Q804
  · exact C19A230507.key 831 1 26 804 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P26 C19A230507.Q26 C19A230507.P804 C19A230507.Q804
  · exact C19A230507.key 832 1 120 711 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P120 C19A230507.Q120 C19A230507.P711 C19A230507.Q711
  · exact C19A230507.key 833 1 1 831 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P831 C19A230507.Q831
  · exact C19A230507.key 834 1 2 831 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P831 C19A230507.Q831
  · exact C19A230507.key 835 1 30 804 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P30 C19A230507.Q30 C19A230507.P804 C19A230507.Q804
  · exact C19A230507.key 836 1 1 834 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P834 C19A230507.Q834
  · exact C19A230507.key 837 1 2 834 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P834 C19A230507.Q834
  · exact C19A230507.key 838 1 6 831 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P831 C19A230507.Q831
  · exact C19A230507.key 839 2 6 831 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P6 C19A230507.Q6 C19A230507.P831 C19A230507.Q831
  · exact C19A230507.key 840 1 5 834 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P834 C19A230507.Q834
  · exact C19A230507.key 841 1 6 834 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P834 C19A230507.Q834
  · exact C19A230507.key 842 1 191 650 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P191 C19A230507.Q191 C19A230507.P650 C19A230507.Q650
  · exact C19A230507.key 843 1 11 831 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P831 C19A230507.Q831
  · exact C19A230507.key 844 1 9 834 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P834 C19A230507.Q834
  · exact C19A230507.key 845 1 299 545 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P299 C19A230507.Q299 C19A230507.P545 C19A230507.Q545
  · exact C19A230507.key 846 1 11 834 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P834 C19A230507.Q834
  · exact C19A230507.key 847 2 11 834 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P11 C19A230507.Q11 C19A230507.P834 C19A230507.Q834
  · exact C19A230507.key 848 1 1 846 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P846 C19A230507.Q846
  · exact C19A230507.key 849 1 2 846 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P846 C19A230507.Q846
  · exact C19A230507.key 850 1 249 600 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P249 C19A230507.Q249 C19A230507.P600 C19A230507.Q600
  · exact C19A230507.key 851 1 221 629 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P221 C19A230507.Q221 C19A230507.P629 C19A230507.Q629
  · exact C19A230507.key 852 1 5 846 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P846 C19A230507.Q846
  · exact C19A230507.key 853 1 6 846 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P846 C19A230507.Q846
  · exact C19A230507.key 854 1 299 554 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P299 C19A230507.Q299 C19A230507.P554 C19A230507.Q554
  · exact C19A230507.key 855 1 20 834 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P834 C19A230507.Q834
  · exact C19A230507.key 856 1 9 846 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P846 C19A230507.Q846
  · exact C19A230507.key 857 1 260 596 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P260 C19A230507.Q260 C19A230507.P596 C19A230507.Q596
  · exact C19A230507.key 858 1 11 846 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P846 C19A230507.Q846
  · exact C19A230507.key 859 2 11 846 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P11 C19A230507.Q11 C19A230507.P846 C19A230507.Q846
  · exact C19A230507.key 860 5 9 846 (by decide) (by decide) (by decide) (by decide) C19A230507.P5 C19A230507.Q5 C19A230507.P9 C19A230507.Q9 C19A230507.P846 C19A230507.Q846
  · exact C19A230507.key 861 1 26 834 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P26 C19A230507.Q26 C19A230507.P834 C19A230507.Q834
  · exact C19A230507.key 862 1 30 831 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P30 C19A230507.Q30 C19A230507.P831 C19A230507.Q831
  · exact C19A230507.key 863 1 86 776 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P86 C19A230507.Q86 C19A230507.P776 C19A230507.Q776
  · exact C19A230507.key 864 1 29 834 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P29 C19A230507.Q29 C19A230507.P834 C19A230507.Q834
  · exact C19A230507.key 865 1 30 834 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P30 C19A230507.Q30 C19A230507.P834 C19A230507.Q834
  · exact C19A230507.key 866 1 221 644 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P221 C19A230507.Q221 C19A230507.P644 C19A230507.Q644
  · exact C19A230507.key 867 1 20 846 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P846 C19A230507.Q846
  · exact C19A230507.key 868 1 21 846 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P846 C19A230507.Q846
  · exact C19A230507.key 869 2 21 846 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P21 C19A230507.Q21 C19A230507.P846 C19A230507.Q846
  · exact C19A230507.key 870 1 35 834 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P35 C19A230507.Q35 C19A230507.P834 C19A230507.Q834
  · exact C19A230507.key 871 1 99 771 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P99 C19A230507.Q99 C19A230507.P771 C19A230507.Q771
  · exact C19A230507.key 872 1 95 776 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P95 C19A230507.Q95 C19A230507.P776 C19A230507.Q776
  · exact C19A230507.key 873 1 26 846 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P26 C19A230507.Q26 C19A230507.P846 C19A230507.Q846
  · exact C19A230507.key 874 2 26 846 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P26 C19A230507.Q26 C19A230507.P846 C19A230507.Q846
  · exact C19A230507.key 875 5 99 771 (by decide) (by decide) (by decide) (by decide) C19A230507.P5 C19A230507.Q5 C19A230507.P99 C19A230507.Q99 C19A230507.P771 C19A230507.Q771
  · exact C19A230507.key 876 1 29 846 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P29 C19A230507.Q29 C19A230507.P846 C19A230507.Q846
  · exact C19A230507.key 877 1 30 846 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P30 C19A230507.Q30 C19A230507.P846 C19A230507.Q846
  · exact C19A230507.key 878 1 386 491 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P386 C19A230507.Q386 C19A230507.P491 C19A230507.Q491
  · exact C19A230507.key 879 1 44 834 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P44 C19A230507.Q44 C19A230507.P834 C19A230507.Q834
  · exact C19A230507.key 880 1 165 714 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P165 C19A230507.Q165 C19A230507.P714 C19A230507.Q714
  · exact C19A230507.key 881 1 440 440 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P440 C19A230507.Q440 C19A230507.P440 C19A230507.Q440
  · exact C19A230507.key 882 1 35 846 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P35 C19A230507.Q35 C19A230507.P846 C19A230507.Q846
  · exact C19A230507.key 883 1 111 771 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P111 C19A230507.Q111 C19A230507.P771 C19A230507.Q771
  · exact C19A230507.key 884 2 111 771 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P111 C19A230507.Q111 C19A230507.P771 C19A230507.Q771
  · exact C19A230507.key 885 1 140 744 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P140 C19A230507.Q140 C19A230507.P744 C19A230507.Q744
  · exact C19A230507.key 886 2 140 744 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P140 C19A230507.Q140 C19A230507.P744 C19A230507.Q744
  · exact C19A230507.key 887 1 380 506 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P380 C19A230507.Q380 C19A230507.P506 C19A230507.Q506
  · exact C19A230507.key 888 1 111 776 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P111 C19A230507.Q111 C19A230507.P776 C19A230507.Q776
  · exact C19A230507.key 889 1 249 639 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P249 C19A230507.Q249 C19A230507.P639 C19A230507.Q639
  · exact C19A230507.key 890 1 260 629 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P260 C19A230507.Q260 C19A230507.P629 C19A230507.Q629
  · exact C19A230507.key 891 1 44 846 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P44 C19A230507.Q44 C19A230507.P846 C19A230507.Q846
  · exact C19A230507.key 892 1 120 771 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P120 C19A230507.Q120 C19A230507.P771 C19A230507.Q771
  · exact C19A230507.key 893 1 386 506 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P386 C19A230507.Q386 C19A230507.P506 C19A230507.Q506
  · exact C19A230507.key 894 1 249 644 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P249 C19A230507.Q249 C19A230507.P644 C19A230507.Q644
  · exact C19A230507.key 895 1 204 690 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P204 C19A230507.Q204 C19A230507.P690 C19A230507.Q690
  · exact C19A230507.key 896 1 299 596 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P299 C19A230507.Q299 C19A230507.P596 C19A230507.Q596
  · exact C19A230507.key 897 1 120 776 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P120 C19A230507.Q120 C19A230507.P776 C19A230507.Q776
  · exact C19A230507.key 898 1 186 711 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P186 C19A230507.Q186 C19A230507.P711 C19A230507.Q711
  · exact C19A230507.key 899 2 186 711 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P186 C19A230507.Q186 C19A230507.P711 C19A230507.Q711
  · exact C19A230507.key 900 1 95 804 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P95 C19A230507.Q95 C19A230507.P804 C19A230507.Q804
  · exact C19A230507.key 901 1 96 804 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P96 C19A230507.Q96 C19A230507.P804 C19A230507.Q804
  · exact C19A230507.key 902 1 386 515 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P386 C19A230507.Q386 C19A230507.P515 C19A230507.Q515
  · exact C19A230507.key 903 1 191 711 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P191 C19A230507.Q191 C19A230507.P711 C19A230507.Q711
  · exact C19A230507.key 904 1 99 804 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P99 C19A230507.Q99 C19A230507.P804 C19A230507.Q804
  · exact C19A230507.key 905 1 260 644 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P260 C19A230507.Q260 C19A230507.P644 C19A230507.Q644
  · exact C19A230507.key 906 1 134 771 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P134 C19A230507.Q134 C19A230507.P771 C19A230507.Q771
  · exact C19A230507.key 907 2 134 771 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P134 C19A230507.Q134 C19A230507.P771 C19A230507.Q771
  · exact C19A230507.key 908 5 99 804 (by decide) (by decide) (by decide) (by decide) C19A230507.P5 C19A230507.Q5 C19A230507.P99 C19A230507.Q99 C19A230507.P804 C19A230507.Q804
  · exact C19A230507.key 909 1 354 554 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P354 C19A230507.Q354 C19A230507.P554 C19A230507.Q554
  · exact C19A230507.key 910 1 165 744 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P165 C19A230507.Q165 C19A230507.P744 C19A230507.Q744
  · exact C19A230507.key 911 1 134 776 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P134 C19A230507.Q134 C19A230507.P776 C19A230507.Q776
  · exact C19A230507.key 912 1 140 771 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P140 C19A230507.Q140 C19A230507.P771 C19A230507.Q771
  · exact C19A230507.key 913 2 140 771 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P140 C19A230507.Q140 C19A230507.P771 C19A230507.Q771
  · exact C19A230507.key 914 5 165 744 (by decide) (by decide) (by decide) (by decide) C19A230507.P5 C19A230507.Q5 C19A230507.P165 C19A230507.Q165 C19A230507.P744 C19A230507.Q744
  · exact C19A230507.key 915 5 134 776 (by decide) (by decide) (by decide) (by decide) C19A230507.P5 C19A230507.Q5 C19A230507.P134 C19A230507.Q134 C19A230507.P776 C19A230507.Q776
  · exact C19A230507.key 916 1 111 804 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P111 C19A230507.Q111 C19A230507.P804 C19A230507.Q804
  · exact C19A230507.key 917 1 1 915 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P915 C19A230507.Q915
  · exact C19A230507.key 918 1 2 915 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P915 C19A230507.Q915
  · exact C19A230507.key 919 1 204 714 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P204 C19A230507.Q204 C19A230507.P714 C19A230507.Q714
  · exact C19A230507.key 920 2 204 714 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P204 C19A230507.Q204 C19A230507.P714 C19A230507.Q714
  · exact C19A230507.key 921 1 5 915 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P915 C19A230507.Q915
  · exact C19A230507.key 922 1 6 915 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P915 C19A230507.Q915
  · exact C19A230507.key 923 1 431 491 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P431 C19A230507.Q431 C19A230507.P491 C19A230507.Q491
  · exact C19A230507.key 924 2 431 491 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P431 C19A230507.Q431 C19A230507.P491 C19A230507.Q491
  · exact C19A230507.key 925 1 9 915 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P915 C19A230507.Q915
  · exact C19A230507.key 926 1 380 545 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P380 C19A230507.Q380 C19A230507.P545 C19A230507.Q545
  · exact C19A230507.key 927 1 11 915 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P915 C19A230507.Q915
  · exact C19A230507.key 928 1 96 831 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P96 C19A230507.Q96 C19A230507.P831 C19A230507.Q831
  · exact C19A230507.key 929 1 299 629 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P299 C19A230507.Q299 C19A230507.P629 C19A230507.Q629
  · exact C19A230507.key 930 1 95 834 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P95 C19A230507.Q95 C19A230507.P834 C19A230507.Q834
  · exact C19A230507.key 931 1 96 834 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P96 C19A230507.Q96 C19A230507.P834 C19A230507.Q834
  · exact C19A230507.key 932 1 380 551 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P380 C19A230507.Q380 C19A230507.P551 C19A230507.Q551
  · exact C19A230507.key 933 1 86 846 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P86 C19A230507.Q86 C19A230507.P846 C19A230507.Q846
  · exact C19A230507.key 934 1 99 834 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P99 C19A230507.Q99 C19A230507.P834 C19A230507.Q834
  · exact C19A230507.key 935 1 380 554 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P380 C19A230507.Q380 C19A230507.P554 C19A230507.Q554
  · exact C19A230507.key 936 1 20 915 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P915 C19A230507.Q915
  · exact C19A230507.key 937 1 21 915 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P915 C19A230507.Q915
  · exact C19A230507.key 938 1 1 936 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P936 C19A230507.Q936
  · exact C19A230507.key 939 1 2 936 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P936 C19A230507.Q936
  · exact C19A230507.key 940 1 249 690 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P249 C19A230507.Q249 C19A230507.P690 C19A230507.Q690
  · exact C19A230507.key 941 1 386 554 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P386 C19A230507.Q386 C19A230507.P554 C19A230507.Q554
  · exact C19A230507.key 942 1 5 936 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P936 C19A230507.Q936
  · exact C19A230507.key 943 1 6 936 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P936 C19A230507.Q936
  · exact C19A230507.key 944 1 299 644 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P299 C19A230507.Q299 C19A230507.P644 C19A230507.Q644
  · exact C19A230507.key 945 1 29 915 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P29 C19A230507.Q29 C19A230507.P915 C19A230507.Q915
  · exact C19A230507.key 946 1 1 944 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P944 C19A230507.Q944
  · exact C19A230507.key 947 1 2 944 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P944 C19A230507.Q944
  · exact C19A230507.key 948 1 11 936 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P936 C19A230507.Q936
  · exact C19A230507.key 949 1 204 744 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P204 C19A230507.Q204 C19A230507.P744 C19A230507.Q744
  · exact C19A230507.key 950 1 5 944 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P944 C19A230507.Q944
  · exact C19A230507.key 951 1 6 944 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P944 C19A230507.Q944
  · exact C19A230507.key 952 1 120 831 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P120 C19A230507.Q120 C19A230507.P831 C19A230507.Q831
  · exact C19A230507.key 953 2 120 831 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P120 C19A230507.Q120 C19A230507.P831 C19A230507.Q831
  · exact C19A230507.key 954 1 9 944 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P944 C19A230507.Q944
  · exact C19A230507.key 955 1 120 834 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P120 C19A230507.Q120 C19A230507.P834 C19A230507.Q834
  · exact C19A230507.key 956 1 11 944 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P944 C19A230507.Q944
  · exact C19A230507.key 957 1 20 936 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P936 C19A230507.Q936
  · exact C19A230507.key 958 1 1 956 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P956 C19A230507.Q956
  · exact C19A230507.key 959 1 2 956 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P956 C19A230507.Q956
  · exact C19A230507.key 960 1 44 915 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P44 C19A230507.Q44 C19A230507.P915 C19A230507.Q915
  · exact C19A230507.key 961 1 249 711 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P249 C19A230507.Q249 C19A230507.P711 C19A230507.Q711
  · exact C19A230507.key 962 1 5 956 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P956 C19A230507.Q956
  · exact C19A230507.key 963 1 6 956 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P956 C19A230507.Q956
  · exact C19A230507.key 964 1 249 714 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P249 C19A230507.Q249 C19A230507.P714 C19A230507.Q714
  · exact C19A230507.key 965 1 20 944 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P944 C19A230507.Q944
  · exact C19A230507.key 966 1 9 956 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P956 C19A230507.Q956
  · exact C19A230507.key 967 1 30 936 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P30 C19A230507.Q30 C19A230507.P936 C19A230507.Q936
  · exact C19A230507.key 968 1 11 956 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P956 C19A230507.Q956
  · exact C19A230507.key 969 1 134 834 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P134 C19A230507.Q134 C19A230507.P834 C19A230507.Q834
  · exact C19A230507.key 970 1 165 804 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P165 C19A230507.Q165 C19A230507.P804 C19A230507.Q804
  · exact C19A230507.key 971 1 26 944 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P26 C19A230507.Q26 C19A230507.P944 C19A230507.Q944
  · exact C19A230507.key 972 1 35 936 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P35 C19A230507.Q35 C19A230507.P936 C19A230507.Q936
  · exact C19A230507.key 973 2 35 936 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P35 C19A230507.Q35 C19A230507.P936 C19A230507.Q936
  · exact C19A230507.key 974 1 29 944 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P29 C19A230507.Q29 C19A230507.P944 C19A230507.Q944
  · exact C19A230507.key 975 1 30 944 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P30 C19A230507.Q30 C19A230507.P944 C19A230507.Q944
  · exact C19A230507.key 976 1 1 974 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P974 C19A230507.Q974
  · exact C19A230507.key 977 1 2 974 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P974 C19A230507.Q974
  · exact C19A230507.key 978 1 21 956 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P956 C19A230507.Q956
  · exact C19A230507.key 979 2 21 956 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P21 C19A230507.Q21 C19A230507.P956 C19A230507.Q956
  · exact C19A230507.key 980 1 5 974 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P974 C19A230507.Q974
  · exact C19A230507.key 981 1 6 974 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P974 C19A230507.Q974
  · exact C19A230507.key 982 2 6 974 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P6 C19A230507.Q6 C19A230507.P974 C19A230507.Q974
  · exact C19A230507.key 983 1 26 956 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P26 C19A230507.Q26 C19A230507.P956 C19A230507.Q956
  · exact C19A230507.key 984 1 9 974 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P974 C19A230507.Q974
  · exact C19A230507.key 985 1 384 600 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P384 C19A230507.Q384 C19A230507.P600 C19A230507.Q600
  · exact C19A230507.key 986 1 11 974 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P974 C19A230507.Q974
  · exact C19A230507.key 987 1 30 956 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P30 C19A230507.Q30 C19A230507.P956 C19A230507.Q956
  · exact C19A230507.key 988 2 30 956 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P30 C19A230507.Q30 C19A230507.P956 C19A230507.Q956
  · exact C19A230507.key 989 1 44 944 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P44 C19A230507.Q44 C19A230507.P944 C19A230507.Q944
  · exact C19A230507.key 990 1 299 690 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P299 C19A230507.Q299 C19A230507.P690 C19A230507.Q690
  · exact C19A230507.key 991 1 186 804 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P186 C19A230507.Q186 C19A230507.P804 C19A230507.Q804
  · exact C19A230507.key 992 1 35 956 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P35 C19A230507.Q35 C19A230507.P956 C19A230507.Q956
  · exact C19A230507.key 993 1 221 771 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P221 C19A230507.Q221 C19A230507.P771 C19A230507.Q771
  · exact C19A230507.key 994 1 249 744 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P249 C19A230507.Q249 C19A230507.P744 C19A230507.Q744
  · exact C19A230507.key 995 1 20 974 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P974 C19A230507.Q974
  · exact C19A230507.key 996 1 21 974 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P974 C19A230507.Q974
  · exact C19A230507.key 997 1 165 831 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P165 C19A230507.Q165 C19A230507.P831 C19A230507.Q831
  · exact C19A230507.key 998 1 221 776 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P221 C19A230507.Q221 C19A230507.P776 C19A230507.Q776
  · exact C19A230507.key 999 1 354 644 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P354 C19A230507.Q354 C19A230507.P644 C19A230507.Q644
  · exact C19A230507.key 1000 1 165 834 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P165 C19A230507.Q165 C19A230507.P834 C19A230507.Q834
  · exact C19A230507.key 1001 1 26 974 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P26 C19A230507.Q26 C19A230507.P974 C19A230507.Q974
  · exact C19A230507.key 1002 1 86 915 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P86 C19A230507.Q86 C19A230507.P915 C19A230507.Q915
  · exact C19A230507.key 1003 1 231 771 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P231 C19A230507.Q231 C19A230507.P771 C19A230507.Q771
  · exact C19A230507.key 1004 1 29 974 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P29 C19A230507.Q29 C19A230507.P974 C19A230507.Q974
  · exact C19A230507.key 1005 1 30 974 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P30 C19A230507.Q30 C19A230507.P974 C19A230507.Q974
  · exact C19A230507.key 1006 2 30 974 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P30 C19A230507.Q30 C19A230507.P974 C19A230507.Q974
  · exact C19A230507.key 1007 1 455 551 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P455 C19A230507.Q455 C19A230507.P551 C19A230507.Q551
  · exact C19A230507.key 1008 1 231 776 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P231 C19A230507.Q231 C19A230507.P776 C19A230507.Q776
  · exact C19A230507.key 1009 1 204 804 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P204 C19A230507.Q204 C19A230507.P804 C19A230507.Q804
  · exact C19A230507.key 1010 1 35 974 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P35 C19A230507.Q35 C19A230507.P974 C19A230507.Q974
  · exact C19A230507.key 1011 1 95 915 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P95 C19A230507.Q95 C19A230507.P915 C19A230507.Q915
  · exact C19A230507.key 1012 1 96 915 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P96 C19A230507.Q96 C19A230507.P915 C19A230507.Q915
  · exact C19A230507.key 1013 1 506 506 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P506 C19A230507.Q506 C19A230507.P506 C19A230507.Q506
  · exact C19A230507.key 1014 1 299 714 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P299 C19A230507.Q299 C19A230507.P714 C19A230507.Q714
  · exact C19A230507.key 1015 1 99 915 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P99 C19A230507.Q99 C19A230507.P915 C19A230507.Q915
  · exact C19A230507.key 1016 1 386 629 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P386 C19A230507.Q386 C19A230507.P629 C19A230507.Q629
  · exact C19A230507.key 1017 2 386 629 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P386 C19A230507.Q386 C19A230507.P629 C19A230507.Q629
  · exact C19A230507.key 1018 1 186 831 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P186 C19A230507.Q186 C19A230507.P831 C19A230507.Q831
  · exact C19A230507.key 1019 1 44 974 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P44 C19A230507.Q44 C19A230507.P974 C19A230507.Q974
  · exact C19A230507.key 1020 1 375 644 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P375 C19A230507.Q375 C19A230507.P644 C19A230507.Q644
  · exact C19A230507.key 1021 1 1 1019 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P1019 C19A230507.Q1019
  · exact C19A230507.key 1022 1 2 1019 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P1019 C19A230507.Q1019
  · exact C19A230507.key 1023 1 86 936 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P86 C19A230507.Q86 C19A230507.P936 C19A230507.Q936
  · exact C19A230507.key 1024 1 384 639 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P384 C19A230507.Q384 C19A230507.P639 C19A230507.Q639
  · exact C19A230507.key 1025 1 5 1019 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P1019 C19A230507.Q1019
  · exact C19A230507.key 1026 1 6 1019 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P1019 C19A230507.Q1019
  · exact C19A230507.key 1027 1 111 915 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P111 C19A230507.Q111 C19A230507.P915 C19A230507.Q915
  · exact C19A230507.key 1028 1 431 596 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P431 C19A230507.Q431 C19A230507.P596 C19A230507.Q596
  · exact C19A230507.key 1029 1 9 1019 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P1019 C19A230507.Q1019
  · exact C19A230507.key 1030 2 9 1019 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P9 C19A230507.Q9 C19A230507.P1019 C19A230507.Q1019
  · exact C19A230507.key 1031 1 11 1019 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P1019 C19A230507.Q1019
  · exact C19A230507.key 1032 1 95 936 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P95 C19A230507.Q95 C19A230507.P936 C19A230507.Q936
  · exact C19A230507.key 1033 1 96 936 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P96 C19A230507.Q96 C19A230507.P936 C19A230507.Q936
  · exact C19A230507.key 1034 2 96 936 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P96 C19A230507.Q96 C19A230507.P936 C19A230507.Q936
  · exact C19A230507.key 1035 1 384 650 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P384 C19A230507.Q384 C19A230507.P650 C19A230507.Q650
  · exact C19A230507.key 1036 1 99 936 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P99 C19A230507.Q99 C19A230507.P936 C19A230507.Q936
  · exact C19A230507.key 1037 1 260 776 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P260 C19A230507.Q260 C19A230507.P776 C19A230507.Q776
  · exact C19A230507.key 1038 1 191 846 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P191 C19A230507.Q191 C19A230507.P846 C19A230507.Q846
  · exact C19A230507.key 1039 1 204 834 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P204 C19A230507.Q204 C19A230507.P834 C19A230507.Q834
  · exact C19A230507.key 1040 1 20 1019 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P1019 C19A230507.Q1019
  · exact C19A230507.key 1041 1 21 1019 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P1019 C19A230507.Q1019
  · exact C19A230507.key 1042 1 330 711 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P330 C19A230507.Q330 C19A230507.P711 C19A230507.Q711
  · exact C19A230507.key 1043 1 86 956 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P86 C19A230507.Q86 C19A230507.P956 C19A230507.Q956
  · exact C19A230507.key 1044 1 99 944 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P99 C19A230507.Q99 C19A230507.P944 C19A230507.Q944
  · exact C19A230507.key 1045 1 330 714 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P330 C19A230507.Q330 C19A230507.P714 C19A230507.Q714
  · exact C19A230507.key 1046 1 26 1019 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P26 C19A230507.Q26 C19A230507.P1019 C19A230507.Q1019
  · exact C19A230507.key 1047 2 26 1019 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P26 C19A230507.Q26 C19A230507.P1019 C19A230507.Q1019
  · exact C19A230507.key 1048 1 111 936 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P111 C19A230507.Q111 C19A230507.P936 C19A230507.Q936
  · exact C19A230507.key 1049 1 29 1019 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P29 C19A230507.Q29 C19A230507.P1019 C19A230507.Q1019
  · exact C19A230507.key 1050 1 30 1019 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P30 C19A230507.Q30 C19A230507.P1019 C19A230507.Q1019
  · exact C19A230507.key 1051 1 1 1049 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P1049 C19A230507.Q1049
  · exact C19A230507.key 1052 1 2 1049 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P1049 C19A230507.Q1049
  · exact C19A230507.key 1053 1 96 956 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P96 C19A230507.Q96 C19A230507.P956 C19A230507.Q956
  · exact C19A230507.key 1054 1 249 804 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P249 C19A230507.Q249 C19A230507.P804 C19A230507.Q804
  · exact C19A230507.key 1055 1 5 1049 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P1049 C19A230507.Q1049
  · exact C19A230507.key 1056 1 6 1049 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P1049 C19A230507.Q1049
  · exact C19A230507.key 1057 1 120 936 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P120 C19A230507.Q120 C19A230507.P936 C19A230507.Q936
  · exact C19A230507.key 1058 1 506 551 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P506 C19A230507.Q506 C19A230507.P551 C19A230507.Q551
  · exact C19A230507.key 1059 1 9 1049 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P1049 C19A230507.Q1049
  · exact C19A230507.key 1060 2 9 1049 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P9 C19A230507.Q9 C19A230507.P1049 C19A230507.Q1049
  · exact C19A230507.key 1061 1 11 1049 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P1049 C19A230507.Q1049
  · exact C19A230507.key 1062 2 11 1049 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P11 C19A230507.Q11 C19A230507.P1049 C19A230507.Q1049
  · exact C19A230507.key 1063 1 231 831 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P231 C19A230507.Q231 C19A230507.P831 C19A230507.Q831
  · exact C19A230507.key 1064 1 44 1019 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P44 C19A230507.Q44 C19A230507.P1019 C19A230507.Q1019
  · exact C19A230507.key 1065 1 120 944 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P120 C19A230507.Q120 C19A230507.P944 C19A230507.Q944
  · exact C19A230507.key 1066 1 1 1064 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P1064 C19A230507.Q1064
  · exact C19A230507.key 1067 1 1 1065 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P1065 C19A230507.Q1065
  · exact C19A230507.key 1068 1 2 1065 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P1065 C19A230507.Q1065
  · exact C19A230507.key 1069 1 354 714 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P354 C19A230507.Q354 C19A230507.P714 C19A230507.Q714
  · exact C19A230507.key 1070 1 5 1064 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P1064 C19A230507.Q1064
  · exact C19A230507.key 1071 1 5 1065 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P1065 C19A230507.Q1065
  · exact C19A230507.key 1072 1 6 1065 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P1065 C19A230507.Q1065
  · exact C19A230507.key 1073 2 6 1065 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P6 C19A230507.Q6 C19A230507.P1065 C19A230507.Q1065
  · exact C19A230507.key 1074 1 9 1064 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P1064 C19A230507.Q1064
  · exact C19A230507.key 1075 1 9 1065 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P1065 C19A230507.Q1065
  · exact C19A230507.key 1076 1 11 1064 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P1064 C19A230507.Q1064
  · exact C19A230507.key 1077 1 11 1065 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P1065 C19A230507.Q1065
  · exact C19A230507.key 1078 1 231 846 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P231 C19A230507.Q231 C19A230507.P846 C19A230507.Q846
  · exact C19A230507.key 1079 1 29 1049 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P29 C19A230507.Q29 C19A230507.P1049 C19A230507.Q1049
  · exact C19A230507.key 1080 1 30 1049 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P30 C19A230507.Q30 C19A230507.P1049 C19A230507.Q1049
  · exact C19A230507.key 1081 1 165 915 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P165 C19A230507.Q165 C19A230507.P915 C19A230507.Q915
  · exact C19A230507.key 1082 1 1 1080 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P1080 C19A230507.Q1080
  · exact C19A230507.key 1083 1 2 1080 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P1080 C19A230507.Q1080
  · exact C19A230507.key 1084 1 249 834 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P249 C19A230507.Q249 C19A230507.P834 C19A230507.Q834
  · exact C19A230507.key 1085 1 20 1064 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P1064 C19A230507.Q1064
  · exact C19A230507.key 1086 1 5 1080 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P1080 C19A230507.Q1080
  · exact C19A230507.key 1087 1 6 1080 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P1080 C19A230507.Q1080
  · exact C19A230507.key 1088 1 491 596 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P491 C19A230507.Q491 C19A230507.P596 C19A230507.Q596
  · exact C19A230507.key 1089 2 491 596 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P491 C19A230507.Q491 C19A230507.P596 C19A230507.Q596
  · exact C19A230507.key 1090 1 9 1080 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P1080 C19A230507.Q1080
  · exact C19A230507.key 1091 1 26 1064 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P26 C19A230507.Q26 C19A230507.P1064 C19A230507.Q1064
  · exact C19A230507.key 1092 1 11 1080 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P1080 C19A230507.Q1080
  · exact C19A230507.key 1093 1 321 771 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P321 C19A230507.Q321 C19A230507.P771 C19A230507.Q771
  · exact C19A230507.key 1094 1 29 1064 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P29 C19A230507.Q29 C19A230507.P1064 C19A230507.Q1064
  · exact C19A230507.key 1095 1 29 1065 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P29 C19A230507.Q29 C19A230507.P1065 C19A230507.Q1065
  · exact C19A230507.key 1096 1 30 1065 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P30 C19A230507.Q30 C19A230507.P1065 C19A230507.Q1065
  · exact C19A230507.key 1097 1 140 956 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P140 C19A230507.Q140 C19A230507.P956 C19A230507.Q956
  · exact C19A230507.key 1098 1 321 776 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P321 C19A230507.Q321 C19A230507.P776 C19A230507.Q776
  · exact C19A230507.key 1099 1 354 744 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P354 C19A230507.Q354 C19A230507.P744 C19A230507.Q744
  · exact C19A230507.key 1100 1 35 1064 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P35 C19A230507.Q35 C19A230507.P1064 C19A230507.Q1064
  · exact C19A230507.key 1101 1 20 1080 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P1080 C19A230507.Q1080
  · exact C19A230507.key 1102 1 21 1080 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P1080 C19A230507.Q1080
  · exact C19A230507.key 1103 1 506 596 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P506 C19A230507.Q506 C19A230507.P596 C19A230507.Q596
  · exact C19A230507.key 1104 1 299 804 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P299 C19A230507.Q299 C19A230507.P804 C19A230507.Q804
  · exact C19A230507.key 1105 2 299 804 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P299 C19A230507.Q299 C19A230507.P804 C19A230507.Q804
  · exact C19A230507.key 1106 1 86 1019 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P86 C19A230507.Q86 C19A230507.P1019 C19A230507.Q1019
  · exact C19A230507.key 1107 1 26 1080 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P26 C19A230507.Q26 C19A230507.P1080 C19A230507.Q1080
  · exact C19A230507.key 1108 2 26 1080 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P26 C19A230507.Q26 C19A230507.P1080 C19A230507.Q1080
  · exact C19A230507.key 1109 1 44 1064 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P44 C19A230507.Q44 C19A230507.P1064 C19A230507.Q1064
  · exact C19A230507.key 1110 1 29 1080 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P29 C19A230507.Q29 C19A230507.P1080 C19A230507.Q1080
  · exact C19A230507.key 1111 1 30 1080 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P30 C19A230507.Q30 C19A230507.P1080 C19A230507.Q1080
  · exact C19A230507.key 1112 1 515 596 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P515 C19A230507.Q515 C19A230507.P596 C19A230507.Q596
  · exact C19A230507.key 1113 2 515 596 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P515 C19A230507.Q515 C19A230507.P596 C19A230507.Q596
  · exact C19A230507.key 1114 5 29 1080 (by decide) (by decide) (by decide) (by decide) C19A230507.P5 C19A230507.Q5 C19A230507.P29 C19A230507.Q29 C19A230507.P1080 C19A230507.Q1080
  · exact C19A230507.key 1115 1 95 1019 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P95 C19A230507.Q95 C19A230507.P1019 C19A230507.Q1019
  · exact C19A230507.key 1116 1 35 1080 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P35 C19A230507.Q35 C19A230507.P1080 C19A230507.Q1080
  · exact C19A230507.key 1117 2 35 1080 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P35 C19A230507.Q35 C19A230507.P1080 C19A230507.Q1080
  · exact C19A230507.key 1118 9 29 1080 (by decide) (by decide) (by decide) (by decide) C19A230507.P9 C19A230507.Q9 C19A230507.P29 C19A230507.Q29 C19A230507.P1080 C19A230507.Q1080
  · exact C19A230507.key 1119 1 99 1019 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P99 C19A230507.Q99 C19A230507.P1019 C19A230507.Q1019
  · exact C19A230507.key 1120 1 204 915 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P204 C19A230507.Q204 C19A230507.P915 C19A230507.Q915
  · exact C19A230507.key 1121 1 491 629 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P491 C19A230507.Q491 C19A230507.P629 C19A230507.Q629
  · exact C19A230507.key 1122 1 165 956 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P165 C19A230507.Q165 C19A230507.P956 C19A230507.Q956
  · exact C19A230507.key 1123 1 1 1121 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P1121 C19A230507.Q1121
  · exact C19A230507.key 1124 1 2 1121 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P1121 C19A230507.Q1121
  · exact C19A230507.key 1125 1 44 1080 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P44 C19A230507.Q44 C19A230507.P1080 C19A230507.Q1080
  · exact C19A230507.key 1126 1 321 804 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P321 C19A230507.Q321 C19A230507.P804 C19A230507.Q804
  · exact C19A230507.key 1127 1 5 1121 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P1121 C19A230507.Q1121
  · exact C19A230507.key 1128 1 6 1121 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P1121 C19A230507.Q1121
  · exact C19A230507.key 1129 1 384 744 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P384 C19A230507.Q384 C19A230507.P744 C19A230507.Q744
  · exact C19A230507.key 1130 1 485 644 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P485 C19A230507.Q485 C19A230507.P644 C19A230507.Q644
  · exact C19A230507.key 1131 1 9 1121 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P1121 C19A230507.Q1121
  · exact C19A230507.key 1132 2 9 1121 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P9 C19A230507.Q9 C19A230507.P1121 C19A230507.Q1121
  · exact C19A230507.key 1133 1 11 1121 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P1121 C19A230507.Q1121
  · exact C19A230507.key 1134 1 299 834 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P299 C19A230507.Q299 C19A230507.P834 C19A230507.Q834
  · exact C19A230507.key 1135 1 330 804 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P330 C19A230507.Q330 C19A230507.P804 C19A230507.Q804
  · exact C19A230507.key 1136 1 1 1134 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P1134 C19A230507.Q1134
  · exact C19A230507.key 1137 1 2 1134 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P1134 C19A230507.Q1134
  · exact C19A230507.key 1138 2 2 1134 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P2 C19A230507.Q2 C19A230507.P1134 C19A230507.Q1134
  · exact C19A230507.key 1139 5 330 804 (by decide) (by decide) (by decide) (by decide) C19A230507.P5 C19A230507.Q5 C19A230507.P330 C19A230507.Q330 C19A230507.P804 C19A230507.Q804
  · exact C19A230507.key 1140 1 5 1134 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P5 C19A230507.Q5 C19A230507.P1134 C19A230507.Q1134
  · exact C19A230507.key 1141 1 6 1134 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P6 C19A230507.Q6 C19A230507.P1134 C19A230507.Q1134
  · exact C19A230507.key 1142 1 20 1121 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P1121 C19A230507.Q1121
  · exact C19A230507.key 1143 1 21 1121 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P1121 C19A230507.Q1121
  · exact C19A230507.key 1144 1 9 1134 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P9 C19A230507.Q9 C19A230507.P1134 C19A230507.Q1134
  · exact C19A230507.key 1145 1 95 1049 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P95 C19A230507.Q95 C19A230507.P1049 C19A230507.Q1049
  · exact C19A230507.key 1146 1 11 1134 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P11 C19A230507.Q11 C19A230507.P1134 C19A230507.Q1134
  · exact C19A230507.key 1147 1 231 915 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P231 C19A230507.Q231 C19A230507.P915 C19A230507.Q915
  · exact C19A230507.key 1148 1 26 1121 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P26 C19A230507.Q26 C19A230507.P1121 C19A230507.Q1121
  · exact C19A230507.key 1149 1 99 1049 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P99 C19A230507.Q99 C19A230507.P1049 C19A230507.Q1049
  · exact C19A230507.key 1150 2 99 1049 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P99 C19A230507.Q99 C19A230507.P1049 C19A230507.Q1049
  · exact C19A230507.key 1151 1 29 1121 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P29 C19A230507.Q29 C19A230507.P1121 C19A230507.Q1121
  · exact C19A230507.key 1152 1 30 1121 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P30 C19A230507.Q30 C19A230507.P1121 C19A230507.Q1121
  · exact C19A230507.key 1153 1 321 831 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P321 C19A230507.Q321 C19A230507.P831 C19A230507.Q831
  · exact C19A230507.key 1154 1 134 1019 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P134 C19A230507.Q134 C19A230507.P1019 C19A230507.Q1019
  · exact C19A230507.key 1155 1 20 1134 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P20 C19A230507.Q20 C19A230507.P1134 C19A230507.Q1134
  · exact C19A230507.key 1156 1 21 1134 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P21 C19A230507.Q21 C19A230507.P1134 C19A230507.Q1134
  · exact C19A230507.key 1157 1 35 1121 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P35 C19A230507.Q35 C19A230507.P1121 C19A230507.Q1121
  · exact C19A230507.key 1158 1 221 936 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P221 C19A230507.Q221 C19A230507.P936 C19A230507.Q936
  · exact C19A230507.key 1159 1 354 804 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P354 C19A230507.Q354 C19A230507.P804 C19A230507.Q804
  · exact C19A230507.key 1160 1 95 1064 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P95 C19A230507.Q95 C19A230507.P1064 C19A230507.Q1064
  · exact C19A230507.key 1161 1 26 1134 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P26 C19A230507.Q26 C19A230507.P1134 C19A230507.Q1134
  · exact C19A230507.key 1162 1 96 1065 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P96 C19A230507.Q96 C19A230507.P1065 C19A230507.Q1065
  · exact C19A230507.key 1163 1 386 776 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P386 C19A230507.Q386 C19A230507.P776 C19A230507.Q776
  · exact C19A230507.key 1164 1 29 1134 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P29 C19A230507.Q29 C19A230507.P1134 C19A230507.Q1134
  · exact C19A230507.key 1165 1 30 1134 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P30 C19A230507.Q30 C19A230507.P1134 C19A230507.Q1134
  · exact C19A230507.key 1166 1 44 1121 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P44 C19A230507.Q44 C19A230507.P1121 C19A230507.Q1121
  · exact C19A230507.key 1167 1 86 1080 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P86 C19A230507.Q86 C19A230507.P1080 C19A230507.Q1080
  · exact C19A230507.key 1168 1 231 936 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P231 C19A230507.Q231 C19A230507.P936 C19A230507.Q936
  · exact C19A230507.key 1169 2 231 936 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P231 C19A230507.Q231 C19A230507.P936 C19A230507.Q936
  · exact C19A230507.key 1170 1 35 1134 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P35 C19A230507.Q35 C19A230507.P1134 C19A230507.Q1134
  · exact C19A230507.key 1171 2 35 1134 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P35 C19A230507.Q35 C19A230507.P1134 C19A230507.Q1134
  · exact C19A230507.key 1172 5 231 936 (by decide) (by decide) (by decide) (by decide) C19A230507.P5 C19A230507.Q5 C19A230507.P231 C19A230507.Q231 C19A230507.P936 C19A230507.Q936
  · exact C19A230507.key 1173 6 231 936 (by decide) (by decide) (by decide) (by decide) C19A230507.P6 C19A230507.Q6 C19A230507.P231 C19A230507.Q231 C19A230507.P936 C19A230507.Q936
  · exact C19A230507.key 1174 5 35 1134 (by decide) (by decide) (by decide) (by decide) C19A230507.P5 C19A230507.Q5 C19A230507.P35 C19A230507.Q35 C19A230507.P1134 C19A230507.Q1134
  · exact C19A230507.key 1175 1 545 629 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P545 C19A230507.Q545 C19A230507.P629 C19A230507.Q629
  · exact C19A230507.key 1176 1 95 1080 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P95 C19A230507.Q95 C19A230507.P1080 C19A230507.Q1080
  · exact C19A230507.key 1177 1 96 1080 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P96 C19A230507.Q96 C19A230507.P1080 C19A230507.Q1080
  · exact C19A230507.key 1178 1 221 956 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P221 C19A230507.Q221 C19A230507.P956 C19A230507.Q956
  · exact C19A230507.key 1179 1 44 1134 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P44 C19A230507.Q44 C19A230507.P1134 C19A230507.Q1134
  · exact C19A230507.key 1180 1 99 1080 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P99 C19A230507.Q99 C19A230507.P1080 C19A230507.Q1080
  · exact C19A230507.key 1181 1 551 629 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P551 C19A230507.Q551 C19A230507.P629 C19A230507.Q629
  · exact C19A230507.key 1182 1 491 690 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P491 C19A230507.Q491 C19A230507.P690 C19A230507.Q690
  · exact C19A230507.key 1183 2 491 690 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P491 C19A230507.Q491 C19A230507.P690 C19A230507.Q690
  · exact C19A230507.key 1184 1 134 1049 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P134 C19A230507.Q134 C19A230507.P1049 C19A230507.Q1049
  · exact C19A230507.key 1185 1 120 1064 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P120 C19A230507.Q120 C19A230507.P1064 C19A230507.Q1064
  · exact C19A230507.key 1186 1 120 1065 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P120 C19A230507.Q120 C19A230507.P1065 C19A230507.Q1065
  · exact C19A230507.key 1187 2 120 1065 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P120 C19A230507.Q120 C19A230507.P1065 C19A230507.Q1065
  · exact C19A230507.key 1188 1 231 956 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P231 C19A230507.Q231 C19A230507.P956 C19A230507.Q956
  · exact C19A230507.key 1189 1 354 834 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P354 C19A230507.Q354 C19A230507.P834 C19A230507.Q834
  · exact C19A230507.key 1190 1 140 1049 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P140 C19A230507.Q140 C19A230507.P1049 C19A230507.Q1049
  · exact C19A230507.key 1191 1 386 804 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P386 C19A230507.Q386 C19A230507.P804 C19A230507.Q804
  · exact C19A230507.key 1192 1 111 1080 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P111 C19A230507.Q111 C19A230507.P1080 C19A230507.Q1080
  · exact C19A230507.key 1193 1 596 596 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P596 C19A230507.Q596 C19A230507.P596 C19A230507.Q596
  · exact C19A230507.key 1194 1 249 944 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P249 C19A230507.Q249 C19A230507.P944 C19A230507.Q944
  · exact C19A230507.key 1195 2 249 944 (by decide) (by decide) (by decide) (by decide) C19A230507.P2 C19A230507.Q2 C19A230507.P249 C19A230507.Q249 C19A230507.P944 C19A230507.Q944
  · exact C19A230507.key 1196 1 221 974 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P221 C19A230507.Q221 C19A230507.P974 C19A230507.Q974
  · exact C19A230507.key 1197 1 260 936 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P260 C19A230507.Q260 C19A230507.P936 C19A230507.Q936
  · exact C19A230507.key 1198 1 1 1196 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P1 C19A230507.Q1 C19A230507.P1196 C19A230507.Q1196
  · exact C19A230507.key 1199 1 2 1196 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P2 C19A230507.Q2 C19A230507.P1196 C19A230507.Q1196
  · exact C19A230507.key 1200 1 134 1065 (by decide) (by decide) (by decide) (by decide) C19A230507.P1 C19A230507.Q1 C19A230507.P134 C19A230507.Q134 C19A230507.P1065 C19A230507.Q1065