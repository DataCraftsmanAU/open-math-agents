import OMAReductions.R_oeis_a240708_R1

/-!
# Step oeis-a240708.R1.H1: every `2n` with `3 <= n <= 300` is a sum of two A240699 terms

`IsA240699 p` says `p` is prime and at least one of `p +- 2`, `p +- 4`, `p +- 6` is prime. Each case carries the
smallest such `p` with `2n - p` also a term, and the kernel checks both memberships with `decide`, so no entry is
trusted. This is the Goldbach-type statement for the A240699 terms up to 600; the core (`n > 300`) stays on the
board.
-/

namespace C19A240708
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T3 : OMA.S_oeis_a240708.IsA240699 3 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T5 : OMA.S_oeis_a240708.IsA240699 5 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T7 : OMA.S_oeis_a240708.IsA240699 7 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T11 : OMA.S_oeis_a240708.IsA240699 11 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T13 : OMA.S_oeis_a240708.IsA240699 13 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T17 : OMA.S_oeis_a240708.IsA240699 17 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T19 : OMA.S_oeis_a240708.IsA240699 19 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T23 : OMA.S_oeis_a240708.IsA240699 23 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T29 : OMA.S_oeis_a240708.IsA240699 29 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T31 : OMA.S_oeis_a240708.IsA240699 31 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T37 : OMA.S_oeis_a240708.IsA240699 37 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T41 : OMA.S_oeis_a240708.IsA240699 41 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T43 : OMA.S_oeis_a240708.IsA240699 43 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T47 : OMA.S_oeis_a240708.IsA240699 47 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T53 : OMA.S_oeis_a240708.IsA240699 53 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T59 : OMA.S_oeis_a240708.IsA240699 59 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T61 : OMA.S_oeis_a240708.IsA240699 61 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T67 : OMA.S_oeis_a240708.IsA240699 67 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T71 : OMA.S_oeis_a240708.IsA240699 71 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T73 : OMA.S_oeis_a240708.IsA240699 73 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T79 : OMA.S_oeis_a240708.IsA240699 79 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T83 : OMA.S_oeis_a240708.IsA240699 83 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T89 : OMA.S_oeis_a240708.IsA240699 89 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T97 : OMA.S_oeis_a240708.IsA240699 97 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T101 : OMA.S_oeis_a240708.IsA240699 101 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T103 : OMA.S_oeis_a240708.IsA240699 103 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T107 : OMA.S_oeis_a240708.IsA240699 107 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T109 : OMA.S_oeis_a240708.IsA240699 109 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T113 : OMA.S_oeis_a240708.IsA240699 113 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T127 : OMA.S_oeis_a240708.IsA240699 127 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T131 : OMA.S_oeis_a240708.IsA240699 131 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T137 : OMA.S_oeis_a240708.IsA240699 137 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T139 : OMA.S_oeis_a240708.IsA240699 139 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T149 : OMA.S_oeis_a240708.IsA240699 149 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T151 : OMA.S_oeis_a240708.IsA240699 151 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T157 : OMA.S_oeis_a240708.IsA240699 157 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T163 : OMA.S_oeis_a240708.IsA240699 163 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T167 : OMA.S_oeis_a240708.IsA240699 167 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T173 : OMA.S_oeis_a240708.IsA240699 173 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T179 : OMA.S_oeis_a240708.IsA240699 179 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T181 : OMA.S_oeis_a240708.IsA240699 181 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T191 : OMA.S_oeis_a240708.IsA240699 191 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T193 : OMA.S_oeis_a240708.IsA240699 193 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T197 : OMA.S_oeis_a240708.IsA240699 197 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T199 : OMA.S_oeis_a240708.IsA240699 199 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T223 : OMA.S_oeis_a240708.IsA240699 223 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T227 : OMA.S_oeis_a240708.IsA240699 227 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T229 : OMA.S_oeis_a240708.IsA240699 229 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T233 : OMA.S_oeis_a240708.IsA240699 233 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T239 : OMA.S_oeis_a240708.IsA240699 239 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T241 : OMA.S_oeis_a240708.IsA240699 241 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T251 : OMA.S_oeis_a240708.IsA240699 251 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T257 : OMA.S_oeis_a240708.IsA240699 257 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T263 : OMA.S_oeis_a240708.IsA240699 263 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T269 : OMA.S_oeis_a240708.IsA240699 269 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T271 : OMA.S_oeis_a240708.IsA240699 271 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T277 : OMA.S_oeis_a240708.IsA240699 277 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T281 : OMA.S_oeis_a240708.IsA240699 281 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T283 : OMA.S_oeis_a240708.IsA240699 283 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T307 : OMA.S_oeis_a240708.IsA240699 307 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T311 : OMA.S_oeis_a240708.IsA240699 311 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T313 : OMA.S_oeis_a240708.IsA240699 313 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T317 : OMA.S_oeis_a240708.IsA240699 317 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T331 : OMA.S_oeis_a240708.IsA240699 331 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T337 : OMA.S_oeis_a240708.IsA240699 337 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T347 : OMA.S_oeis_a240708.IsA240699 347 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T349 : OMA.S_oeis_a240708.IsA240699 349 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T353 : OMA.S_oeis_a240708.IsA240699 353 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T359 : OMA.S_oeis_a240708.IsA240699 359 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T367 : OMA.S_oeis_a240708.IsA240699 367 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T373 : OMA.S_oeis_a240708.IsA240699 373 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T379 : OMA.S_oeis_a240708.IsA240699 379 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T383 : OMA.S_oeis_a240708.IsA240699 383 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T389 : OMA.S_oeis_a240708.IsA240699 389 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T397 : OMA.S_oeis_a240708.IsA240699 397 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T401 : OMA.S_oeis_a240708.IsA240699 401 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T419 : OMA.S_oeis_a240708.IsA240699 419 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T421 : OMA.S_oeis_a240708.IsA240699 421 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T431 : OMA.S_oeis_a240708.IsA240699 431 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T433 : OMA.S_oeis_a240708.IsA240699 433 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T439 : OMA.S_oeis_a240708.IsA240699 439 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T443 : OMA.S_oeis_a240708.IsA240699 443 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T449 : OMA.S_oeis_a240708.IsA240699 449 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T457 : OMA.S_oeis_a240708.IsA240699 457 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T461 : OMA.S_oeis_a240708.IsA240699 461 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T463 : OMA.S_oeis_a240708.IsA240699 463 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T467 : OMA.S_oeis_a240708.IsA240699 467 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T487 : OMA.S_oeis_a240708.IsA240699 487 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T491 : OMA.S_oeis_a240708.IsA240699 491 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T499 : OMA.S_oeis_a240708.IsA240699 499 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T503 : OMA.S_oeis_a240708.IsA240699 503 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T509 : OMA.S_oeis_a240708.IsA240699 509 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T521 : OMA.S_oeis_a240708.IsA240699 521 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T523 : OMA.S_oeis_a240708.IsA240699 523 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T541 : OMA.S_oeis_a240708.IsA240699 541 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T547 : OMA.S_oeis_a240708.IsA240699 547 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T557 : OMA.S_oeis_a240708.IsA240699 557 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T563 : OMA.S_oeis_a240708.IsA240699 563 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T569 : OMA.S_oeis_a240708.IsA240699 569 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T571 : OMA.S_oeis_a240708.IsA240699 571 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T577 : OMA.S_oeis_a240708.IsA240699 577 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T587 : OMA.S_oeis_a240708.IsA240699 587 := by unfold OMA.S_oeis_a240708.IsA240699; decide
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem T593 : OMA.S_oeis_a240708.IsA240699 593 := by unfold OMA.S_oeis_a240708.IsA240699; decide
end C19A240708
set_option maxRecDepth 4000000 in
set_option maxHeartbeats 4000000 in
theorem OMA.solution : OMA.R_oeis_a240708_R1.H1 := by
  intro n hn
  interval_cases n
  · intro h ; exact absurd h (by omega)
  · intro h ; exact absurd h (by omega)
  · intro h ; exact absurd h (by omega)
  · intro _ ; exact ⟨3, 3, C19A240708.T3, C19A240708.T3, rfl⟩
  · intro _ ; exact ⟨3, 5, C19A240708.T3, C19A240708.T5, rfl⟩
  · intro _ ; exact ⟨3, 7, C19A240708.T3, C19A240708.T7, rfl⟩
  · intro _ ; exact ⟨5, 7, C19A240708.T5, C19A240708.T7, rfl⟩
  · intro _ ; exact ⟨3, 11, C19A240708.T3, C19A240708.T11, rfl⟩
  · intro _ ; exact ⟨3, 13, C19A240708.T3, C19A240708.T13, rfl⟩
  · intro _ ; exact ⟨5, 13, C19A240708.T5, C19A240708.T13, rfl⟩
  · intro _ ; exact ⟨3, 17, C19A240708.T3, C19A240708.T17, rfl⟩
  · intro _ ; exact ⟨3, 19, C19A240708.T3, C19A240708.T19, rfl⟩
  · intro _ ; exact ⟨5, 19, C19A240708.T5, C19A240708.T19, rfl⟩
  · intro _ ; exact ⟨3, 23, C19A240708.T3, C19A240708.T23, rfl⟩
  · intro _ ; exact ⟨5, 23, C19A240708.T5, C19A240708.T23, rfl⟩
  · intro _ ; exact ⟨7, 23, C19A240708.T7, C19A240708.T23, rfl⟩
  · intro _ ; exact ⟨3, 29, C19A240708.T3, C19A240708.T29, rfl⟩
  · intro _ ; exact ⟨3, 31, C19A240708.T3, C19A240708.T31, rfl⟩
  · intro _ ; exact ⟨5, 31, C19A240708.T5, C19A240708.T31, rfl⟩
  · intro _ ; exact ⟨7, 31, C19A240708.T7, C19A240708.T31, rfl⟩
  · intro _ ; exact ⟨3, 37, C19A240708.T3, C19A240708.T37, rfl⟩
  · intro _ ; exact ⟨5, 37, C19A240708.T5, C19A240708.T37, rfl⟩
  · intro _ ; exact ⟨3, 41, C19A240708.T3, C19A240708.T41, rfl⟩
  · intro _ ; exact ⟨3, 43, C19A240708.T3, C19A240708.T43, rfl⟩
  · intro _ ; exact ⟨5, 43, C19A240708.T5, C19A240708.T43, rfl⟩
  · intro _ ; exact ⟨3, 47, C19A240708.T3, C19A240708.T47, rfl⟩
  · intro _ ; exact ⟨5, 47, C19A240708.T5, C19A240708.T47, rfl⟩
  · intro _ ; exact ⟨7, 47, C19A240708.T7, C19A240708.T47, rfl⟩
  · intro _ ; exact ⟨3, 53, C19A240708.T3, C19A240708.T53, rfl⟩
  · intro _ ; exact ⟨5, 53, C19A240708.T5, C19A240708.T53, rfl⟩
  · intro _ ; exact ⟨7, 53, C19A240708.T7, C19A240708.T53, rfl⟩
  · intro _ ; exact ⟨3, 59, C19A240708.T3, C19A240708.T59, rfl⟩
  · intro _ ; exact ⟨3, 61, C19A240708.T3, C19A240708.T61, rfl⟩
  · intro _ ; exact ⟨5, 61, C19A240708.T5, C19A240708.T61, rfl⟩
  · intro _ ; exact ⟨7, 61, C19A240708.T7, C19A240708.T61, rfl⟩
  · intro _ ; exact ⟨3, 67, C19A240708.T3, C19A240708.T67, rfl⟩
  · intro _ ; exact ⟨5, 67, C19A240708.T5, C19A240708.T67, rfl⟩
  · intro _ ; exact ⟨3, 71, C19A240708.T3, C19A240708.T71, rfl⟩
  · intro _ ; exact ⟨3, 73, C19A240708.T3, C19A240708.T73, rfl⟩
  · intro _ ; exact ⟨5, 73, C19A240708.T5, C19A240708.T73, rfl⟩
  · intro _ ; exact ⟨7, 73, C19A240708.T7, C19A240708.T73, rfl⟩
  · intro _ ; exact ⟨3, 79, C19A240708.T3, C19A240708.T79, rfl⟩
  · intro _ ; exact ⟨5, 79, C19A240708.T5, C19A240708.T79, rfl⟩
  · intro _ ; exact ⟨3, 83, C19A240708.T3, C19A240708.T83, rfl⟩
  · intro _ ; exact ⟨5, 83, C19A240708.T5, C19A240708.T83, rfl⟩
  · intro _ ; exact ⟨7, 83, C19A240708.T7, C19A240708.T83, rfl⟩
  · intro _ ; exact ⟨3, 89, C19A240708.T3, C19A240708.T89, rfl⟩
  · intro _ ; exact ⟨5, 89, C19A240708.T5, C19A240708.T89, rfl⟩
  · intro _ ; exact ⟨7, 89, C19A240708.T7, C19A240708.T89, rfl⟩
  · intro _ ; exact ⟨19, 79, C19A240708.T19, C19A240708.T79, rfl⟩
  · intro _ ; exact ⟨3, 97, C19A240708.T3, C19A240708.T97, rfl⟩
  · intro _ ; exact ⟨5, 97, C19A240708.T5, C19A240708.T97, rfl⟩
  · intro _ ; exact ⟨3, 101, C19A240708.T3, C19A240708.T101, rfl⟩
  · intro _ ; exact ⟨3, 103, C19A240708.T3, C19A240708.T103, rfl⟩
  · intro _ ; exact ⟨5, 103, C19A240708.T5, C19A240708.T103, rfl⟩
  · intro _ ; exact ⟨3, 107, C19A240708.T3, C19A240708.T107, rfl⟩
  · intro _ ; exact ⟨3, 109, C19A240708.T3, C19A240708.T109, rfl⟩
  · intro _ ; exact ⟨5, 109, C19A240708.T5, C19A240708.T109, rfl⟩
  · intro _ ; exact ⟨3, 113, C19A240708.T3, C19A240708.T113, rfl⟩
  · intro _ ; exact ⟨5, 113, C19A240708.T5, C19A240708.T113, rfl⟩
  · intro _ ; exact ⟨7, 113, C19A240708.T7, C19A240708.T113, rfl⟩
  · intro _ ; exact ⟨13, 109, C19A240708.T13, C19A240708.T109, rfl⟩
  · intro _ ; exact ⟨11, 113, C19A240708.T11, C19A240708.T113, rfl⟩
  · intro _ ; exact ⟨13, 113, C19A240708.T13, C19A240708.T113, rfl⟩
  · intro _ ; exact ⟨19, 109, C19A240708.T19, C19A240708.T109, rfl⟩
  · intro _ ; exact ⟨3, 127, C19A240708.T3, C19A240708.T127, rfl⟩
  · intro _ ; exact ⟨5, 127, C19A240708.T5, C19A240708.T127, rfl⟩
  · intro _ ; exact ⟨3, 131, C19A240708.T3, C19A240708.T131, rfl⟩
  · intro _ ; exact ⟨5, 131, C19A240708.T5, C19A240708.T131, rfl⟩
  · intro _ ; exact ⟨7, 131, C19A240708.T7, C19A240708.T131, rfl⟩
  · intro _ ; exact ⟨3, 137, C19A240708.T3, C19A240708.T137, rfl⟩
  · intro _ ; exact ⟨3, 139, C19A240708.T3, C19A240708.T139, rfl⟩
  · intro _ ; exact ⟨5, 139, C19A240708.T5, C19A240708.T139, rfl⟩
  · intro _ ; exact ⟨7, 139, C19A240708.T7, C19A240708.T139, rfl⟩
  · intro _ ; exact ⟨11, 137, C19A240708.T11, C19A240708.T137, rfl⟩
  · intro _ ; exact ⟨11, 139, C19A240708.T11, C19A240708.T139, rfl⟩
  · intro _ ; exact ⟨3, 149, C19A240708.T3, C19A240708.T149, rfl⟩
  · intro _ ; exact ⟨3, 151, C19A240708.T3, C19A240708.T151, rfl⟩
  · intro _ ; exact ⟨5, 151, C19A240708.T5, C19A240708.T151, rfl⟩
  · intro _ ; exact ⟨7, 151, C19A240708.T7, C19A240708.T151, rfl⟩
  · intro _ ; exact ⟨3, 157, C19A240708.T3, C19A240708.T157, rfl⟩
  · intro _ ; exact ⟨5, 157, C19A240708.T5, C19A240708.T157, rfl⟩
  · intro _ ; exact ⟨7, 157, C19A240708.T7, C19A240708.T157, rfl⟩
  · intro _ ; exact ⟨3, 163, C19A240708.T3, C19A240708.T163, rfl⟩
  · intro _ ; exact ⟨5, 163, C19A240708.T5, C19A240708.T163, rfl⟩
  · intro _ ; exact ⟨3, 167, C19A240708.T3, C19A240708.T167, rfl⟩
  · intro _ ; exact ⟨5, 167, C19A240708.T5, C19A240708.T167, rfl⟩
  · intro _ ; exact ⟨7, 167, C19A240708.T7, C19A240708.T167, rfl⟩
  · intro _ ; exact ⟨3, 173, C19A240708.T3, C19A240708.T173, rfl⟩
  · intro _ ; exact ⟨5, 173, C19A240708.T5, C19A240708.T173, rfl⟩
  · intro _ ; exact ⟨7, 173, C19A240708.T7, C19A240708.T173, rfl⟩
  · intro _ ; exact ⟨3, 179, C19A240708.T3, C19A240708.T179, rfl⟩
  · intro _ ; exact ⟨3, 181, C19A240708.T3, C19A240708.T181, rfl⟩
  · intro _ ; exact ⟨5, 181, C19A240708.T5, C19A240708.T181, rfl⟩
  · intro _ ; exact ⟨7, 181, C19A240708.T7, C19A240708.T181, rfl⟩
  · intro _ ; exact ⟨11, 179, C19A240708.T11, C19A240708.T179, rfl⟩
  · intro _ ; exact ⟨11, 181, C19A240708.T11, C19A240708.T181, rfl⟩
  · intro _ ; exact ⟨3, 191, C19A240708.T3, C19A240708.T191, rfl⟩
  · intro _ ; exact ⟨3, 193, C19A240708.T3, C19A240708.T193, rfl⟩
  · intro _ ; exact ⟨5, 193, C19A240708.T5, C19A240708.T193, rfl⟩
  · intro _ ; exact ⟨3, 197, C19A240708.T3, C19A240708.T197, rfl⟩
  · intro _ ; exact ⟨3, 199, C19A240708.T3, C19A240708.T199, rfl⟩
  · intro _ ; exact ⟨5, 199, C19A240708.T5, C19A240708.T199, rfl⟩
  · intro _ ; exact ⟨7, 199, C19A240708.T7, C19A240708.T199, rfl⟩
  · intro _ ; exact ⟨11, 197, C19A240708.T11, C19A240708.T197, rfl⟩
  · intro _ ; exact ⟨11, 199, C19A240708.T11, C19A240708.T199, rfl⟩
  · intro _ ; exact ⟨13, 199, C19A240708.T13, C19A240708.T199, rfl⟩
  · intro _ ; exact ⟨17, 197, C19A240708.T17, C19A240708.T197, rfl⟩
  · intro _ ; exact ⟨17, 199, C19A240708.T17, C19A240708.T199, rfl⟩
  · intro _ ; exact ⟨19, 199, C19A240708.T19, C19A240708.T199, rfl⟩
  · intro _ ; exact ⟨23, 197, C19A240708.T23, C19A240708.T197, rfl⟩
  · intro _ ; exact ⟨23, 199, C19A240708.T23, C19A240708.T199, rfl⟩
  · intro _ ; exact ⟨31, 193, C19A240708.T31, C19A240708.T193, rfl⟩
  · intro _ ; exact ⟨3, 223, C19A240708.T3, C19A240708.T223, rfl⟩
  · intro _ ; exact ⟨5, 223, C19A240708.T5, C19A240708.T223, rfl⟩
  · intro _ ; exact ⟨3, 227, C19A240708.T3, C19A240708.T227, rfl⟩
  · intro _ ; exact ⟨3, 229, C19A240708.T3, C19A240708.T229, rfl⟩
  · intro _ ; exact ⟨5, 229, C19A240708.T5, C19A240708.T229, rfl⟩
  · intro _ ; exact ⟨3, 233, C19A240708.T3, C19A240708.T233, rfl⟩
  · intro _ ; exact ⟨5, 233, C19A240708.T5, C19A240708.T233, rfl⟩
  · intro _ ; exact ⟨7, 233, C19A240708.T7, C19A240708.T233, rfl⟩
  · intro _ ; exact ⟨3, 239, C19A240708.T3, C19A240708.T239, rfl⟩
  · intro _ ; exact ⟨3, 241, C19A240708.T3, C19A240708.T241, rfl⟩
  · intro _ ; exact ⟨5, 241, C19A240708.T5, C19A240708.T241, rfl⟩
  · intro _ ; exact ⟨7, 241, C19A240708.T7, C19A240708.T241, rfl⟩
  · intro _ ; exact ⟨11, 239, C19A240708.T11, C19A240708.T239, rfl⟩
  · intro _ ; exact ⟨11, 241, C19A240708.T11, C19A240708.T241, rfl⟩
  · intro _ ; exact ⟨3, 251, C19A240708.T3, C19A240708.T251, rfl⟩
  · intro _ ; exact ⟨5, 251, C19A240708.T5, C19A240708.T251, rfl⟩
  · intro _ ; exact ⟨7, 251, C19A240708.T7, C19A240708.T251, rfl⟩
  · intro _ ; exact ⟨3, 257, C19A240708.T3, C19A240708.T257, rfl⟩
  · intro _ ; exact ⟨5, 257, C19A240708.T5, C19A240708.T257, rfl⟩
  · intro _ ; exact ⟨7, 257, C19A240708.T7, C19A240708.T257, rfl⟩
  · intro _ ; exact ⟨3, 263, C19A240708.T3, C19A240708.T263, rfl⟩
  · intro _ ; exact ⟨5, 263, C19A240708.T5, C19A240708.T263, rfl⟩
  · intro _ ; exact ⟨7, 263, C19A240708.T7, C19A240708.T263, rfl⟩
  · intro _ ; exact ⟨3, 269, C19A240708.T3, C19A240708.T269, rfl⟩
  · intro _ ; exact ⟨3, 271, C19A240708.T3, C19A240708.T271, rfl⟩
  · intro _ ; exact ⟨5, 271, C19A240708.T5, C19A240708.T271, rfl⟩
  · intro _ ; exact ⟨7, 271, C19A240708.T7, C19A240708.T271, rfl⟩
  · intro _ ; exact ⟨3, 277, C19A240708.T3, C19A240708.T277, rfl⟩
  · intro _ ; exact ⟨5, 277, C19A240708.T5, C19A240708.T277, rfl⟩
  · intro _ ; exact ⟨3, 281, C19A240708.T3, C19A240708.T281, rfl⟩
  · intro _ ; exact ⟨3, 283, C19A240708.T3, C19A240708.T283, rfl⟩
  · intro _ ; exact ⟨5, 283, C19A240708.T5, C19A240708.T283, rfl⟩
  · intro _ ; exact ⟨7, 283, C19A240708.T7, C19A240708.T283, rfl⟩
  · intro _ ; exact ⟨11, 281, C19A240708.T11, C19A240708.T281, rfl⟩
  · intro _ ; exact ⟨11, 283, C19A240708.T11, C19A240708.T283, rfl⟩
  · intro _ ; exact ⟨13, 283, C19A240708.T13, C19A240708.T283, rfl⟩
  · intro _ ; exact ⟨17, 281, C19A240708.T17, C19A240708.T281, rfl⟩
  · intro _ ; exact ⟨17, 283, C19A240708.T17, C19A240708.T283, rfl⟩
  · intro _ ; exact ⟨19, 283, C19A240708.T19, C19A240708.T283, rfl⟩
  · intro _ ; exact ⟨23, 281, C19A240708.T23, C19A240708.T281, rfl⟩
  · intro _ ; exact ⟨23, 283, C19A240708.T23, C19A240708.T283, rfl⟩
  · intro _ ; exact ⟨31, 277, C19A240708.T31, C19A240708.T277, rfl⟩
  · intro _ ; exact ⟨3, 307, C19A240708.T3, C19A240708.T307, rfl⟩
  · intro _ ; exact ⟨5, 307, C19A240708.T5, C19A240708.T307, rfl⟩
  · intro _ ; exact ⟨3, 311, C19A240708.T3, C19A240708.T311, rfl⟩
  · intro _ ; exact ⟨3, 313, C19A240708.T3, C19A240708.T313, rfl⟩
  · intro _ ; exact ⟨5, 313, C19A240708.T5, C19A240708.T313, rfl⟩
  · intro _ ; exact ⟨3, 317, C19A240708.T3, C19A240708.T317, rfl⟩
  · intro _ ; exact ⟨5, 317, C19A240708.T5, C19A240708.T317, rfl⟩
  · intro _ ; exact ⟨7, 317, C19A240708.T7, C19A240708.T317, rfl⟩
  · intro _ ; exact ⟨13, 313, C19A240708.T13, C19A240708.T313, rfl⟩
  · intro _ ; exact ⟨11, 317, C19A240708.T11, C19A240708.T317, rfl⟩
  · intro _ ; exact ⟨13, 317, C19A240708.T13, C19A240708.T317, rfl⟩
  · intro _ ; exact ⟨19, 313, C19A240708.T19, C19A240708.T313, rfl⟩
  · intro _ ; exact ⟨3, 331, C19A240708.T3, C19A240708.T331, rfl⟩
  · intro _ ; exact ⟨5, 331, C19A240708.T5, C19A240708.T331, rfl⟩
  · intro _ ; exact ⟨7, 331, C19A240708.T7, C19A240708.T331, rfl⟩
  · intro _ ; exact ⟨3, 337, C19A240708.T3, C19A240708.T337, rfl⟩
  · intro _ ; exact ⟨5, 337, C19A240708.T5, C19A240708.T337, rfl⟩
  · intro _ ; exact ⟨7, 337, C19A240708.T7, C19A240708.T337, rfl⟩
  · intro _ ; exact ⟨29, 317, C19A240708.T29, C19A240708.T317, rfl⟩
  · intro _ ; exact ⟨11, 337, C19A240708.T11, C19A240708.T337, rfl⟩
  · intro _ ; exact ⟨3, 347, C19A240708.T3, C19A240708.T347, rfl⟩
  · intro _ ; exact ⟨3, 349, C19A240708.T3, C19A240708.T349, rfl⟩
  · intro _ ; exact ⟨5, 349, C19A240708.T5, C19A240708.T349, rfl⟩
  · intro _ ; exact ⟨3, 353, C19A240708.T3, C19A240708.T353, rfl⟩
  · intro _ ; exact ⟨5, 353, C19A240708.T5, C19A240708.T353, rfl⟩
  · intro _ ; exact ⟨7, 353, C19A240708.T7, C19A240708.T353, rfl⟩
  · intro _ ; exact ⟨3, 359, C19A240708.T3, C19A240708.T359, rfl⟩
  · intro _ ; exact ⟨5, 359, C19A240708.T5, C19A240708.T359, rfl⟩
  · intro _ ; exact ⟨7, 359, C19A240708.T7, C19A240708.T359, rfl⟩
  · intro _ ; exact ⟨19, 349, C19A240708.T19, C19A240708.T349, rfl⟩
  · intro _ ; exact ⟨3, 367, C19A240708.T3, C19A240708.T367, rfl⟩
  · intro _ ; exact ⟨5, 367, C19A240708.T5, C19A240708.T367, rfl⟩
  · intro _ ; exact ⟨7, 367, C19A240708.T7, C19A240708.T367, rfl⟩
  · intro _ ; exact ⟨3, 373, C19A240708.T3, C19A240708.T373, rfl⟩
  · intro _ ; exact ⟨5, 373, C19A240708.T5, C19A240708.T373, rfl⟩
  · intro _ ; exact ⟨7, 373, C19A240708.T7, C19A240708.T373, rfl⟩
  · intro _ ; exact ⟨3, 379, C19A240708.T3, C19A240708.T379, rfl⟩
  · intro _ ; exact ⟨5, 379, C19A240708.T5, C19A240708.T379, rfl⟩
  · intro _ ; exact ⟨3, 383, C19A240708.T3, C19A240708.T383, rfl⟩
  · intro _ ; exact ⟨5, 383, C19A240708.T5, C19A240708.T383, rfl⟩
  · intro _ ; exact ⟨7, 383, C19A240708.T7, C19A240708.T383, rfl⟩
  · intro _ ; exact ⟨3, 389, C19A240708.T3, C19A240708.T389, rfl⟩
  · intro _ ; exact ⟨5, 389, C19A240708.T5, C19A240708.T389, rfl⟩
  · intro _ ; exact ⟨7, 389, C19A240708.T7, C19A240708.T389, rfl⟩
  · intro _ ; exact ⟨19, 379, C19A240708.T19, C19A240708.T379, rfl⟩
  · intro _ ; exact ⟨3, 397, C19A240708.T3, C19A240708.T397, rfl⟩
  · intro _ ; exact ⟨5, 397, C19A240708.T5, C19A240708.T397, rfl⟩
  · intro _ ; exact ⟨3, 401, C19A240708.T3, C19A240708.T401, rfl⟩
  · intro _ ; exact ⟨5, 401, C19A240708.T5, C19A240708.T401, rfl⟩
  · intro _ ; exact ⟨7, 401, C19A240708.T7, C19A240708.T401, rfl⟩
  · intro _ ; exact ⟨13, 397, C19A240708.T13, C19A240708.T397, rfl⟩
  · intro _ ; exact ⟨11, 401, C19A240708.T11, C19A240708.T401, rfl⟩
  · intro _ ; exact ⟨13, 401, C19A240708.T13, C19A240708.T401, rfl⟩
  · intro _ ; exact ⟨19, 397, C19A240708.T19, C19A240708.T397, rfl⟩
  · intro _ ; exact ⟨17, 401, C19A240708.T17, C19A240708.T401, rfl⟩
  · intro _ ; exact ⟨19, 401, C19A240708.T19, C19A240708.T401, rfl⟩
  · intro _ ; exact ⟨3, 419, C19A240708.T3, C19A240708.T419, rfl⟩
  · intro _ ; exact ⟨3, 421, C19A240708.T3, C19A240708.T421, rfl⟩
  · intro _ ; exact ⟨5, 421, C19A240708.T5, C19A240708.T421, rfl⟩
  · intro _ ; exact ⟨7, 421, C19A240708.T7, C19A240708.T421, rfl⟩
  · intro _ ; exact ⟨11, 419, C19A240708.T11, C19A240708.T419, rfl⟩
  · intro _ ; exact ⟨11, 421, C19A240708.T11, C19A240708.T421, rfl⟩
  · intro _ ; exact ⟨3, 431, C19A240708.T3, C19A240708.T431, rfl⟩
  · intro _ ; exact ⟨3, 433, C19A240708.T3, C19A240708.T433, rfl⟩
  · intro _ ; exact ⟨5, 433, C19A240708.T5, C19A240708.T433, rfl⟩
  · intro _ ; exact ⟨7, 433, C19A240708.T7, C19A240708.T433, rfl⟩
  · intro _ ; exact ⟨3, 439, C19A240708.T3, C19A240708.T439, rfl⟩
  · intro _ ; exact ⟨5, 439, C19A240708.T5, C19A240708.T439, rfl⟩
  · intro _ ; exact ⟨3, 443, C19A240708.T3, C19A240708.T443, rfl⟩
  · intro _ ; exact ⟨5, 443, C19A240708.T5, C19A240708.T443, rfl⟩
  · intro _ ; exact ⟨7, 443, C19A240708.T7, C19A240708.T443, rfl⟩
  · intro _ ; exact ⟨3, 449, C19A240708.T3, C19A240708.T449, rfl⟩
  · intro _ ; exact ⟨5, 449, C19A240708.T5, C19A240708.T449, rfl⟩
  · intro _ ; exact ⟨7, 449, C19A240708.T7, C19A240708.T449, rfl⟩
  · intro _ ; exact ⟨19, 439, C19A240708.T19, C19A240708.T439, rfl⟩
  · intro _ ; exact ⟨3, 457, C19A240708.T3, C19A240708.T457, rfl⟩
  · intro _ ; exact ⟨5, 457, C19A240708.T5, C19A240708.T457, rfl⟩
  · intro _ ; exact ⟨3, 461, C19A240708.T3, C19A240708.T461, rfl⟩
  · intro _ ; exact ⟨3, 463, C19A240708.T3, C19A240708.T463, rfl⟩
  · intro _ ; exact ⟨5, 463, C19A240708.T5, C19A240708.T463, rfl⟩
  · intro _ ; exact ⟨3, 467, C19A240708.T3, C19A240708.T467, rfl⟩
  · intro _ ; exact ⟨5, 467, C19A240708.T5, C19A240708.T467, rfl⟩
  · intro _ ; exact ⟨7, 467, C19A240708.T7, C19A240708.T467, rfl⟩
  · intro _ ; exact ⟨13, 463, C19A240708.T13, C19A240708.T463, rfl⟩
  · intro _ ; exact ⟨11, 467, C19A240708.T11, C19A240708.T467, rfl⟩
  · intro _ ; exact ⟨13, 467, C19A240708.T13, C19A240708.T467, rfl⟩
  · intro _ ; exact ⟨19, 463, C19A240708.T19, C19A240708.T463, rfl⟩
  · intro _ ; exact ⟨17, 467, C19A240708.T17, C19A240708.T467, rfl⟩
  · intro _ ; exact ⟨19, 467, C19A240708.T19, C19A240708.T467, rfl⟩
  · intro _ ; exact ⟨31, 457, C19A240708.T31, C19A240708.T457, rfl⟩
  · intro _ ; exact ⟨3, 487, C19A240708.T3, C19A240708.T487, rfl⟩
  · intro _ ; exact ⟨5, 487, C19A240708.T5, C19A240708.T487, rfl⟩
  · intro _ ; exact ⟨3, 491, C19A240708.T3, C19A240708.T491, rfl⟩
  · intro _ ; exact ⟨5, 491, C19A240708.T5, C19A240708.T491, rfl⟩
  · intro _ ; exact ⟨7, 491, C19A240708.T7, C19A240708.T491, rfl⟩
  · intro _ ; exact ⟨13, 487, C19A240708.T13, C19A240708.T487, rfl⟩
  · intro _ ; exact ⟨3, 499, C19A240708.T3, C19A240708.T499, rfl⟩
  · intro _ ; exact ⟨5, 499, C19A240708.T5, C19A240708.T499, rfl⟩
  · intro _ ; exact ⟨3, 503, C19A240708.T3, C19A240708.T503, rfl⟩
  · intro _ ; exact ⟨5, 503, C19A240708.T5, C19A240708.T503, rfl⟩
  · intro _ ; exact ⟨7, 503, C19A240708.T7, C19A240708.T503, rfl⟩
  · intro _ ; exact ⟨3, 509, C19A240708.T3, C19A240708.T509, rfl⟩
  · intro _ ; exact ⟨5, 509, C19A240708.T5, C19A240708.T509, rfl⟩
  · intro _ ; exact ⟨7, 509, C19A240708.T7, C19A240708.T509, rfl⟩
  · intro _ ; exact ⟨19, 499, C19A240708.T19, C19A240708.T499, rfl⟩
  · intro _ ; exact ⟨11, 509, C19A240708.T11, C19A240708.T509, rfl⟩
  · intro _ ; exact ⟨13, 509, C19A240708.T13, C19A240708.T509, rfl⟩
  · intro _ ; exact ⟨3, 521, C19A240708.T3, C19A240708.T521, rfl⟩
  · intro _ ; exact ⟨3, 523, C19A240708.T3, C19A240708.T523, rfl⟩
  · intro _ ; exact ⟨5, 523, C19A240708.T5, C19A240708.T523, rfl⟩
  · intro _ ; exact ⟨7, 523, C19A240708.T7, C19A240708.T523, rfl⟩
  · intro _ ; exact ⟨11, 521, C19A240708.T11, C19A240708.T521, rfl⟩
  · intro _ ; exact ⟨11, 523, C19A240708.T11, C19A240708.T523, rfl⟩
  · intro _ ; exact ⟨13, 523, C19A240708.T13, C19A240708.T523, rfl⟩
  · intro _ ; exact ⟨17, 521, C19A240708.T17, C19A240708.T521, rfl⟩
  · intro _ ; exact ⟨17, 523, C19A240708.T17, C19A240708.T523, rfl⟩
  · intro _ ; exact ⟨19, 523, C19A240708.T19, C19A240708.T523, rfl⟩
  · intro _ ; exact ⟨3, 541, C19A240708.T3, C19A240708.T541, rfl⟩
  · intro _ ; exact ⟨5, 541, C19A240708.T5, C19A240708.T541, rfl⟩
  · intro _ ; exact ⟨7, 541, C19A240708.T7, C19A240708.T541, rfl⟩
  · intro _ ; exact ⟨3, 547, C19A240708.T3, C19A240708.T547, rfl⟩
  · intro _ ; exact ⟨5, 547, C19A240708.T5, C19A240708.T547, rfl⟩
  · intro _ ; exact ⟨7, 547, C19A240708.T7, C19A240708.T547, rfl⟩
  · intro _ ; exact ⟨47, 509, C19A240708.T47, C19A240708.T509, rfl⟩
  · intro _ ; exact ⟨11, 547, C19A240708.T11, C19A240708.T547, rfl⟩
  · intro _ ; exact ⟨3, 557, C19A240708.T3, C19A240708.T557, rfl⟩
  · intro _ ; exact ⟨5, 557, C19A240708.T5, C19A240708.T557, rfl⟩
  · intro _ ; exact ⟨7, 557, C19A240708.T7, C19A240708.T557, rfl⟩
  · intro _ ; exact ⟨3, 563, C19A240708.T3, C19A240708.T563, rfl⟩
  · intro _ ; exact ⟨5, 563, C19A240708.T5, C19A240708.T563, rfl⟩
  · intro _ ; exact ⟨7, 563, C19A240708.T7, C19A240708.T563, rfl⟩
  · intro _ ; exact ⟨3, 569, C19A240708.T3, C19A240708.T569, rfl⟩
  · intro _ ; exact ⟨3, 571, C19A240708.T3, C19A240708.T571, rfl⟩
  · intro _ ; exact ⟨5, 571, C19A240708.T5, C19A240708.T571, rfl⟩
  · intro _ ; exact ⟨7, 571, C19A240708.T7, C19A240708.T571, rfl⟩
  · intro _ ; exact ⟨3, 577, C19A240708.T3, C19A240708.T577, rfl⟩
  · intro _ ; exact ⟨5, 577, C19A240708.T5, C19A240708.T577, rfl⟩
  · intro _ ; exact ⟨7, 577, C19A240708.T7, C19A240708.T577, rfl⟩
  · intro _ ; exact ⟨17, 569, C19A240708.T17, C19A240708.T569, rfl⟩
  · intro _ ; exact ⟨11, 577, C19A240708.T11, C19A240708.T577, rfl⟩
  · intro _ ; exact ⟨3, 587, C19A240708.T3, C19A240708.T587, rfl⟩
  · intro _ ; exact ⟨5, 587, C19A240708.T5, C19A240708.T587, rfl⟩
  · intro _ ; exact ⟨7, 587, C19A240708.T7, C19A240708.T587, rfl⟩
  · intro _ ; exact ⟨3, 593, C19A240708.T3, C19A240708.T593, rfl⟩
  · intro _ ; exact ⟨5, 593, C19A240708.T5, C19A240708.T593, rfl⟩
  · intro _ ; exact ⟨7, 593, C19A240708.T7, C19A240708.T593, rfl⟩