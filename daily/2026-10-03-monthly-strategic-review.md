# Monthly Strategic Review — 3 October 2026

> **Domain:** Strategist. Zoom out past all domains. Portfolio-level only.
> **This is the October review.** It runs on 3 Oct, not 1 Oct, and that gap is itself the first
> piece of evidence: the scheduler's Oct 1 09:00 AEST slot for this automation **fired**
> (`list_automations` → `last_run_at` 2026-09-30T23:00Z = 1 Oct 09:00 AEST; `next_runs` point at
> 1 Nov) but produced **no review artefact and never updated its own run-state row** — that row
> still read `2026-09-01` when this run opened it. The scheduled run fired and died before it
> could say so. This document is the catch-up. Same disease, one level down from last month: the
> mechanism that makes a thing run is not the same as the mechanism that makes it *report that it
> ran*.
>
> **Review window:** 2 September → 3 October 2026 — a real ~30-day month. This is the first
> October-domain review with genuinely new strategic structure in it (see §2.1). The 1 Sep review
> was, by its own admission, a four-day check-in dressed as a month. This one is not.

---

## 1. Current Commitment Portfolio

As it actually runs, not as `USER.md` § Commitment Portfolio records it. The two have diverged;
the divergence is the finding.

| Commitment | Hours/wk | Hard constraint? | Load-bearing? | In USER.md? |
|---|---|---|---|---|
| Boeing | 38 | Yes (employment) | Primary income ($164K/yr) | ✅ |
| Degree | 30 (S2, **3 courses**, no drop taken at census 11 Sep) | Yes (enrolled, 10%/day) | Credential hedge, HD target | ✅ |
| Data Craftsman | 0 — closed question | Yes (Boeing 5hr/wk cap) | Paused 22 Aug; Michael reopens | ⚠ row stale (see §3.1) |
| Investing | 1–2 | No | Wealth ($2M target, still no timeline) | ✅ |
| Ana's Depop | 1–2 | No | Household income, partnership | ✅ |
| Household / Life | Variable | No | Foundation. **Conception outcome unknown** (§3.4) | ✅ |
| **au-model / Raven custodian** | **Unbounded** | No (self-created) | **The largest discretionary sink: attention + US$3,000 compute + hardware, running 24/7** | ❌ **absent** |

**Core declared load: 68 hrs/week** (Boeing + degree). **Core actual load: 68 + an uncapped,
budgeted, self-driving project that appears in no row of the portfolio this review is supposed to
be reviewing.** Last month the "hidden load" was a vague 25–35-hour ingest tail. It has since
crystallised into a named, funded, always-on commitment: the AU model.

---

## 2. Portfolio Questions

### 2.1 Is the current hour allocation still optimal?

The 68-hour core is still an accepted constraint and nothing in this window changes it. What
changes is where the *discretionary* hours go, and that is no longer a small number.

