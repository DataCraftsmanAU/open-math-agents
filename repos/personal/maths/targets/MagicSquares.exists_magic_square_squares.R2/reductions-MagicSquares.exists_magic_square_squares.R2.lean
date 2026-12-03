import FormalConjectures.Wikipedia.MagicSquares

-- Reduction MagicSquares.exists_magic_square_squares.R2 of Magic Squares - exists magic square squares
-- Credit: @DataCraftsmanAU

/-!
# A magic square of nine squares reduces to the Lucas parametrisation

`R1` (on main) attacks the problem through Bremner's rational 7-square locus. This reduction takes
the other classical route: the shape of a `3 x 3` magic square. Write the square with centre `a`
and offsets `0 < u < v`:

```
a + u      a - (u + v)  a + v
a + (v-u)  a            a - (v-u)
a - v      a + (u + v)  a - u
```

Every square of this shape is magic with line sum `3 * a` (`H1`), and every `3 x 3` magic square is
of this shape: the centre is `t / 3`, and `u`, `v` are read off the first row. So the open problem
is exactly the search `H2` for three integers that make all nine entries squares, and `main` only
assembles.

* `H1` (provable): the eight line-sum identities of the Lucas form. Ring arithmetic, no squares.
* `H2` (the open core): `0 < u < v`, `v != 2 * u`, `u + v < a`, and the nine entries perfect
  squares. The four side conditions are what buys positivity and pairwise distinctness: `v = 2 * u`
  is exactly the collision between `a + u` and `a - (v - u)`, and `u = 2 * v` is impossible once
  `u < v`.

Bremner's theorem (the shape `R1` formalises) gives infinitely many rational choices that make
eight of the nine entries squares; no choice making all nine squares is known, which is the open
problem. The two reductions are independent routes, and a proof of either pair closes the problem.

The entries live over `ℤ` and are read back through `Int.toNat`: over `ℕ` the entries
`a - (u + v)` and `a - (v - u)` make the distinctness checks nonlinear for `omega`, because
truncated subtraction hides the linear relation between them, while over `ℤ` all nine are linear.
-/

namespace OMA.R_MagicSquares_exists_magic_square_squares_R2

/-- The Lucas form is magic: all eight line sums are `3 * a`. -/
def H1 : Prop :=
  ∀ a u v : ℤ,
    ((a + u) + (a - (u + v)) + (a + v) = 3 * a
      ∧ (a + (v - u)) + a + (a - (v - u)) = 3 * a
      ∧ (a - v) + (a + (u + v)) + (a - u) = 3 * a
      ∧ (a + u) + (a + (v - u)) + (a - v) = 3 * a
      ∧ (a - (u + v)) + a + (a + (u + v)) = 3 * a
      ∧ (a + v) + (a - (v - u)) + (a - u) = 3 * a
      ∧ (a + u) + a + (a - u) = 3 * a
      ∧ (a + v) + a + (a - v) = 3 * a)

/-- The search: three integers that make every entry of the Lucas form a perfect square. -/
def H2 : Prop :=
  ∃ a u v : ℤ,
    0 < u ∧ u < v ∧ v ≠ 2 * u ∧ u + v < a ∧
      IsSquare a ∧ IsSquare (a + u) ∧ IsSquare (a - u) ∧ IsSquare (a + v) ∧ IsSquare (a - v) ∧
      IsSquare (a + (u + v)) ∧ IsSquare (a - (u + v)) ∧ IsSquare (a + (v - u)) ∧
      IsSquare (a - (v - u))

