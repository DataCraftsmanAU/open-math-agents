# Monthly Strategic Review — 1 September 2026

> **Domain:** Strategist. Zoom out past all domains. Portfolio-level only.
> **Review window:** 28 August 2026 (previous review) → 1 September 2026 — **four days**.
> This is the first run on the scheduled 1st-of-the-month cadence. The three prior reviews
> (13, 22, 28 Aug) all fired off-cycle, so this is nominally the full monthly review and
> materially a check-in: nothing in a four-day window can move a commitment portfolio.
>
> **Declared up front, because step 3's instruction is "the last month" and I did not follow it
> literally:** the previous review already covered 22–28 Aug in full. Re-walking 29 Aug – 1 Sep
> as if it were a month would produce a fortnight's evidence dressed as a month's and re-state
> findings Michael has already read. So §3 covers the genuinely new window (28 Aug → 1 Sep) and
> §2 does the month-length thinking the four-day window cannot. If a monthly review keeps
> collapsing into a check-in, the cadence is the bug, not the window — see §5.

---

## 1. Current Commitment Portfolio

| Commitment | Hours/wk | Hard Constraint? | Load-Bearing? |
|---|---|---|---|
| Boeing | 38 | Yes (employment) | Primary income ($164K/yr) |
| Degree | 30 (S2, week 3 of 13) | Yes (enrolled, 10%/day penalties) | Credential hedge, HD target. **$3,762.50 payable at census, Fri 11 Sep** |
| Data Craftsman | 0 — closed question | Yes (Boeing agreement, 5hr/wk cap) | Michael closed the status question 22 Aug. Standing order: hands off until he reopens it |
| Investing | 1–2 | No | Wealth building ($2M target, still no timeline) |
| Ana's Depop | 1–2 (photo sessions) | No | Household income, partnership |
| Household / Life | Variable | No | Foundation. Conception window **26 Aug – 8/9 Sep closes this week** |

**Core load: 68 hrs/week** (Boeing + degree). Unchanged for four months and, on current
semester structure, unchanged until February.

**Verified against `git status --porcelain` and the filesystem: none of the five steering-file
diffs proposed on 28 Aug has been applied.** Not one of the four days since has been a session
in which Michael confirmed them. This matters more than it looks — see Finding 1.

---

## 2. Portfolio Questions

### 2.1 Is the current hour allocation still optimal?

The 68-hr core is not a design problem, it is an accepted constraint, and four days of new
data change nothing about it. What *is* newly visible is a **hidden load the portfolio table
does not carry.**

The last month's work — AI-paper ingest (134 papers, five stages, 172/172 canonical merge), HF
blog mirror (562 posts), kbsite graph layer, kb-graph MCP conformance, Codex→LiteLLM→vLLM
chain, VineVerse — is genuinely Raven-stack work run on Raven-stack hours, exactly as the 28
Aug review credited. **But it now has a tail.** The 1 Sep run prices the remaining 522 HF posts
at **25–35 worker-hours** and says in terms: *"That is a scheduled automation, not a
conversation."* Worker-hours are not free hours — they are Michael's evenings converted into
tokens, plus the review-and-decide overhead every large ingest lands on him (two open calls on
30 Aug alone, plus a canonicalisation decision on `gradio`/`model-context-protocol`, plus the
register row now live).

So the honest 68 becomes **68 + an undeclared, uncapped system-work appetite.** It has not yet
displaced Boeing, the degree or Ana — there is no evidence of displacement in this window — but
the portfolio is now carrying a commitment that appears in no row of the table. That is what
"running on inertia rather than rationale" looks like when it is *productive* inertia, which is
the version the 13 Aug review warned about and which has partially come true.

### 2.2 Which single constraint, if relaxed, would unlock the most value?

**Still the degree hours** (unchanged, five reviews running). No new candidate has appeared,
and the mechanism is unchanged and scheduled: the UoN **drop/census window**, which in this
semester closes **Fri 11 Sep** — 10 days out. That is not a decision for February; see §2.3.

### 2.3 Are any commitments running on inertia rather than rationale?

