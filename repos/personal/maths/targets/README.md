# targets

One folder per problem, named by the exact problem id. The loop writes it, a person reads it.

    targets/Erdos7.erdos_7/
      brief.md        the desk brief, fetched by lab/lts.py
      draft.lean      the working file
      submitted.lean  the file that went out, byte for byte
      proposals/p01.lean ... the prover's samples
      verdict.json    the checker's verdict
      note.md         the note posted back to the desk
      body.txt        the pull request body, past the three required lines
      scoreboard.md   squad results, one line per subgoal, verdict word on each

Artifacts stay here so a target can be re-checked, re-submitted or audited without the clone.