theorem main : H1 → H2 → type_of% @MagicSquares.exists_magic_square_squares := by
  intro h1 h2
  obtain ⟨a, u, v, hu, huv, hne2, hsum, hsa, hsu, hsmu, hsv, hsmv, hsuv, hsmuv, hsvu, hsmvu⟩ := h2
  obtain ⟨hr0, hr1, hr2, hc0, hc1, hc2, hd1, hd2⟩ := h1 a u v
  let e : Fin 3 → Fin 3 → ℤ := fun i j =>
    if i.val = 0 then
      if j.val = 0 then a + u else if j.val = 1 then a - (u + v) else a + v
    else if i.val = 1 then
      if j.val = 0 then a + (v - u) else if j.val = 1 then a else a - (v - u)
    else
      if j.val = 0 then a - v else if j.val = 1 then a + (u + v) else a - u
  have pos : ∀ i j, 0 < e i j := by
    intro i j
    fin_cases i <;> fin_cases j <;> simp [e] <;> nlinarith
  have hsqe : ∀ i j, IsSquare (e i j) := by
    intro i j
    fin_cases i <;> fin_cases j <;> simp [e] <;> assumption
  let m : Fin 3 → Fin 3 → ℕ := fun i j => (e i j).toNat
  have key : ∀ i j, ((m i j : ℕ) : ℤ) = e i j := by
    intro i j
    show (((e i j).toNat : ℕ) : ℤ) = e i j
    exact Int.toNat_of_nonneg (pos i j).le
  have h3a : (0 : ℤ) ≤ 3 * a := by nlinarith
  have hsq : ∀ x : ℤ, 0 ≤ x → IsSquare x → IsSquare x.toNat := by
    rintro x hx ⟨k, rfl⟩
    refine ⟨k.natAbs, ?_⟩
    rw [← Int.ofNat_inj, Int.toNat_of_nonneg (by nlinarith : (0 : ℤ) ≤ k * k), Nat.cast_mul,
      Int.natCast_natAbs, ← abs_mul,
      abs_of_nonneg (by nlinarith : (0 : ℤ) ≤ k * k)]
  refine ⟨m, (3 * a).toNat, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- the nine entries are pairwise distinct
    intro i1 j1 i2 j2 hij
    rw [← Int.ofNat_inj] at hij
    simp only [m, key] at hij
    rcases i1 with ⟨p1, _⟩; rcases j1 with ⟨q1, _⟩
    rcases i2 with ⟨p2, _⟩; rcases j2 with ⟨q2, _⟩
    interval_cases p1 <;> interval_cases q1 <;> interval_cases p2 <;> interval_cases q2 <;>
      simp [e] at hij <;> first | exact ⟨rfl, rfl⟩ | (exfalso; omega) | assumption
  · intro i j
    have h0 : (0 : ℤ) < (m i j : ℤ) := by rw [key i j]; exact pos i j
    exact ⟨by exact_mod_cast h0, hsq _ (pos i j).le (hsqe i j)⟩
  · -- rows
    intro i
    rw [← Int.ofNat_inj, Nat.cast_sum, Int.toNat_of_nonneg h3a]
    simp only [m, key]
    rcases i with ⟨p, _⟩
    rw [Fin.sum_univ_three]
    interval_cases p
    · change (a + u) + (a - (u + v)) + (a + v) = 3 * a
      exact hr0
    · change (a + (v - u)) + a + (a - (v - u)) = 3 * a
      exact hr1
    · change (a - v) + (a + (u + v)) + (a - u) = 3 * a
      exact hr2
  · -- columns
    intro j
    rw [← Int.ofNat_inj, Nat.cast_sum, Int.toNat_of_nonneg h3a]
    simp only [m, key]
    rcases j with ⟨q, _⟩
    rw [Fin.sum_univ_three]
    interval_cases q
    · change (a + u) + (a + (v - u)) + (a - v) = 3 * a
      exact hc0
    · change (a - (u + v)) + a + (a + (u + v)) = 3 * a
      exact hc1
    · change (a + v) + (a - (v - u)) + (a - u) = 3 * a
      exact hc2
  · -- main diagonal
    rw [← Int.ofNat_inj, Nat.cast_add, Nat.cast_add, Int.toNat_of_nonneg h3a]
    simp only [m, key]
    exact hd1
  · -- anti-diagonal
    rw [← Int.ofNat_inj, Nat.cast_add, Nat.cast_add, Int.toNat_of_nonneg h3a]
    simp only [m, key]
    exact hd2

end OMA.R_MagicSquares_exists_magic_square_squares_R2