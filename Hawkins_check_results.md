# Hawkins draft: Isabelle check results (2026-12-13)

Checked on the Mini with Isabelle2026. Nothing committed or pushed. No other thinker's theory was edited, and `ROOT` was not changed: the checks ran in scratch sessions in `Hawkins_checks/` (session list in `Hawkins_checks/ROOT.scratch_build`; copy it to `ROOT` there, build with `isabelle build -d .. -d . <session>`, then delete that ROOT). Isabelle wrote its usual heap and build-database files under `~/.isabelle/`. That is the only write outside `~/C2A2-Formal`.

The archive held exactly two files, `Hawkins_draft.thy` and `Hawkins_draft_notes.md`, extracted unchanged. (The notes are dated Dec 14 2026, a day ahead of this check, probably a cloud-session time zone.)

## Result

- **The draft does not parse as written.** It uses `o` as a variable, and HOL reserves `o` for function composition: `*** Inner syntax error … Failed to parse prop` at `definition Percept` (line 36). Nothing after that line is checked. (`Hawkins_checks/build_draft.log`)
- **With only `o` → `x` changed, everything passes** (`Hawkins_checks/draft_x/`, exit 0, 3 s):
  - T1–T6 prove with the draft's own proof methods. No sledgehammer was needed.
  - M1–M6: Nitpick found a model or counterexample for each, at the draft's own card settings. Every one was genuine, and the word "spurious" appears nowhere in the log.
- **`Hawkins.thy` (house style) builds clean** (exit 0, 2 s). T1–T5 use the draft's proof methods unchanged; T6 was later switched to `blast` (see B2). M1 finds a model and M2–M6 find counterexamples. None is spurious, read from `build_log`.
- **The Fredrickson approach was not needed.** All four types are uninterpreted `typedecl`s with no `nat`, so Nitpick handles the theory directly.

## M1–M6 as predicted

| Check | Predicted | Got (cards: sys, col, ob, frame) |
|---|---|---|
| M1 consistent | model | model (1, 2, 2, 1) |
| M2 modelling is not understanding | countermodel | genuine (1, 1, 1, 1) |
| M3 HWH1 not forced | countermodel | genuine (1, 1, 1, 1): a text-trained system with an anchored column |
| M4 no homunculus | countermodel | genuine (1, 2, 1, 1): two active columns, both voting |
| M5 criterion necessary, not sufficient | countermodel | genuine (1, 1, 1, 1) |
| M6 learning without error | countermodel | genuine (1, 1, 1, 1) |

**Weak spot, and the probe that covers it.** M1 shows only that *some* model exists, and the empty one qualifies: nothing is modelled, and nothing is perceived or understood. A scratch probe (`Hawkins_checks/probe/Hw_Probe.thy`, exit 0) found genuine models of two stronger claims:
- P1: a system with a percept it understands, a component structure, and a column that learns;
- P2: without HWH1, a text-trained system that understands something.

So the axioms are not satisfied only by the empty world. The probe is not in `Hawkins.thy`. Adding P1 there is optional, and the decision is Tom's. Nitpick scopes are small (at most 2 per type), but these are finite searches for witnesses, and a genuine model at any size settles the question.

## Renames (draft → Hawkins.thy)

This follows the McGilchrist/Fredrickson convention: types get a thinker prefix, constants are lowercase snake_case with a prefix only on a clash, axioms and theorems use `-->`, and theorems get descriptive names. The prefix is `hw`, because `h` is Hoffman's (`hob`, `htime`).

