# Rohr-Wright bridge from the rulings of 12-23: Isabelle check results (2026-12-23)

Checked on physmini02 with Isabelle2026. HEAD is 34df5e7, the commit the drafts were written against; `Rohr.thy`, `Wright.thy` and `Loughran.thy` have not changed since. Both files unpacked with the expected sha256 (a843d66cff2d59c0..., 3af388b9e57e93ff...).

## Result

- **Bridge: all 17 theorems prove, and all 14 Nitpick calls (N1-N14) come out genuine**, as their `expect` says. One proof method had to be changed, and N5 needs care (both below).
- **The 19 axioms (K1 to KX) have models**, together with those of Rohr, Wright and Loughran: N1 finds one without the consummation, N2 one with it. Nothing was found false.
- **Loughran file: its 1 theorem proves and its 3 Nitpick calls are genuine.** No change needed.
- **No statement, axiom or definition was changed.**

### The method changed

`the_fruit_lasts_from_then_on`: the delivered `meson` call ran for over 8 minutes without finishing. This proves it at once:

    using K8 once_through_always_through unfolding rwfruitful_def rwbears_fruit_def by meson

The file with this one change is `Rohr_Wright_Ruled_checks/final/C2A2_Integration_Rohr_Wright_Ruled.thy` (sha256 6b35f3eaa6ed893a...). The commented original needs the same change.

### N5 (an enduring tradition with a rival, but none that has met every rival)

As delivered, N5 failed in both full-file builds with "potential"; in the second, Nitpick reported running out of time. Run alone, exactly as delivered, it is genuine. The types it does not mention (doctrine, lform, lthing, lquestion, rwevent) have no size given, so Nitpick faces 5000 scopes. With those set to 1 in every call that does not already size them, the whole bridge builds clean in one run (61 s): 17 theorems, 14 of 14 calls. Adding those sizes to N5 is advisable before the file goes in `ROOT`; I left the call as it was in `final/`.

## Broken copies

| Copy | Predicted to fail | Confirmed | Anything else |
|---|---|---|---|
| a | N3 | claim refuted by proof | no |
| b | N6 | claim refuted by proof | no |
| c | the four theorems named | genuine countermodel to each | no |
| d | the last three of those | genuine countermodel to each | no |
| e | N3, N7, N8 | claims refuted by proof | no |
| f | `exclusion_counts_against_the_use_and_the_reader` | genuine countermodel | no |
| g | N9, N10 | claims refuted by proof | no |
| h | nothing | builds clean | no |
| i | nothing | nothing is false | N5 needs `box = false` |

- **How this was shown.** The first, plain run (`broken/`) was not enough alone: only h built clean, c, d, e and i timed out, and b, d and f showed extra Nitpick failures while the Mini was loaded. So each copy got a control (`ctrl/`), with the predicted theorems removed, the predicted Nitpick calls set to `expect = none`, and the unmentioned types set to 1. Controls a-h build clean. `evid/` holds the refutations and countermodels.
- **Meson hangs** in c (`a_right_reading_...`, `what_shuts_out_...`) and d (`the_fruit_lasts_...`, `what_shuts_out_...`) instead of failing.
- **Copy i.** With `card person = 2`, N5 returns "potential". So does the real bridge at that size without the added axiom, so the axiom is not the cause. With `box = false`, which `Loughran.thy` already uses for larger scopes, N5 is genuine in copy i. The other 13 calls and all 17 theorems pass.

## Joint load

Both drafts load with all 34 `ROOT` theories (exit 0). **No name clash**: 35 new constants of 3767, 1 new type of 223, 48 new facts of 22468 (`joint_result.txt`). The older `C2A2_Integration_Rohr_Wright.thy` was left out.

Nitpick calls were stripped in this load: the 330 in the 34 theories, as on 12-22, and the drafts' own. With the drafts' calls left in, ten of the bridge's failed as "unknown" or "potential". So this load tests names and proofs; it does not show that the drafts' axioms have a model together with all 34 theories. (Shown later the same day: see "All 34 theories with the bridge" below.)

## How the builds were set up

- One session at a time (`-j 1`). Load was about 3 at the start and 7 to 36 during the work.
- After the first run, Rohr, Wright and Loughran were built once as a shared base with their Nitpick calls stripped, and the drafts' `imports` lines pointed at it. In the first run, with those three files unmodified, all three loaded without error.
- No full `C2A2_Formal` rebuild was done. (Done later the same day, in a scratch session: see below.)

