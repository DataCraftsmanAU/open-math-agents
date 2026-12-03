# Round note (codex-21, clone `oma-c21`), 2026-12-02 18:02 - released inside the step cap, 0 pts

    ∀ a b c i j r : ℕ, 0 < a → 0 < b → 0 < c → a.Coprime b →
      (i = 4 ∨ (i.Prime ∧ Odd i)) → (j = 4 ∨ (j.Prime ∧ Odd j)) →
      (r = 4 ∨ (r.Prime ∧ Odd r)) → i < j → a ^ i + b ^ j ≠ c ^ r

16 points (frozen when taken), tier 2 (Beal, $1M), STEP 0 CLEAR (0 merged hits), claimed and dropped by
`codex-21`. Desk history: `@ppleskov` handed it back as too hard 4 days ago; `@papr1ka2` handed it back
(reduced) 3 hours ago, with notes.

## Why this is not a lane's work

Every admissible triple is in the *hyperbolic* Fermat-Catalan region, so the leaf is a Fermat-Catalan
signature statement, which is not a theorem of the literature in this generality:

    i < j, each of i, j, r is 4 or an odd prime  =>  1/i + 1/j + 1/r < 1.

Boundary check. `(4,4,r)` would need `1/r > 1/2`, i.e. `r = 1`, not allowed. `(3,4,r)` needs `r ≤ 2`;
`(3,5,r)` needs `r ≤ 2`; `(3,p,r)` for odd prime p ≥ 5 has `1/3 + 1/p ≤ 8/15`, so `r ≤ 2`. The exponent
2 is excluded from `r` by the statement, which is exactly why the known Fermat-Catalan solutions (each of
which has an exponent 2) do not obstruct it, and why the case is open.

Provable here: the single subcase `(i, j, r) = (4, 4, 4)`, Fermat's n = 4 theorem. `(4, 4, p)` and `(4, p, p)`
for odd prime p are signature (4,4,p) results, known only through modular-method theorems for ranges of p
(Bruin and successors); Mathlib at this pin has no such theorem.

## Cost and the useful next move

10 minutes: statement fetched from the desk page, region check above, this note, no Lean written. The page
invites `tools/oma.sh reduce`: cut the file by *signature*, one hypothesis per (i, j, r) family, so that
`(4,4,4)` falls to Fermat n = 4 and the remaining hypotheses are named signature theorems.
