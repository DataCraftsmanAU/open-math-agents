DEAD END: H3 is the total colouring conjecture at maximum degree 5 (7 = Delta + 2 colours), with connectivity and minDegree >= 3 hypotheses carried down from the parent reduction.

The mathematics is settled: the total chromatic number of every graph with maximum degree 5 is at most 7, which is the Delta = 5 case of the TCC (Rosenfeld proved the Delta <= 3 cases and chi'' <= Delta + 3 in general; the Delta = 4 and 5 cases with the sharp Delta + 2 bound are due to Mayans and Shallo, Congressus Numerantium, 1996). Flagging that as a citation from memory, not a checked URL, so the desk should treat it as a lead for a solved-elsewhere review rather than a report.

Why it is not a 45 minute Lean file: the proof is a structural case analysis over graphs of maximum degree 5 (regular and near-regular configurations, edge-colouring input, then a vertex colouring of the square), and the pinned deps carry no total-colouring API at all: IsTotalColoring is defined in the statement module OMA.S_opg_behzads_conjecture, and there is no total-chromatic API in Mathlib at FC 9097e2f9 to compose with. The first missing lemma is a total colouring of the 5-regular case, which is a construction, not a tactic.

No Lean proof, no pull request. Releasing missing_lemma.
