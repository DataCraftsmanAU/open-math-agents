# daily/

One file per day: `YYYY-MM-DD.md`. **Append-only. Never edit or delete an entry.**

This is the event layer. If something *happened* — delivered, paid, decided, shipped, sat the
exam, went live, got corrected — it goes here, dated, and stays exactly as written. State
lives with its owner (`USER.md`, `TOOLS.md`, an `entities/` page); this is the record of what
occurred, and a rewritten history is the one thing in the workspace that cannot be recovered.

## Shape

There is no fixed template — the old five-part study-session template was written when Raven
only did coursework, and had matched no recent log for months. It was removed 2026-08-12.

What every log actually has:

```markdown
# YYYY-MM-DD (Weekday)

## <Whatever happened>
- Details, with sources linked.

## Session Log
- (YYYY-MM-DD) One line per event. What changed, and where it was written.
```

Two things earn their keep and should not drift:

- **`## Session Log` at the bottom** — one dated line per event, in Raven's own words. This is
  what the monthly audit and the quarterly self-improvement loop actually read. A log with
  rich prose and no Session Log is unreadable by anything but a human.
- **Sources linked inline.** A figure with no link is a figure nobody can re-check, and
  `memories/feedback_verify_derived_numbers.md` exists because of one that wasn't.

## Generated logs

Automations write here too — `daily-calendar`, `daily-news`, `daily-model-check`. They own
their own sections and their own generated artefacts (`daily/family-calendar-snapshot.md`).
They may **not** write to steering files, `memories/` or `entities/`; those changes are
proposed as diffs in the automation's chat and applied by Raven in session. See
`automations/README.md`.

## Reading

Session startup reads today's log and the most recent prior one, and no further back. Both
sit **last** in the startup order on purpose — they change constantly, and everything after a
changed byte falls out of the prompt cache. See `AGENTS.md` § Session Startup.
