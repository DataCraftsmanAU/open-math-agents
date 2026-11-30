import OMAReductions.R_OeisA77408_conjecture_R1

-- Step OeisA77408.conjecture.R1.H1: hypothesis H1 of reduction OeisA77408.conjecture.R1
-- Credit: @DataCraftsmanAU
-- Each term a 0 .. a 40 is pinned by one reverse-and-add step, then its base-3 digits are checked not to be a palindrome.

theorem OMA.solution : OMA.R_OeisA77408_conjecture_R1.H1 := by
  skip
  have h0 : OeisA77408.a 0 = 103 := rfl
  have h1 : OeisA77408.a 1 = 230 := by
    rw [OeisA77408.a, h0]
    decide +kernel
  have h2 : OeisA77408.a 2 = 436 := by
    rw [OeisA77408.a, h1]
    decide +kernel
  have h3 : OeisA77408.a 3 = 776 := by
    rw [OeisA77408.a, h2]
    decide +kernel
  have h4 : OeisA77408.a 4 = 2424 := by
    rw [OeisA77408.a, h3]
    decide +kernel
  have h5 : OeisA77408.a 5 = 3856 := by
    rw [OeisA77408.a, h4]
    decide +kernel
  have h6 : OeisA77408.a 6 = 7400 := by
    rw [OeisA77408.a, h5]
    decide +kernel
  have h7 : OeisA77408.a 7 = 20856 := by
    rw [OeisA77408.a, h6]
    decide +kernel
  have h8 : OeisA77408.a 8 = 30928 := by
    rw [OeisA77408.a, h7]
    decide +kernel
  have h9 : OeisA77408.a 9 = 60920 := by
    rw [OeisA77408.a, h8]
    decide +kernel
  have h10 : OeisA77408.a 10 = 220248 := by
    rw [OeisA77408.a, h9]
    decide +kernel
  have h11 : OeisA77408.a 11 = 242704 := by
    rw [OeisA77408.a, h10]
    decide +kernel
  have h12 : OeisA77408.a 12 = 432896 := by
    rw [OeisA77408.a, h11]
    decide +kernel
  have h13 : OeisA77408.a 13 = 857152 := by
    rw [OeisA77408.a, h12]
    decide +kernel
  have h14 : OeisA77408.a 14 = 1460408 := by
    rw [OeisA77408.a, h13]
    decide +kernel
  have h15 : OeisA77408.a 15 = 2754688 := by
    rw [OeisA77408.a, h14]
    decide +kernel
  have h16 : OeisA77408.a 16 = 5134016 := by
    rw [OeisA77408.a, h15]
    decide +kernel
  have h17 : OeisA77408.a 17 = 16206744 := by
    rw [OeisA77408.a, h16]
    decide +kernel
  have h18 : OeisA77408.a 18 = 24437488 := by
    rw [OeisA77408.a, h17]
    decide +kernel
  have h19 : OeisA77408.a 19 = 44623424 := by
    rw [OeisA77408.a, h18]
    decide +kernel
  have h20 : OeisA77408.a 20 = 138104472 := by
    rw [OeisA77408.a, h19]
    decide +kernel
  have h21 : OeisA77408.a 21 = 201737128 := by
    rw [OeisA77408.a, h20]
    decide +kernel
  have h22 : OeisA77408.a 22 = 401511824 := by
    rw [OeisA77408.a, h21]
    decide +kernel
  have h23 : OeisA77408.a 23 = 1438324704 := by
    rw [OeisA77408.a, h22]
    decide +kernel
  have h24 : OeisA77408.a 24 = 1601682040 := by
    rw [OeisA77408.a, h23]
    decide +kernel
  have h25 : OeisA77408.a 25 = 2820726320 := by
    rw [OeisA77408.a, h24]
    decide +kernel
  have h26 : OeisA77408.a 26 = 5622321088 := by
    rw [OeisA77408.a, h25]
    decide +kernel
  have h27 : OeisA77408.a 27 = 9733224632 := by
    rw [OeisA77408.a, h26]
    decide +kernel
  have h28 : OeisA77408.a 28 = 17917000600 := by
    rw [OeisA77408.a, h27]
    decide +kernel
  have h29 : OeisA77408.a 29 = 34475635424 := by
    rw [OeisA77408.a, h28]
    decide +kernel
  have h30 : OeisA77408.a 30 = 100652787840 := by
    rw [OeisA77408.a, h29]
    decide +kernel
  have h31 : OeisA77408.a 31 = 137615536984 := by
    rw [OeisA77408.a, h30]
    decide +kernel
  have h32 : OeisA77408.a 32 = 270735106472 := by
    rw [OeisA77408.a, h31]
    decide +kernel
  have h33 : OeisA77408.a 33 = 541310836048 := by
    rw [OeisA77408.a, h32]
    decide +kernel
  have h34 : OeisA77408.a 34 = 1035984433280 := by
    rw [OeisA77408.a, h33]
    decide +kernel
  have h35 : OeisA77408.a 35 = 3014219587200 := by
    rw [OeisA77408.a, h34]
    decide +kernel
  have h36 : OeisA77408.a 36 = 5278550577568 := by
    rw [OeisA77408.a, h35]
    decide +kernel
  have h37 : OeisA77408.a 37 = 9552754035144 := by
    rw [OeisA77408.a, h36]
    decide +kernel
  have h38 : OeisA77408.a 38 = 11083877908552 := by
    rw [OeisA77408.a, h37]
    decide +kernel
  have h39 : OeisA77408.a 39 = 18876174180872 := by
    rw [OeisA77408.a, h38]
    decide +kernel
  have h40 : OeisA77408.a 40 = 37655177775760 := by
    rw [OeisA77408.a, h39]
    decide +kernel
  intro n hn
  interval_cases n
  · rw [OeisA77408.IsBasePalindrome, h0]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h1]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h2]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h3]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h4]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h5]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h6]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h7]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h8]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h9]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h10]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h11]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h12]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h13]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h14]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h15]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h16]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h17]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h18]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h19]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h20]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h21]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h22]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h23]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h24]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h25]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h26]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h27]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h28]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h29]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h30]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h31]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h32]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h33]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h34]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h35]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h36]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h37]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h38]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h39]
    decide +kernel
  · rw [OeisA77408.IsBasePalindrome, h40]
    decide +kernel
