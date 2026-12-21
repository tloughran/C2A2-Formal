# PRS-Formal links

Joins the PRS triplets in the C2A2 vault to the propositions in the Isabelle
theory files one folder up. Review surface (a Claude doc):
https://claude.ai/artifact/8p94DHzLEfRNNtfERHw95b

- `prs_formal_links_map.txt` is the only hand-written file: one row per
  proposition, `id | kind | plain words | PRS it compresses | PRS that qualify it`.
  Under `@bridges`, ids carry the thinker (`levin:45`).
- `findings.md` is the hand-written "What the matching shows" section.
- `PRS_FORMAL_LINKS.md` and `prs_formal_links.json` are generated. Do not edit.

Regenerate after changing the map, the vault or the theories (run from this folder):

    python3 parse.py && SHA=$(git -C "$HOME/Documents/Claude/Projects/RC Karpathy Wiki Project" rev-parse origin/main) python3 build.py

`gen.py` reports an id that is not in the vault as an error, checks that
every "Sources:" id in Wolfram.thy is kept, and locates each proposition's line.
The links are pinned to the commit in SHA; the working tree must match it or
line numbers will be off (set ORIGIN_DIR to a folder of files exported with
`git show $SHA:...` to have that checked).

The Claude doc is an import of PRS_FORMAL_LINKS.md (pandoc to .docx, then
imported). It does not update itself; re-import after regenerating.

## Added 2026-12-15 (16 thinkers)

- `inline_rows.py` transcribes map rows for thinkers whose `.thy` files cite PRS
  ids in comments (McGilchrist, Fredrickson, Hawkins, Rohr, Wright, Fields). It
  copies citations; it does not match. Those six rows are a floor.
- `reading_list.py` writes `SECOND_PASS_READING_LIST.md`: per thinker, every
  triplet no proposition compresses or qualifies. Run it after build.py, with the
  same SHA. It must NOT import gen.py (importing re-runs gen and rewrites the json
  with gen's default SHA).
- B21-B25, SF1-SF3 and HF1 were added to the map 2026-12-21 and matched the same day.
  Still not in the map: the Nested Observation hypotheses (NO1-NO8 and the NL_ items),
  waiting on a ruling by Tom.
- Fredrickson FR3/FR5/FR6 share labels with Friston's; the "rests on" column
  resolves a bare label to whichever row the map lists first.