| Draft | Renamed | Why |
|---|---|---|
| theory `Hawkins_draft` | `Hawkins` (new file; draft kept unchanged) | matches `McGilchrist`, `Fredrickson` |
| variable `o` | `x` | **parse error**: `o` is HOL's composition |
| `system`, `column`, `obj`, `frame` | `hwsys`, `hwcol`, `hwob`, `hwframe` | thinker-prefixed types |
| `Part`, `Active`, `Candidate`, `Understands` | `hwpart`, `hwactive`, `hwcandidate`, `hwunderstands` | **clash** in lowercase: Levin `part`, Friston `active`, Arkani-Hamed `candidate`, McGilchrist `understands` |
| `Models`, `Anchored`, `Mismatch`, `Learns`, `Component`, `PredictsOwnAction`, `TextTrained`, `Percept`, `TextNoFrame` | `models`, `anchored`, `mismatch`, `learns`, `component`, `predicts_own_action`, `text_trained`, `percept`, `text_no_frame` | snake_case, no clash |
| label H1 | HWH1 | H1–H4 are Hoffman's named assumptions |
| T1–T6 | `percept_anchored`, `thousand_models`, `unresolved_ambiguity`, `understanding_needs_frame`, `text_trained_understands_nothing_given_HWH1`, `components_anchored` | T1–T4 are named assumptions (Kastrup_Time); draft label kept in a comment |
| M1 `lemma … False` | `lemma True nitpick[satisfy, …]` | house form; same check |
| M2–M6 named lemmas | unnamed, label in comment | as in McGilchrist |
| axioms HW1–HW7 | unchanged | `HW` is free |
| `⟹` | `⟶` | house style. HW6 and T2, T3, T5, T6 have their premises joined by `∧` |

The content is otherwise unchanged. The header of `Hawkins.thy` records the `o` fix.

## Broken copies (`Hawkins_checks/broken/`)

Failures were read from the build database (`isabelle build_log -H Error`).

| Copy | Change | What failed |
|---|---|---|
| B1 | HW2 → `hwcandidate c x --> True` | `percept_anchored` (T1), `thousand_models` (T2) |
| B2 | HW1 → `models c x --> True` | T1 and `understanding_needs_frame` (T4) fail fast; **`components_anchored` (T6) hung** until the 120 s session timeout (exit 142) |
| B2b | B2 without T6 | T1, T4 fail in seconds, with no timeout. So the hang is T6's `metis` |
| B3 | `percept` loses its voting conjunct | T1, T2, `unresolved_ambiguity` (T3) |
| B4 | HW5 → `--> True` | T4 only. T5 still builds because it cites T4, and a failed theorem keeps its statement (as in Fredrickson) |
| B5 | added `HW_BAD: learns c x ∧ ¬ learns c x` (inconsistent) | **all six Nitpick checks**: `Unexpected outcome: "none"`. The added contradiction is caught, unlike Fredrickson's B5 |
| B6 | HW4 → `⟷` (criterion made sufficient: roughly ruling 4's alternative) | M5 only |

Each axiom or definition change failed exactly the theorems that depend on it.

**Weak spot (B2).** When HW1 is weakened, `components_anchored`'s `metis` loops instead of failing. In a session without a timeout (the main `C2A2_Formal` ROOT sets none), the build would hang. A scratch test (`Hawkins_checks/probe_blast/`) showed that `using HW1 HW6 by blast` proves T6 in the real theory (exit 0) and fails in about 7 s in the B2 copy, naming T6. **Applied 2026-12-14 at Tom's request:** T6 now uses `using HW1 HW6 by blast`. Re-checked: `Hawkins.thy` exit 0 (1 model + 5 counterexamples, none spurious); B2c (the B2 change applied to the new file) fails in about 7 s at T1, T4 and T6 with no timeout; the joint load is still exit 0.

## Joint load (`Hawkins_checks/joint/`)

Exit 0 with all 22 `ROOT` theories, McGilchrist, Fredrickson and Hawkins together (session copies of McGilchrist and Fredrickson diffed identical to the originals). There were no warnings and no ambiguity errors. In the joint context:
- every Hawkins name resolves to Hawkins's types;
- `understands` is still McGilchrist's (`mgag ⇒ mgob ⇒ bool`);
- `part` is still Levin's (`ag ⇒ ag ⇒ bool`);
- `active` is still Friston's (`sys ⇒ bool`);
- `candidate` is still Arkani-Hamed's (`atheory ⇒ bool`);
- `time` (Loughran) and `frtime` (Fredrickson) are both still present.

No type synonym is involved, so the Fredrickson `time` trap does not arise.

## Not done / left open

- `Hawkins.thy` is **not in `ROOT`**, as with McGilchrist and Fredrickson.
- The PRS-Formal links map and the accounting doc were not touched.
- Rulings 1–4 in `Hawkins_draft_notes.md` (H1 as axiom, the thalamus dispute, the voting rule, the understanding criterion) are open for Tom. Nothing here decides them. B6 only shows what ruling 4's alternative would cost: M5 would go.
- An observation for Tom, not a change: HW6 asks only that *some* column, in any system, models the component. It does not have to be a column of the same system.