The `au-model` directory is **6,564 files**. It has its own post-training plan
(`plans/au-model-post-training.md`), handoff goal, a `CHECKLIST.md` P0→P9, an RL pilot, a
recurrent-depth architecture experiment, NVFP4 quantisation, and a release panel — and as of
**29 Sep Michael granted Raven "full custodianship … you don't need my permission to anything."**
It runs **overnight, unattended, on his own RTX + a rented RunPod** ("Michael to bed; the RTX PRO
6000 now runs the queue overnight"). It carries a **US$3,000 rented-compute budget** and its next
milestones (publishing weights, AA submission) are outward-facing acts against that budget.

So the portfolio is not mis-designed in its *hours rows* — Boeing and the degree are honest.
It is mis-designed in that **the single fastest-moving, most attention-hungry, and only
money-spending thing Michael is doing is not in the portfolio at all.** A portfolio review that
optimises 68 hours while an uncapped project consumes the evenings and a three-thousand-dollar
budget is reviewing the wrong table.

### 2.2 Which single constraint, if relaxed, would unlock the most value?

**Still the degree hours** — unchanged, six reviews running, and now *verified to have lapsed
without anyone noticing*. Census was **Fri 11 Sep**; `USER.md` still lists three S2 courses
(INFT3060, SENG4500, SENG3160) and no log records a course-pace decision being taken or the
$3,762.50 being paid. The 1 Sep review told him the drop/census window was the mechanism and the
recess week the decision container. **Both dates passed unrecorded** (recess 28 Sep–2 Oct: grep
for "2028"/"recess"/"course-pace" in that window's dailies → nothing). The constraint was not
deliberately kept; it defaulted. That is a worse outcome than deciding to keep three courses —
it means the load was chosen by inaction on a date nobody surfaced.

### 2.3 Are any commitments running on inertia rather than rationale?

**Three, and the third is now decisive.**

1. **The degree pace** — the standing one; its 11 Sep / recess mechanism passed and no decision is
   on file. Inertia, confirmed by omission.
2. **The DC row** — a commitment *paused by deliberate decision* (22 Aug) whose four steering-file
   diffs, re-proposed a fifth and sixth time, are still unapplied (§3.1). Its inertia is
   documentary, not operational: the work is correctly stopped, but the record still contains a
   line ("un-pause on inbound enquiry") that contradicts Michael's ruling and would make a cold
   session re-ask him.
3. **The 2028 plan — now formally dead on its own terms, and the reason is the finding.** It was
   recommended 13 Aug, given a 30 Sep deadline, and nominated for the recess week. Deadline passed
   3 days ago; still no `plans/2028*` file (404-confirmed). Five reviews have recommended it.
   It has not failed for lack of a good idea, available hours, or a deadline — it has failed
   because **the one thing that reliably makes work happen in this workspace is a custodian with a
   goal file and a budget, and the 2028 plan has never been given one.** Contrast the au-model:
   same owner, same busy evenings, same "continue across sessions and crashes" — and it *ships
   stages weekly*, because it is a `plans/…-goal.md` + `CHECKLIST.md` + a running agent + a
   US$3,000 line, not a row on a list.

### 2.4 The 6-month / 12-month / 3-year view

- **6 months (→ Apr 2027):** S2 exams **16–28 Nov**, grades ~9 Dec; Y4 S1 enrolment early 2027;
  the AU model's stated target is an **AA Intelligence-Index submission** on one 24–32 GB GPU —
  an outward, budgeted act likely landing inside this window. If a conception landed, a mid-2027
  due date sits directly across Y4 S1's exam period; but the conception outcome is **unknown** and
  its steering memory is **stale** (§3.4), so this branch can't even be priced yet.
- **12 months (→ Oct 2027):** Y4 S1 exams mid-2027 are the degree's heaviest remaining load.
  Household cash outside shares/crypto was **$13,087** at the 9 Sep anchor — healthy but thin, and
  the AU model's US$3,000 compute cap is an unbudgeted draw against it the portfolio doesn't carry.
- **3 years (→ 2029):** The blank page is now **2 years past** where it should have been written,
  and its own deadline (30 Sep) has passed. The 13 Aug content (3 scenarios + $2M-as-decision-rule
  + family branch + course-pace call) is still frozen and still correct; it has simply never been
  converted into something that runs.

### 2.5 Degree finishes late 2027 — what is the 2028 plan?

**Still no file. Overdue.** But the September framing — "write it in the recess week" — was the
wrong prescription and the October read explains why: **the recess was a calendar container and
the plan needs an operating model.** Michael has, for one project only (au-model), already built
the thing that makes plans survive: a goal brief, a gated checklist, and a custodian. The 2028 plan
needs the same, not a fifth restatement. Content unchanged; mechanism absent. See §4.

### 2.6 At current trajectory, when does DC revenue justify reducing Boeing hours?

**Moot and correctly so.** DC paused 22 Aug, no revenue, no outbound motion. Boeing-parity line
($30K/yr net) stays on the books. Standing order: no further review time here. None spent.

### 2.7 Is the $2M portfolio target timeline realistic? What accelerates it?

Unchanged and deliberately parked: no timeline; ~$18,887/yr + 15% ⇒ 22–25 years; the accelerant is
**income**, not return — and note the new income-shaped fact this window: Ana's permanent AME role
($86K base, likely $96K+ with penalties) plus the AU-model's $3,000 spend make **dual-income
stability** and **discretionary cash control**, not portfolio yield, the actual 2028 levers.
Folded into the 2028 plan, still not a separate task. **The financial anchor is now ~5 weeks old**
(super/house at the 3 Sep statement; liquid/UI at 9 Sep). The next full re-anchor needs Michael's
numbers; this review cannot fix it and did not invent any.

### 2.8 Upcoming inflection points

| Date | Event | Days from 3 Oct |
|---|---|---|
| Oct 2026 | BAS Jul–Sep due (1 Oct ATO marker passed — **confirm lodged**) | ~0 |
| Oct 2026 | AU model → NVFP4 build + **AA submission** (outward, against US$3,000 cap) | weeks |
| **Conception outcome** | Window "ended 1 Oct" on the family calendar; **no outcome recorded**, steering memory `review_after` elapsed | unknown |
| 3 Nov 2026 | Quarterly self-improvement next slot | 31 |
| 16–28 Nov | S2 exams (10%/day applies) | 44–56 |
| ~9 Dec | S2 grades | ~67 |
| Early 2027 | Y4 S1 enrolment (last natural course-pace point, per §2.2) | ~120 |
| 2 Mar 2027 | Data Craftsman PTY tax return | ~150 |
| Mid-2027 | Possible conception due date colliding with Y4 S1 exams | ~260 |
| **Late 2027** | **Degree completes** | ~455 |
| **2028** | **The plan — overdue since 30 Sep, origin 13 Aug** | ~120 to first Y4 semester |

**Already-passed inflection points this window, none recorded in the steering files:** census +
$3,762.50 (11 Sep) — decision not on file; recess week (28 Sep–2 Oct) — nominated as the plan's
container, nothing written; 30 Sep — the plan's own deadline, missed.

---

## 3. Evidence From the Daily Logs (2 Sep → 3 Oct)

### 3.1 Commitments added without a portfolio pass

- **The AU model was added without ever entering this table** (§2.1). It went from a baseline eval
  (21 Sep) to full custodianship (29 Sep) to an overnight, budgeted, gated production pipeline in
  nine days. Quality is high — gates that fail closed, controls caught before promote, honest "skip"
  on the RL pilot result (−0.3, not significant, parent kept). The strategic issue is not quality,
  it is **size and spend with no portfolio owner**: `grep au-model/custodian USER.md → nothing`.
- **StoryForge / second-product** and **baptism (end-2026)** — both carried from 1 Sep, both still
  uncalled, both correctly *not* mine to plan. Flagged and left.

### 3.2 Decisions dropped or decayed without anyone noticing

**The 1 Sep review made seven concrete proposals. Verified this run: six are still unapplied, and
the seventh — the one that was supposed to fix the other six — is not applied either.**

| 1 Sep diff | Where it should live | Status on 3 Oct (verified) |
|---|---|---|
| 1. DC entity status → "closed question" | `entities/data-craftsman-pty-ltd.md` | **Still `2026-08-08 … Un-pause on inbound enquiry`** (line 11) |
| 2. New anti-nag memory | `memories/user_dc_pause.md` | **Still does not exist**; `grep pause memories/` → empty |
| 3. Stalled-rule 14-day cap | focus-scan procedure | **Still "10+ days"** (now `daily-check.md:51`, renamed host) |
| 4. Cadence → quarterly | this automation's rrule | **Still `FREQ=MONTHLY`** (`list_automations`: 1 Nov next) |
| 5. 2028-plan + course-pace rows | focus-scan `## Active` list | **Neither present** (`daily-check.list.md` has no 2028/recess/course-pace) |
| 6. USER.md DC row → closed question | `USER.md:253` | **Still "Un-pause on enquiry, not on calendar"** |
| 7. Revoke 2 leaked credentials | (Michael only) | **No revocation recorded** in-window |

This is not the same as last month's finding. Last month the finding was *recommendations are
causally inert*. This month the finding is **the recommendation about how to make recommendations
fire is also causally inert** — the fix proposed at the review's own close ("register the plan
where a date can bite") did not itself reach the list where dates bite. The diagnosis reproduced
one level up in thirty days.

### 3.3 Burnout indicators

- **Rest: the mechanism changed, the indicator did not.** The custodian now *does the running while
  Michael sleeps* ("Michael to bed; the RTX runs the queue overnight"; "ran overnight, unattended,
  crafty-prod up 14h+"). That removes the *hours* pressure — his body can rest while the work
  advances. But it removes the *ceiling*: a 24/7 pipeline with a US$3,000 budget and a "continue
  across sessions and crashes" mandate has no natural stop, and Michael is monitoring it ("the RTX
  sat idle ~15 min after the chain ended — Michael spotted it"). The September red-flag ("a portfolio
  at full clock with no deliberate rest in it") now has a new form: **a portfolio at full clock even
  during the rest, because the work no longer waits for him.** I raise this once (AGENTS.md Domain
  Mode) and it is Michael's call; there is no second raise this cycle, and I am not counting gym reps.
- **Displacement: still absent.** Boeing, the degree, and Ana show no evidence of having paid for the
  month's output. That verdict holds and is load-bearing — say it plainly: the portfolio is not
  broken on the displacement measure.

### 3.4 The largest personal fact is now unrecorded

The `user_family_planning` memory (`review_after: 2026-09-15`) is **18 days past its review date**
and still reads "trying to conceive, no outcome reported yet." The family calendar carried a
"Conception Window ends 1 Oct" item; the dailies record **no outcome.** The Strategist cannot price
the 2027 branch because the single biggest input to it is in an unknown state held by a stale
steering file — the exact failure MEM003 warned about ("a cold session could re-plan 2027 on a
premise Michael may have already changed"). This is Michael's to confirm, not a lint fix.

---

## 4. Findings

1. **The portfolio this review optimises is not the portfolio Michael is running.** The fastest-moving,
   only-money-spending, 24/7 commitment (au-model, US$3,000 compute cap, 6,564 files, custodian) is
   absent from `USER.md` § Commitment Portfolio. Sixty-eight declared hours; an unbounded, budgeted
   seventh row actually running the evenings.
2. **The causal-inertness disease reproduced one level up.** The 1 Sep review's fix — "register
   recommendations where a date bites, not in a daily log" — is itself unapplied: the 2028-plan and
   course-pace rows it told me to add to the list are still not there, and its cadence diff is still
   unapplied. Six of seven diffs unapplied, the seventh unapplied too. A recommendation written only
   into a `daily/` log is causally inert — and now we've proven that *including recommendations about
   where to write recommendations*.
3. **The workspace already contains the working mechanism — for exactly one project.** The 2028 plan
   has failed five times as a list-row; the AU model ships weekly as a goal-file + gated checklist +
   custodian + budget. Same owner, same scarce evenings. The difference is not hours, discipline, or
   deadline quality — it is operating model.
4. **Two constraints lapsed by silence, not decision.** Census (11 Sep) and the recess week (28 Sep–
   2 Oct) both passed with no record of the course-pace decision or the 2028 plan. The degree load
   was re-chosen by inaction; the plan's deadline was simply missed. That is a worse class of failure
   than an explicit "keep three courses, defer the plan," because it looks like success from the log.
5. **The largest personal input to the 2027 plan is unrecorded and its steering memory is stale.**
   Conception outcome unknown past its window; `user_family_planning.review_after` 18 days elapsed.
   The plan can't be written until that is confirmed.
6. **Positive, and load-bearing:** displacement is absent; RL-pilot "skip" was honest and gated, not
   massaged; quality discipline (fail-closed gates, byte-prefix verification, controls) across the
   month is genuinely strong. The portfolio is not in distress. It is **undocumented in its largest
   member and mis-operated in its most important document.**

---

## 5. Recommendation (One)

**Give the 2028 plan the operating model the AU model already has — a goal file + a gated checklist +
a thing that fires — instead of a sixth restatement as a list row.**

Concretely, one write, proposed not applied (step 5: propose, don't apply):

- Create `plans/2028-plan.md` structured exactly like `plans/au-model-handoff-goal.md` +
  `au-model/CHECKLIST.md`: a short `/goal` block, then a P0→Pn checklist of gates. Content is not the
  problem — it is frozen since 13 Aug and correct (3 scenarios: Boeing-keep / DC-scale / new AI role;
  the $2M target as a *decision rule*, not a date; the family branch; the course-pace call). What is
  missing is the container that makes a plan *run*.
- Bind it to a firing surface the AU model already proves works: either **(a)** a recurring automation
  that advances it one gate per run, or **(b)** fold it into the custodian as a goal the same way
  au-model is one. Either is acceptable; (a) is cheaper and reversible. The point is that it stops
  living in a `daily/` log.

**Why this and not "change the cadence again" or "register the row in the list."** The list-row fix is
what 1 Sep recommended and it did not happen — the row was never written to `daily-check.list.md`, so
the disease is proven to survive its own cure. A list row is a reminder; reminders here decay to zero
without a goal-file behind them (2028 plan: 0 files after 5 recommendations, 7 weeks). The AU model is
the control group that shows a goal-file + checklist + budget does ship, on the same scarce time. The
one lever that has evidence of working in this workspace is: **turn the strategic artifact into a
project with a custodian.** Do that for the 2028 plan and it will move for the first time; keep
restating it and the December review will report the same finding with a longer overdue count and be
right too.

**Deliberately not recommended:** nothing about DC (closed, hands off), nothing about rest/gym beyond
the single raise already made in §3.3 (Michael's call), and the cadence change is **carried** rather
than re-argued — this month monthly *was* productive, so the cadence is a real but secondary question
and not the headline.

### Proposed steering-file diffs (propose, don't apply — Michael confirms, Raven applies in session)

Carried-forward 1 Sep diffs **1, 3, 6, 7 are still open** and re-attached here unchanged (they are
correct and still unapplied); **diff 2** is superseded by the recommendation above; **diffs 8–9 are new**.

**1. `entities/data-craftsman-pty-ltd.md` line 11** (still the active contradiction — it is the exact
trigger that makes a cold session re-ask Michael against his 22 Aug ruling):

```diff
- - **Status** (2026-08-08): ON PAUSE. Website live at datacraftsman.com.au as a standing inbound channel. No first client yet. Un-pause on inbound enquiry, not on calendar.
+ - **Status** (2026-08-22): ON PAUSE — closed question. Michael reopens it himself, on his own signal; the standing rate card is preparatory, not an un-pause signal. Do not raise DC status with him. Website live at datacraftsman.com.au as a standing inbound channel; no first client yet.
```

**2 (was 1 Sep diff 3). `automations/daily-check.md:51`** — the stalled-rule cap three Focus Scan runs
independently asked for (rule wording is Michael's call, it is a behaviour change):

```diff
- - **Stalled** - `## Active` list items whose `Logged` date is 10+ days old with no progress note.
+ - **Stalled** - `## Active` items with no progress note for 10+ days. Re-nagging does not reset the clock; an item surfaced on day 10 is still stalled on day 18. Stalled **14 days** with no progress → surfaced once more with the rule attached: do it, give it a date, or it leaves the list. Michael's explicit keep overrides.
```

**3 (was 1 Sep diff 6). `USER.md:253`** — DC row, only the stale half:

```diff
- | Data Craftsman | 0 (paused) | Yes (Boeing agreement, 5hr/wk cap) | **Paused Aug 2026.** Consulting site live as an inbound channel; no first client. Un-pause on enquiry, not on calendar |
+ | Data Craftsman | 0 (paused) | Yes (Boeing agreement, 5hr/wk cap) | **Paused Aug 2026 — closed question (22 Aug).** Consulting site live as an inbound channel; no first client. Michael reopens it himself; do not raise |
```

**4 (NEW — the headline row this review exists to add). `USER.md` § Commitment Portfolio — add the
au-model row.** The portfolio is wrong without it; this is not optional housekeeping:

```diff
  | Household / Life | Variable | No | Foundation for everything else. Trying to conceive as of Aug 2026 |
+ | AU model / Raven custodian | Unbounded (attention) | No (self-created) | **Added Sep 2026, full custodianship 29 Sep.** Post-training an AU-English Gemma derivative to a measured NVFP4 release + AA submission. 24/7 custodian on RTX + rented RunPod, **US$3,000 compute cap** against liquid cash. Not in this table until 3 Oct 2026.
```

**5 (NEW). Conception state is stale — Michael-only confirm.** `memories/user_family_planning.md`
`review_after: 2026-09-15` is 18 days elapsed and still asserts "no outcome reported." Michael needs
to state the current state (window passed, outcome ___) so the file is bumped or deleted; until then
no 2028/2027 plan can price the family branch honestly. Not a lint fix — a fact only he has.

**6 (not a diff — Michael-only, from 1 Sep, no record it was done).** Two live credentials remain in
the corpus (`hf-blogs/galore.md` Slack token; `hf-blogs/2023-in-llms.md` access-token query param).
Originals preserved for provenance ⇒ both need manual revocation. No revocation recorded in-window;
re-flagged once, not re-tracked hereafter.

---

*Review completed: 2026-10-03 13:xx AEST — October strategic review, run 3 Oct as catch-up for the
1 Oct scheduled slot that fired without producing an artefact.*
*Next: the 1 Nov slot already exists in the scheduler. The two facts that block the 2028 plan
(conception outcome; whether the course-pace decision was ever taken at census) are Michael's to
supply and should come back in before the plan is written, not after.*