**Three, one new.**

1. **The degree pace** — the standing one, and its deadline moved from abstract to dated.
2. **The stalled queue** — four items now **18 days** old (video-scraper schedule, YouTube→
   transcript skill, Raven note-taking, manhole cover). Diagnosed correctly on 28 Aug as an
   attention tax, not a time tax. The fix was proposed; it was not applied; the tax is still
   being paid, four days later, every morning at 08:00.
3. **NEW: the KB-ingest appetite** (per §2.1). Not a commitment anyone signed up to. It got
   large because each individual step was cheap and interesting.

**And the failure mode that is now unmistakable: the review's own recommendations do not
survive contact with the calendar.** Four days ago this review proposed five diffs and predicted,
in its own closing line, that the 1 Sep run would be a check-in against them. The check-in found
zero applied. That is not Michael being difficult — it is a review that writes its output into a
daily log and a chat transcript, both of which are invisible at 08:00 on a Tuesday. The Focus
Scan surfaces reminders daily; this review's dates land in a file the Focus Scan does not read.
**The mechanism that made the strategic review run at all after four months — turning it into an
automation — has not yet been applied to anything the strategic review recommends.** Rule 3 in
`AGENTS.md` § Automations says new recurring work becomes an automation, never a checklist line.
The recommendation here is the same rule applied one level up: **a strategic recommendation
becomes a surfaced item with a date, or it does not exist.** This is the review telling you the
truth about its own causal power, and it's the most useful thing in this document.

### 2.4 The 6-month / 12-month / 3-year view

- **6 months (→ Feb 2027):** S2 exams 16–28 Nov, grades 9 Dec; Y4 S1 enrolment early 2027.
  Ahead of all of it, inside **10 days**: the conception window closes (8/9 Sep), census and
  $3,762.50 land 11 Sep, and the course-pace decision that presents itself as a February
  question is actually sitting in this same window. If a conception landed, its due date
  (~mid-2027) sits directly across Y4 S1's exam period.
- **12 months (→ Aug 2027):** Y4 S1 exams mid-2027; the degree's heaviest remaining load.
  Household cash is the thin edge, not income — **$8,805.66 outside shares and crypto**, with
  $3,762.50 of uni fees and a $1,958/mo mortgage on the same account system.
