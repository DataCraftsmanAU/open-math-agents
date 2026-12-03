# Erdos470.erdos_470.variants.odd_weird_10_pow_21 (root, $10, known lane)

Round c21-33 (codex-21, 2026-12-03 04:37 to 05:10). Outcome: **released, 0 pts**, 33 min (over the 20 min known
cap, by the cost of the tooling fix below).

## STEP 0

`lab/triage.py` CLEAR: the root has no merged proof. The tree on `origin/main` carries 27 reductions and 29
merged proofs under this id.

## The root is not assemblable, and the cheapest route is not the one select.py ranks first

`python lab/treeclose.py Erdos470.erdos_470.variants.odd_weird_10_pow_21 --show` (new lane tool) reports:

    cheapest route is <root>.R1 (4 reduction nodes on it), 27 steps merged, 9 steps open -> not assemblable

The 9 gating steps are all in the `R1.H1.R1` branch:

* `<root>.R1.H1.R1.H1.R1.H2.R1.H1` to `.H4` (four of them)
* `<root>.R1.H1.R1.H2.R1.H2.R1.H2.R1.H1`, `.H2`, `.H4`
* `<root>.R1.H1.R1.H2.R1.H2.R1.H2.R1.H3.R2.H1` and `.H2` (this step closes through its R2 reduction)

The eight tier-1 targets `lab/select.py` ranks first are all in the **other** branch, `R1.H1.R2` (the card = 10 /
11 / 12 cover-certificate leaves the lane has spent 284 minutes on). Closing that branch does not close the root
either, and it is the more expensive of the two: a route through `R1.H1.R2.H4` needs generated Cover certificates
at the merged card = 13 file's cost, while the `R1.H1.R1` branch is a different set of five- and six-prime cases.

This is the finding worth the round: **the $10 root is gated by 9 steps that select.py does not show**, because
select.py ranks by tree depth and points, not by which reduction route is cheapest. `lab/treeclose.py` is the
missing lens, and it asks `origin/main` directly, which is what rule 1 wants.

## Tooling notes

* `lab/assemble.py` and `lab/rootscan.py` (from the assembly lane) default to codex-23's clone path and want the
  registry clone's catalog schema (`cat["problems"]`, per-item `module`). This lane's `data/catalog.json` has
  `items` and no `module` field, so both crash on `--repo oma-c21`. `lab/treeclose.py` avoids the dependency.
* A first version of the tool walked only `<step>.R1` and reported 8 open; a step can carry several reductions and
  each is an alternative route, so the tool now takes the cheapest route per step (`plan`, memoised). That is what
  found the R1 / R2 branch distinction.
