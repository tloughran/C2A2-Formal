# Second pass, step 2 for the first ten thinkers: addendum to BRIEF.md (2026-12-15)

Read `BRIEF.md` first. Everything in it holds (classes, strictness about A, outputs, row-count
check, the "do not" list), with these differences.

## What is different about these ten
- They were matched on 2026-12-10/11, but each triplet was read only from its first lines. The
  triplets in the reading list are the ones that matching left with no link. Your job is the
  full read those triplets never got. Do NOT re-judge triplets that are already linked.
- They have integration theories (bridges between thinkers). A triplet may be compressed or
  qualified by a bridge or named assumption rather than by the thinker's own theory. To name
  one in the `props` column, write `bridges:<id>` using the first token of its row in the
  `@bridges` section of the map (e.g. `bridges:B4`, `bridges:E1`, `bridges:K3`,
  `bridges:collision_over_spacetime`). Own-theory ids are written bare, as before.
- A **T** candidate may be provable only with a bridge. Say so in the note ("needs B4"); it is
  still T. Name the integration theory it would go in.
- The first pass's hand-written findings, including triplets that contest a proposition, are
  in `~/C2A2-Formal/prs-formal-links/findings.md`. Read the part about your thinker.

## Where the notes are (there is no per-thinker notes file for most of these)
- Rulings, exclusions and reasoning are in `~/C2A2-Formal/HANDOFF.md` (about 1,250 lines).
  Do not read it whole: grep it for your thinker's name and his axiom prefix, and read those
  passages.
- `~/C2A2-Formal/RULINGS_LEDGER.md` lists every open ruling, so you do not re-raise one.
- Arkani-Hamed also has `~/C2A2-Formal/ArkaniHamed_checks/` (draft notes, compare).

## Theory files
| slug | own theory | integration theory |
|---|---|---|
| levin | Levin.thy | C2A2_Integration.thy (with Loughran) |
| loughran | Loughran.thy | C2A2_Integration.thy, C2A2_Integration_MacIntyre.thy, C2A2_Integration_Fields.thy |
| macintyre | MacIntyre.thy | C2A2_Integration_MacIntyre.thy |
| friston | Friston.thy | C2A2_Integration_Friston.thy, C2A2_Integration_SameFEP.thy, C2A2_Integration_FEP.thy |
| stump | Stump.thy | C2A2_Integration_Stump.thy |
| carroll | Carroll.thy | C2A2_Integration_Carroll.thy |
| hoffman | Hoffman.thy, Hoffman_Time.thy | C2A2_Integration_Hoffman.thy, C2A2_Hoffman_Informative.thy |
| kastrup | Kastrup.thy, Kastrup_Time.thy | C2A2_Integration_Kastrup.thy, C2A2_Integration_Kastrup_Time.thy |
| wolfram | Wolfram.thy | C2A2_Integration_Wolfram.thy |
| arkanihamed | Arkani_Hamed.thy | C2A2_Integration_Arkani_Hamed.thy |

All in `~/C2A2-Formal/`. The map does not yet have rows for the bridges of the Fields-day files
(B21-B25, SF, NO, HF1): if one of those is the right link, class the triplet Q or C with a
proposition that does have a row if any fits, otherwise O or T, and say which bridge in the note.

## Check before finishing
Run `python3 ~/C2A2-Formal/second_pass/merge_triage.py <slug>` (check mode, NO `--apply`).
It must print `ERRORS 0`. Fix your TSV until it does. Never pass `--apply`.
