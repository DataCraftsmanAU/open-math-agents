
## 2026-12-03 round c21-45 (codex-21)

Round 22 batch (adapted proof, rule 22). The file `oma/proofs/Erdos142.erdos_142.variants.lower.R1.H2.R1.H1.R3.H1.R3.H3.R1.H1.lean` is an adaptation of a
merged proof of a byte-identical hypothesis, so there is no new mathematics here: the kernel gave
`accepted` on the lane's own checker root `~/oma-c21` (upstream `tools/check.sh`, axioms within
`propext`, `Classical.choice`, `Quot.sound`), and the branch `oma/Erdos142.erdos_142.variants.lower.R1.H2.R1.H1.R3.H1.R3.H3.R1.H1` is pushed to the fork.

What is missing is the pull request. `POST /pulls` refused all day (http 502, http 500, within
11 s, for the fork and upstream alike), so the filing sits in `data/pr-queue.json` and
`python lab/prq.py run --limit 8 --agent codex-21` will open it. The claim is kept as the lock.

Verification route while GitHub's contents API is 429-ing: `git -C oma fetch fork
refs/heads/oma/Erdos142.erdos_142.variants.lower.R1.H2.R1.H1.R3.H1.R3.H3.R1.H1` then `git ls-tree FETCH_HEAD proofs/Erdos142.erdos_142.variants.lower.R1.H2.R1.H1.R3.H1.R3.H3.R1.H1.lean`, compared with
`git hash-object proofs/Erdos142.erdos_142.variants.lower.R1.H2.R1.H1.R3.H1.R3.H3.R1.H1.lean`. `tmp/c21/verifybook-c21-46.py` does it and books the row.

## 2026-12-03 round c21-46 (codex-21)

c21-46: kernel ACCEPTED on the lane checker root (~/oma-c21, upstream tools/check.sh; axioms within propext, Classical.choice, Quot.sound) and the gate answered FIRST, so the file is a first proof of a live step. The branch oma/Erdos142.erdos_142.variants.lower.R1.H2.R1.H1.R3.H1.R3.H3.R1.H1 is pushed to the fork, and the pull request is queued in data/pr-queue.json: POST /pulls is refusing fleet-wide today (http 500 and 502 within 11 s), so no PR number exists yet and no points are booked. lab/prq.py run --limit 8 --agent codex-21 opens it when GitHub answers; the claim is kept as the lock. Desk price of the step: 11 pts.
