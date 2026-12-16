# Wright: Isabelle check results (2026-12-14)

Drafted and checked on the Mini with Isabelle2026 in one session, right after Rohr. Plain-language account and rulings: `Wright_notes.md`. Nothing was committed or pushed, no other thinker's theory was edited, and `ROOT` was not changed. Scratch sessions are in `Wright_checks/`, with the session list in `ROOT.scratch_build`. To use them, copy that file to `ROOT` in `Wright_checks/`, build with `isabelle build -d .. -d . <session>`, then delete the ROOT. The only writes outside `~/C2A2-Formal` were Isabelle's own files under `~/.isabelle/`.

## Result

- **`Wright.thy` builds clean** (exit 0, about 11 s). It has two types (`wrag`, `wrclaim`), 14 constants, 2 definitions (`faithful_improv`, and the optional `narrative_adjudicates`, WRH1), axioms WR1–WR7, 6 theorems and 8 Nitpick checks.
- **M1–M8 came out as predicted.** The first build's `build_log` showed 1 model (card 2/2) and 7 counterexamples (card 1/1), none spurious. For the final build `build_log` returned nothing (the same unexplained behaviour seen in the Rohr joint session). The final file is still verified, because every check carries `expect = genuine`: any other outcome, spurious included, fails the build, and the final build passed.
- **Probe** (`Wright_checks/probe/`, exit 0): a genuine model of a fuller world in which:
  - someone improvises faithfully;
  - the resurrection has happened and the consummation has not;
  - someone is invested in a claim that is false.

## Proof-method changes

1. `simp` could not prove the two theorems whose axioms have a conjunctive premise (`loving_knowledge_still_answers_to_its_object`, `faithful_work_is_kept`). `meson`, `auto` and `blast` were each tested (`Wright_checks/meth/`): all prove them, and all fail in 7–10 s when WR3 or WR7 is weakened. **`meson` was used.** The other theorems use `simp`, or `auto simp` for the WRH1 equivalence.
2. **A theorem was added after broken copy B9.** Dropping `novel` from `faithful_improv` broke nothing, so the file did not actually pin down "neither repetition nor blank slate". `faithful_improvisation_neither_repeats_nor_departs` now states it. B9 and B10 (dropping `fits` instead) both fail at that theorem.

## Broken copies (`Wright_checks/broken/`, final file)

| Copy | Change | What failed |
|---|---|---|
| B1 | WR1 → `True` | `knowledge_is_true_and_framed`, `loving_knowledge_...` |
| B2 | WR2 → `True` | `knowledge_is_true_and_framed` |
| B3 | WR4 → `True` | `correct_means_in_context_given_WRH1` |
| B4 | WR6 → `True` | `faithful_work_is_kept` |
| B5 | added `WR_BAD: knows a c ∧ ¬ knows a c` | **all 8 Nitpick checks** (`"none"`) |
| B6 | added "investment implies truth" (roughly Rohr's PRS-42 as an axiom) | M4 only |
| B7 | WRH1 made an axiom | M7 only |
| B8 | WR5 → `True` | `the_resurrection_inaugurates` |
| B9 | `faithful_improv` loses `novel` | `faithful_improvisation_neither_...` (built clean before that theorem was added) |
| B10 | `faithful_improv` loses `fits` | `faithful_improvisation_neither_...` |

All failures came in 8–12 s, and nothing hung.

## Joint load (`Wright_checks/joint/`)

Exit 0 (44 s) with all 22 `ROOT` theories plus McGilchrist, Fredrickson, Hawkins, Rohr and Wright. The session copies were diffed identical to the originals.

As for Rohr, each name is stated with its expected type, so a wrong resolution would fail the build:
- all 16 Wright constants and definitions resolve to `wrag`/`wrclaim` types;
- Rohr's names keep `roob` types;
- McGilchrist's `understands` and `novel_to` are unaffected (Wright's `novel` is a separate name);
- `hwunderstands` and `part`/`active`/`candidate` stay with their owners;
- `time` and `frtime` are both present.

The build passed, so there are no clashes.

## Not done / left open

- `Wright.thy` is not in `ROOT`.
- The PRS-Formal links map and the accounting doc were not touched.
- The four rulings in `Wright_notes.md` are open for Tom.
- The `build_log` blank for some sessions in this run was not diagnosed.