## State of the repo

- New: this file and `Rohr_Wright_Ruled_checks/`. One line added to `HANDOFF.md`.
- Not touched: `ROOT`, `RULINGS_LEDGER.md`, the built theories, `C2A2_Integration_Rohr_Wright.thy`. Nothing committed or pushed.
- Outside `~/C2A2-Formal`, the only writes were Isabelle's own files under `~/.isabelle/` and temporary files.
- To rebuild: in `Rohr_Wright_Ruled_checks/`, run `/Applications/Isabelle2026.app/bin/isabelle build -j 1 -d . <session>`; the sessions are in the `ROOT` there.

# All 34 theories with the bridge (2026-12-23, evening)

Two questions: does everything build together with the Nitpick calls left in, and do the rulings have a model together with all 34 theories at once? **Yes to both.** HEAD still 34df5e7. No axiom, ruling or definition was changed.

## Full rebuild

**Passes: exit 0 in one run** (7 min 26 s, `build_full2.log`): 36 theories, 347 Nitpick calls, all genuine as their `expect` says (330 in the 34 theories, 14 in the bridge, 3 in the Loughran draft).

- Scratch session `Rwr_Full` in `Rohr_Wright_Ruled_checks/full/`: a copy of `ROOT` plus the two drafts. The 34 theory files are byte-identical to the repo's. The older `C2A2_Integration_Rohr_Wright.thy` is left out.
- The bridge is the one in `final/`, with `doctrine`, `lform`, `lthing`, `lquestion` and `rwevent` set to 1 in every Nitpick call that did not already size them. `final/` itself still lacks those sizes.
- **The first run failed** (`build_full.log`): the Loughran draft's three calls came back "unknown", with the load at 25 to 33. The 34 theories and the bridge gave no errors. Run alone, that file passed unchanged. The second full run differed only in using 2 threads (`-o threads=2`).

## One model for everything

**The 19 rulings and the axioms of all 34 theories have a model together: 200 axioms, all 200 proved to hold in it, no theory left out.** It works both without the consummation and with it. So no contradiction can be derived from them (given that HOL itself is consistent).

- **How.** The model was built by hand, not found by Nitpick (`make_model.py`, `model_core.ML`, session `Rwr_Model`, output `model_result.txt`). Every declared type is given a concrete type (Booleans or natural numbers) and every constant that an axiom uses a concrete value. Isabelle lists the axioms itself, unfolds the definitions, puts the values in, and proves each resulting statement in plain `Main`, where none of our axioms exist. The final theorem has no hypotheses and no oracles.
- **Fredrickson's time** stays the natural numbers. Nothing was cut down: persons 0 and 1 flourish and their level at time t is t, so it rises for ever.
- **Not a trivial model.** Also proved in it: a human knows a right, self-disclosing reading of a person; two rival traditions are met by someone mature in both, and one of them endures; someone is fearful and not whole; time passes; a collective has its own goal; there are an alter, an observer and an icon; two people resonate; and, without the consummation, some reading shuts someone out.
- **Nothing missed.** The 200 axioms Isabelle listed match those in the source files name for name, theory by theory. Set aside: 149 definitions (unfolded), 49 type-class facts of the declared types, and 41 facts from McGilchrist's datatype `mgmode`, which is read as the Booleans (RH true, LH false).
- **The check can fail.** Four deliberately wrong values each broke only axioms that use them: `rwgood_use` always true (KX), `consummated` true with the rest unchanged (K5, K19), `prefers` never true (B3), Fredrickson's `level` constant (FR). See `model_controls_all.txt`.

## Not tested

- **Only axioms are covered.** Principles stated as definitions or hypotheses were not tested jointly: for example NO1 to NO8 in `C2A2_Nested_Observation`, `never_mature_alone`, `hope_of_resolution` and `awake_is_seeing`.
- A model shows that the axioms do not contradict one another. It does not show that they are true, or that the model is the intended reading.
- No single Nitpick call over everything was tried. It could not have settled the question, because of Fredrickson's time.
- The real `C2A2_Formal` session was not rebuilt; `Rwr_Full` stands in for it.

Not touched: `ROOT`, `RULINGS_LEDGER.md`, every theory file in the repo (sha256 checked before and after). Nothing committed or pushed.
