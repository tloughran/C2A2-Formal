# Rohr-Wright bridge: Isabelle check results (2026-12-22)

Checked on physmini02 with Isabelle2026. HEAD was 34df5e7, the commit the draft was written against; `Rohr.thy` and `Wright.thy` have not changed since. The draft unpacked with sha256 04b03e54524016dd..., as expected.

## Result

- **All 11 theorems (T1-T11) prove, and all 10 Nitpick calls (M1-M10) come out as their `expect` says**: a genuine model or countermodel each time, none "spurious". This held for the draft as delivered and for the final file.
- **No statement or definition was changed. No axiom was added.**
- **Two proof methods were changed**: T8 `collision_over_a_kind_misreading` and T9 `two_final_courts_never_disagree` now end `by meson` instead of `by blast`. Final sha256 starts 4d3bdaba3d7c69a5. The draft as delivered is in `Rohr_Wright_checks/rw_draft/`.

## Why T8 and T9 were changed

`blast` proves both in the real file, but with WR4 weakened it hangs instead of failing. The broken copy ran into its 300 s limit, and in a separate test `blast` was still running at 8 s on each. On the weakened axioms `meson`, `metis`, `simp` and `auto` all fail on both within 3 s; `fastforce` fails on T8 but hangs on T9. `meson` was chosen because the file already uses it. It proves both in the real file.

T10 also uses `blast` (with WR5). No broken copy in this round weakens WR5, so whether it would hang is untested.

## Broken copies (`Rohr_Wright_checks/broken/`, made from the final file by `make_broken.py`)

| Copy | Change | Failed | As predicted |
|---|---|---|---|
| Ba | RW1 made empty (`True`) | T1, T2, T4, T5 | yes |
| Bb | RW5 without `rwlives_by a c` | T5 | yes |
| Bc | `rwshuts_out` without its first half | M8 (`"none"`) | yes |
| Bd | "some holder excludes" for "every holder excludes" | T4, T5 | yes |
| Be | `hard_passage` without `in_context` | T7 | yes |
| Bf | RW7 one way only (in the people implies bears) | T11 | yes |
| Bg_RO3 | RO3 weakened to `... --> True` | T1, T4, T5 | yes |
| Bg_WR4 | WR4 weakened to `... --> True` | T3, T6, T8, T9 | yes |

**Nothing else fails.** For each copy there is a control (`only/`) in which the predicted failures are skipped (`oops`; for M8, `expect = none`). All eight controls build with exit 0. They were made from the draft as delivered, so they use `blast` for T8 and T9.

**One departure from "one change each".** In the two g copies, the thinker's own theorems that rest on the weakened axiom were removed; otherwise the bridge would never load. These are `the_mystic_excludes_no_one` and `the_excluded_still_bear_the_pattern` in Rohr, and `correct_means_in_context_given_WRH1` in Wright.

## Joint load (`Rohr_Wright_checks/joint/`)

Exit 0 with all 34 `ROOT` theories. **No name clash** in constants (16 new of 3748), types (0 new of 222) or facts (21 new of 22441). An ML check compares every new name with every loaded name and stops the build on a clash; its output is in `joint_result.txt`.

The 34 copies had their 330 Nitpick calls stripped (proofs kept), because of the problem below. So this load tests names and proofs, not the other thinkers' Nitpick checks.

## Trouble on the way: the Mini was overloaded

Load average was about 30-70, with up to 37 GB of swap in use. At first I added to it by building too much at once. Effects:

- **The full `C2A2_Formal` session failed twice today** (`build_broken_joint.log`, `build_joint.log`). Every reported error is a Nitpick check returning "unknown" or "potential", with a different set each time, in files unchanged since they last built clean on 2026-12-21. I read this as Nitpick being starved, not a fault in the theories, but **a full clean build has not been confirmed today**.
- Several broken copies and one control first timed out or showed extra failing Nitpick checks. In the final round, Bf and Bg_RO3 still show such extras. Their controls (Bf's rerun on its own) build clean, so the extras do not come from the changes.

## Left open

- The rulings are Tom's and were not touched: Rohr 5 (scope of RO3), Wright 3 (scope of WR4), Wright 1 (WRH1).
- The file's header refers to `Rohr_Wright_notes.md`, which does not exist in this folder.
- The theory is not in `ROOT`. `RULINGS_LEDGER.md` was not touched. Nothing was committed or pushed.
- To rebuild: copy `Rohr_Wright_checks/ROOT.scratch_build` to `ROOT` there, run `isabelle build -d .. -d . <session>`, then delete that ROOT.
- Outside `~/C2A2-Formal`, the only writes were Isabelle's own files under `~/.isabelle/` and temporary files.