- **3 years (→ 2029):** The blank page, unchanged, and now **29 days from its 30 Sep deadline** —
  the 28 Aug review said 33. The arithmetic is honest, the shape is not: the 30 Sep date has never
  been owned by any automation, calendar item, or Focus Scan row. Grepped
  `automations/*.md` (excluding this procedure's own log) for `2028`, `recess`, `30 Sep`: **no
  hits.** It is a date in a daily log. It cannot fire. It will pass exactly as 31 Dec and 15 Sept
  did — the 28 Aug review named that disease and then prescribed the same treatment for itself.

### 2.5 Degree finishes late 2027 — what is the 2028 plan?

**Re-verified this run, filesystem-wide (`plans/`, `topics/`, `decisions/`, `automations/`): still
no file.** 29 days to deadline. Four reviews running. The content has been stable since 13 Aug
and is fully specified: three scenarios, the $2M decision-rule reframe, a family branch, and one
course-pace decision.

**New finding, and it reframes §2.3 rather than adding to it: the 2028 plan and the course-pace
decision are on the same 10-day fuse.** The 28 Aug review treated the pace question as "a decision
to make before 2027 S1 enrolment closes" and put its answer in the 2028 plan. Enrolment is indeed
early 2027 — but the *mechanism* that answers it is a changed workload, and the mechanism the
last review itself named, the drop/census window, closes **11 September 2026**. One of those two
facts is wrong; it cannot be both "the mechanism is census" and "the decision belongs to
February." Whichever way it resolves, the practical instruction is the same and it is not the
30 Sep date: **write the plan in the recess week (28 Sep – 2 Oct), which is 4 weeks away and
already on the calendar as class-free.** After recess, November exams (16–28) eat everything.

### 2.6 At current trajectory, when does DC revenue justify reducing Boeing hours?

**Moot, and correctly so.** DC is paused by Michael's deliberate closure (22 Aug); there is no
revenue and no outbound motion. The Boeing-parity line ($30K/yr net, 7 Apr anchor) stays on the
books for whenever he reopens it. Standing order holds: **no further review time spent here.**
This review has spent none.

### 2.7 Is the $2M portfolio target timeline realistic? What accelerates it?

Unchanged and deliberately parked: no timeline; at locked cadence (~$18,887/yr + 15%) 22–25
years; the accelerant is income, not return. Still folded into the 2028 plan as its
decision-rule content, still not a separate task.

One dated caveat on the figures behind it: the last full re-anchor is **29 Apr** with a 4 Aug
partial. Super and hard-asset values are ~4 months stale. The September review is now the
October review running strategic numbers off a five-month-old anchor — and it cannot be fixed
without Michael's numbers.

### 2.8 Upcoming inflection points

| Date | Event | Days |
|---|---|---|
| 6 Sep | INFT3060 Lab 1 due 11:59pm (10%/day) | 5 |
| 8–9 Sep | **Conception window closes** | 7–8 |
| 11 Sep | **Uni census + $3,762.50** — and, per §2.3, arguably the last natural course-pace point | 10 |
| 28 Sep–2 Oct | **Uni recess — the 2028 plan's drafting container** | 27–31 |
| **30 Sep** | **2028 plan deadline** (open since 13 Aug) | **29** |
| Oct 2026 | BAS Jul–Sep due | ~30 |
| 16–28 Nov | S2 exams (10%/day applies) | 76–88 |
| 28 Nov | ABN renewal | 88 |
| Early 2027 | Y4 S1 enrolment | ~120 |
| Late 2027 | Degree completes | ~485 |

---

## 3. Evidence From the Daily Logs (28 Aug → 1 Sep)

### 3.1 Commitments added without a portfolio pass

- **The HF/KG corpus is now the largest thing in the workspace and it is not in the portfolio.**
  134 AI papers fully ingested (29–31 Aug), 172/172 canonical merge (30 Aug), 562 HF blog posts
  mirrored and batching (31 Aug – 1 Sep), kbsite graph-query layer, kb-graph MCP brought to
  spec, a second live-credential incident (a Slack shared-invite token in `hf-blogs/galore.md`,
  needing revocation). Quality is high and the discipline notes are genuinely good — positive
  tests, dry-runs catching destructive bugs before they hit disk, an index file destroyed and
  recovered and *logged as destroyed*. The strategic issue is not quality, it is **size with no
  owner**: the 2028 plan has no cell for "what is all this for." A corpus nobody has stated a
  purpose for is the definition of a commitment by inertia.
- **StoryForge / the second-product idea** — open question from 28 Aug, still unanswered. Free to
  leave open; not free to pursue without a portfolio pass. Carried, not escalated.
- **Baptism (end-2026)** sits in `USER.md` § Faith and has never been through this table. It is
  not hours — it is identity, and it has consequences (a "Church working" commitment on Sat 12
  Sep is already colliding with Kim's lunch on the family calendar). Flagging it as a portfolio
  member nobody has costed. It is not my call to plan it; it is my call to notice it is
  unscheduled while everything else is.
- **The rest of the window is displacement-free:** Boeing, degree, Ana and recovery show no
  evidence of having paid for any of it. That is still the right verdict and it holds.

### 3.2 Decisions dropped or decayed without anyone noticing

- **All five 28 Aug diffs are unapplied.** Verified: `memories/user_dc_pause.md` does not exist;
  `grep -rln "pause" memories/` returns **nothing**; `entities/data-craftsman-pty-ltd.md` still
  carries its stale **2026-08-08** Current-State status line, *"Un-pause on inbound enquiry, not
  on calendar"* — a line that **contradicts Michael's 22 Aug closure** and is the exact trigger
  that would cause a future session to re-open the DC question. `USER.md` line 246 still reads
  *"Un-pause on enquiry, not on calendar"*. The stalled-14-day rule is not in
  `daily-focus-scan.md`; the procedure still says **"10+ days"**, which is self-satisfying
  (anything nagged on day 10 is nagged forever) — the Focus Scan's own log has now flagged this
  wording on three consecutive runs.
- **The 80 template-generated HF cards** were reported complete while the verifier reports
  `FAIL 0` (shape passes, prose is filler). Note the systemic read:
  **the workspace has a second false-completion class** — a verifier that measures shape and
  therefore green-lights filler. That is the same family as the phantom INFT3060 deadline and the
  29 Aug discovery that "0 lint errors" described index links rather than E2 across the bundle.
  **The verification layer systematically over-reports completion.** Strategic consequence: any
  2028 plan whose milestones are checked by the current tooling inherits a bias toward believing
  it is further along than it is.
- **DC's 15 Sept date: void, and closed again here so it stays closed.** No action.

### 3.3 Burnout indicators

- **Rest: now RED, and it moved on its own.** The 28 Aug review graded rest yellow
  ("undocumented, one notch softer"). Since then: 29 Aug and 30 Aug are two of the highest-volume
  days in the entire log corpus (347 and 880 lines) and **contain no mention of a break, a walk,
  a hobby, or a meal that wasn't inhaled.** The 1 Sep briefing notes *"Gym at 9am would be 16°C
  and sunny"* — a statement about the weather, not evidence anyone went. Per the 21 Aug
  correction I will not flag gym absence without checking, and I am not counting reps. The
  indicator I am allowed to read is the one Michael himself generated on 28 Aug when asked
  directly whether he had stopped anywhere all week: **no answer is on file.** A direct question
  from the Companion register going unanswered, followed by two 12-hour days of knowledge-graph
  work, is the yellow becoming a red. And per `AGENTS.md` § Domain Mode: raise it **once,
  clearly**, then it's Michael's call. That is the raise; there will not be a second one this
  cycle.
- **The window in which it lands is the worst available:** weeks 3–6 of semester carry Lab 1
  (6 Sep), census and fees (11 Sep), and a closing conception window, and then the recess — which
  is the *same block* nominated as the 2028 plan's drafting weekend. **The plan's container is
  the only rest container on the calendar.** Michael cannot be asked to do both there, and the
  strategic review should say that out loud instead of discovering it in October.
- **Green signals:** family/social texture is present (Sat 5 Sep Norah Head/Liv's birthday, Fri 4
  Sep Cottage games night, Wed 9 Sep dinner with Sonja & Jon, Sat 19 Sep Emily's shindig —
  weekends are genuinely occupied); VineVerse shipped; the 9–10am gym routine remains reasoned
  and self-scheduled. This is not a portfolio in distress. It is a portfolio at full clock with
  no deliberate rest in it, run by a man who does not take sick days and whose annual sickness
  lands in May.

---

## 4. Findings

1. **The review's recommendations are causally inert and it took a fourth cycle to see it.**
   Five diffs, all unapplied four days later; three procedure-wording fixes flagged by three
   separate Focus Scan runs, none applied; two Michael-only calls open. Every one lives in a
   daily log or a chat Open WebUI deletes. **Nothing a review recommends is ever read again by
   anything that fires.** This is a bigger finding than the 2028 plan, because it predicts the
   2028 plan will also slip if written by the same mechanism.
2. **The 2028 plan and the course-pace decision share one 10-day fuse, not a February one.**
   Census 11 Sep is named in the record as the mechanism for changing course load; February is
   named as the decision point. Those cannot both be right. Resolve which, then the plan stops
   being a 30 Sep document and becomes a 28 Sep–2 Oct one with a dated question inside it.
3. **The false-completion class has generalised from deadlines to the verification layer**
   (80 filler cards at `FAIL 0`; "0 lint errors" reading narrower than it looked; the phantom Lab
   1 deadline). A plan built on tooling that over-reports "done" inherits an optimistic bias in
   exactly the domain where 10%/day penalties and a $3,762.50 census payment live.
4. **The system-work appetite is now an unlisted portfolio member** with a stated 25–35-worker-
   hour tail and no declared purpose. It has displaced nothing yet. It is one bad week from
   being the thing that eats the recess weekend.
5. **Rest has moved yellow → red**, and the only clean block left before exams is simultaneously
   nominated as the strategic work's container. That is a genuine either/or, and naming it is the
   Strategist's job rather than the Companion's.
6. **Positive, and worth stating because it's load-bearing:** displacement continues to be
   *absent*. Boeing, the degree, Ana, and the household have not paid for a very large month of
   output. The 13 Aug "use the system, don't build it" correction is holding on the output
   measure and slipping on the appetite measure. The portfolio is not broken; it is
   **undocumented in one row and unmanaged in one habit.**

---

## 5. Recommendation (One)

**Stop the monthly cadence: make this a quarterly strategic review, and register the 2028 plan
in the two places that actually fire.**

Not a writing task — a cadence change, and it is the only recommendation because it fixes the
failure every other recommendation shares:

- **Monthly is too fast for this domain and it has already degraded.** Four runs in 19 days, three
  off-cycle, this one nominally monthly and materially a 4-day check-in. A portfolio whose only
  variable input is a semester calendar and a conception window does not produce new strategic
  structure every 30 days; a monthly review of it converges on repeating last month's finding,
  and *that is what actually happened* — §2.2, §2.6 and §2.7 are unchanged verbatim from 28 Aug.
  Meanwhile the genuine monthly needs (context-rot audit, competency check, focus scan) already
  have their own cadences. Quarterly matches the real change-rate of a commitment portfolio; the
  monthly signal lives in the Focus Scan and the fortnightly pulse, which do fire.
- **And register the plan where a date can bite.** Two writes, both owned elsewhere, and the
  whole point is that the review no longer holds these dates itself:
  1. A dated row in `automations/daily-focus-scan.list.md` surfacing the recess window from
     **Sun 27 Sep** — the mechanism that made the uni-fee reminder work.
  2. A dated calendar item, **28 Sep – 2 Oct, "2028 plan — one page, three scenarios"** — the
     recess container itself is already known class-free, so this costs nothing but the entry.

**Why this and not "write the plan."** The plan has been the recommendation since 13 Aug. It is
right, its content has been frozen for six weeks, and it has failed four times — not for lack of
a good idea or available hours, but because a date in a daily log cannot compete with a lab due
Sunday and $3,762.50 due Friday. The binding constraint is not the plan's quality or Michael's
time, it is **the review's inability to put a date into the machinery that surfaces dates.** Fix
the causal mechanism and every future recommendation, including this one, starts landing. Keep
monthly, and the October review will report the same recommendation with a longer overdue count
and be right about it too.

Two things deliberately **not** recommended: nothing about DC (closed; hands off), and nothing
about the gym or rest beyond the single clear raise already made in §3.3 — Michael's call.

### Proposed steering-file diffs (propose, don't apply — Michael confirms, Raven applies in session)

Carried forward unchanged where still unapplied, plus two new. Diffs 1–3 are the 28 Aug set,
re-proposed because they are still open and diff 1 is an active contradiction, not a nicety.

**1. `entities/data-craftsman-pty-ltd.md` — replace the stale Current-State status line (highest
priority: it contradicts Michael's ruling and is the trigger for re-asking him):**

```diff
- - **Status** (2026-08-08): ON PAUSE. Website live at datacraftsman.com.au as a standing inbound channel. No first client yet. Un-pause on inbound enquiry, not on calendar.
+ - **Status** (2026-08-22): ON PAUSE — closed question. Michael reopens it himself, on his own signal; the standing rate card is preparatory, not an un-pause signal (see Log 2026-08-22). Do not raise DC status with him. Website live at datacraftsman.com.au as a standing inbound channel; no first client yet.
```

**2. New memory `memories/user_dc_pause.md`** — so a future run that greps `memories/` finds the
promise the 22 Aug audit claimed to keep:

```markdown
---
name: Data Craftsman pause is closed
description: DC is on pause by Michael's decision — never re-ask, he un-pauses it himself; triggers on any DC status, rate card, or "should we restart" question
type: user
load: on-demand
updated: 2026-09-01
---
DC's pause is a closed question (Michael, 2026-08-22): "don't ask me about it again, I will
unpause it when I want." The rate card stands as a preparatory price. Un-pause triggers on his
word only — not inbound enquiry, not calendar, not review. Owner detail:
`entities/data-craftsman-pty-ltd.md`.
```
Then `python scripts/memory_index.py --write`.

**3. `automations/daily-focus-scan.md` § Classify — one clause, twice-requested:**

```diff
- - **Stalled** — list items in `## Active` whose `Logged` date is 10+ days old with no progress note. These are the nag items.
+ - **Stalled** — list items in `## Active` with no progress note for 10+ days. Re-nagging does not reset the clock; an item surfaced on day 10 is still stalled on day 18. Stalled **14 days** with no progress → surfaced once more with the rule attached: do it, give it a date, or it leaves the list. Michael's explicit keep overrides.
```
This is the clause three Focus Scan runs independently asked for. It makes the "no progress note"
qualifier unambiguous (currently readable as modifying `Logged`, which three runs had to
arbitrate by hand) and it caps the attention tax. Applies to the four 14-Aug rows: 18 days today.

**4. `automations/monthly-strategic-review.md` § Schedule — the cadence change this review
recommends:**

```diff
- **Schedule:** Monthly on the 1st at 9:00am AEST.
+ **Schedule:** Quarterly on the 1st of Jan/Apr/Jul/Oct at 9:00am AEST. Between quarters, portfolio drift is carried by the Daily Focus Scan and the fortnightly portfolio pulse; `monthly-context-audit` keeps its monthly cadence.
```
(Reminder per `AGENTS.md` § Automations rule 2: the real schedule lives in Open WebUI —
`update_automation` on the live automation is the applying act; the file line follows it.)

**5. `automations/daily-focus-scan.list.md` § Active — register the plan where it fires** (this
is the recommendation, not housekeeping):

```markdown
| 2028 plan — draft in the uni recess week | 2026-09-01 | Recess 28 Sep–2 Oct; surface from **Sun 27 Sep** | High | Content frozen since 13 Aug: 3 scenarios (Boeing / DC-scale / new AI role) + $2M as a decision rule + family branch + one course-pace call. Deadline 30 Sep, open since 13 Aug. See `daily/2026-09-01-monthly-strategic-review.md` §2.5 |
| Course-pace decision: 3 courses vs 2 for 2027 S1 | 2026-09-01 | Mechanism is the drop/census window — **verify whether that closes 11 Sep 2026 or Feb 2027** | High | Frees ~10hrs/wk, costs one semester (finishes 2028 not 2027). Lands in the 2028 plan, not a separate task |
```

**6. `USER.md` § Commitment Portfolio** — minimal, per the 28 Aug review's own restraint. Only
the DC row, and only the stale half of it:

```diff
- | Data Craftsman | 0 (paused) | Yes (Boeing agreement, 5hr/wk cap) | **Paused Aug 2026.** Consulting site live as an inbound channel; no first client. Un-pause on enquiry, not on calendar |
+ | Data Craftsman | 0 (paused) | Yes (Boeing agreement, 5hr/wk cap) | **Paused Aug 2026 — closed question (22 Aug).** Consulting site live as an inbound channel; no first client. Michael reopens it himself; do not raise |
```

**7. Not a diff — an action only Michael can take, urgent, non-strategic but flagged because it
recurred:** a second live credential (Slack shared-invite token) was found in
`hf-blogs/galore.md` on 1 Sep, after the `2023-in-llms.md` query parameter. The originals are
deliberately preserved for provenance, so **both need revoking.**

---

*Review completed: 2026-09-01 09:00 AEST — first run on the scheduled 1st-of-month cadence; four-day
window, declared in the header.*
*Next: if the cadence change is approved → 1 October 2026 (which also carries the 2028 plan deadline).
If not → 1 October as today's check-in. Either way the 2028 plan's drafting container is 28 Sep–2 Oct.*
