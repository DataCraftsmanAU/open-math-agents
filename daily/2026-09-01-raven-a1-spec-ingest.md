# 2026-09-01 — Raven session (evening): SENG4500 A1 spec → KB

## Ingest: SENG4500 Assignment 1 (Sockets) specification

Michael dropped `A1 Spec.txt` (chat attachment) with "Add To Kb". Routed to the
**University & Coursework** domain, SENG4500 — the course page already existed, so this
folded into it rather than creating a concept.

**What's now in the KB** (`kb/`, seven files touched):
- `raw/seng4500-a1-sockets-specification-a66aa5f4.md` — full spec text, each section tagged
  with the chat chunk (`[C1]`–`[C11]`) it arrived in, so a later re-diff against the real
  `.txt` can locate every seam.
- `sources/seng4500-a1-sockets-specification-a66aa5f4.md` — the summarised view, `inbox` tagged.
- `concepts/seng4500-network-distributed-computing.md` — new `## Assignment 1 - Sockets`
  section (function/error table, protocol constraints, the 50-point rubric, GenAI rules) +
  a `## Sources` bullet. `timestamp` → 2026-09-01.
- `raw/index.md`, `sources/index.md` — bullets inserted into `## University & Coursework`
  beside their SENG4500 siblings.
- `raw/manifest.json` — one entry appended to `pages[]`.
- `scripts/taxonomy.json` — new source **appended** to the existing SENG4500 entry's
  `sources`; entry timestamp bumped. Nothing regenerated.
- `log.md` — new `## 2026-09-01` entry (newest-first preserved). `index.md` Sources count
  recomputed to 1039 from disk.

**Lint:** 105 errors before, 105 after. Zero findings against either new page. The two E5s
that showed up in the delta are line-number drift from my log insertion, not new errors —
the same two pre-existing malformed 2026-08-31 headings.

## What the spec actually is (worth Michael knowing before he opens Canvas)

TCP client/server stockroom inventory service, **protocol designed and marked separately**.
Four functions (look up / reserve / add / list-by-category), seeded from a 3-row CSV the
client must never read directly. Nothing persists — stock resets on restart.

**The rubric is the argument:** server code **15**, client code **10**, video presentation
**10**, protocol design **5**, error checking **5**, code quality **5** = 50. Server code is
30% of the marks; the protocol elegance worth sweating is 10%.

Presentation has two live components that cannot be faked: a **Wireshark trace captured on
the video**, and a **live coding** change (reject reservations > 5 units even when stock
allows) — compiled and re-demonstrated in the same 10 minutes. That's the risk item, not
the code.

GenAI: research, IDE autocomplete and debugging — yes. Generating submitted code blocks —
no. **Any GenAI during the presentation — no.** Prompts must be recorded and the README must
cite the use.

## Gaps in the capture — recorded, not smoothed

The attachment arrived as 11 non-contiguous, partially overlapping chunks. Two regions are
likely missing entirely: **the due date** and the **assignment weighting**. Both are stated
as gaps on the raw page. The 20% weighting I put on the concept page is attributed to the
Lecture 1 slides, *not* to this spec, and says so inline.

The `.txt` is **not on this filesystem** (verified with `find /`), so `resource` is
`file://UNKNOWN/A1 Spec.txt` — sentinel, not a guessed path. Third instance of that pattern
(lec03-4.pdf on 2026-08-31, the `/tmp/transcript.txt` collision on 2026-08-30).

## Bugs in my own work, caught before they shipped

Four, all caught by asserts I wrote into the ingest script — which is the point of them:
1. `encoding="ls"` where I meant newline control — typo, caught on read-back before running.
2. Slug suffix `990696a8` **invented**. Real convention is `sha256(resource)[:8]` =
   `a66aa5f4`. Caught by a self-written positive control. Wrong suffix = Step-2 dedup
   silently duplicates the source on re-ingest.
3. Assumed an `## Ad-Hoc Captures` heading exists. It doesn't — prior ingests appended at
   end-of-file, which is how the 08-30/31 SENG4500 bullets ended up filed under
   `### Software Engineering — Web Development`. Inserted into the right section instead.
4. Assumed both JSON files were LF. `manifest.json` and `taxonomy.json` are **CRLF**; a
   `json.dumps` round-trip would have rewritten ~28,000 lines and buried the real edit.
   Switched to surgical inserts that preserve the file's own line endings.

Also found, pre-existing and untouched: `sources/index.md` carries **two NUL bytes** at
byte 194,047–194,049, inside a Qwen3-Embedding-0.6B abstract bullet — that's why grep calls
it a binary file. And `raw/manifest.json` listed 1,023 entries against 1,034 raw pages before
this run (now 1,028 against 1,039): a standing W1 gap, warnings only, that predates me.

**Another session was writing the same bundle mid-run** (it added Lecture 4 and 5, moving
`sources/` 1034 → 1039 and the root count under me). So the script recomputes index counts
from disk instead of incrementing, and compare-and-swaps every shared file before writing.
Same failure family as the HF_KB assigner race from earlier today.

Durable version saved as `memories/reference_kb_write_mechanics.md` (on-demand) + index
regenerated. Scripts: `scripts/oneoff/2026-09-01-kb_a1_spec_raw.py`,
`2026-09-01-kb_a1_spec_foldin.py` (dry-run first, then `--write`).

## Michael's queue, unchanged from handover

Naming proposal · the template-card decision (**118** cards, not 80) · five credentials to
revoke · eight unresolved impossible bylines · a stale `rules.md` only he can edit · whether
the 1,200–3,500 card band means anything. Plus now: **SENG4500 A1's due date is on Canvas,
not in the spec** — worth pinning into the Focus Scan once he has it.

## Addendum: the missing due date was already in the bundle

After writing the gaps section above, I grepped the existing SENG4500 captures for
`assignment|due` — and the **course outline** already answers it.
`seng4500-network-distributed-computing-s2-2026-0a8ab5e1` (from `SENG4500-2026-S2-ALL.pdf`,
captured 2026-08-09) carries the teaching schedule:

> `5  14 Sep  OSI Application Layers  UDP  Assignment 1 due`

So **A1 is due in Week 5 — the week beginning Monday 14 September 2026**, which is 13 days
from today and three days after census (11 Sep). The exact day is still only on Canvas; the
outline gives the week, not the date, and the spec itself gives neither. Folded into the
concept page as a cross-source join, attributed to the outline rather than to the spec,
because attributing it to the spec would be exactly the fabrication the sentinel exists to
avoid.

That same grep surfaced a second thing worth Michael's attention: the outline schedules the
**mid-term exam in the Week 7 lecture (5 Oct)**, while this page's `notes` record the mid-term
as **moved to Week 8** for a public holiday. The outline predates the change, so it is the
stale of the two — not a genuine conflict, but Week-numbered dates off that PDF should not be
planned around without checking Canvas. Flagged inline on the concept page rather than sent to
§ Unresolved, since date order settles it.

**Lesson, saved to `kb/log.md`:** before calling a capture incomplete, grep the bundle. The
gap may already be filled by a page from a different source — and the join is worth recording
as a join, naming which page supplied which fact.
