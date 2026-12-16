# Fredrickson draft: Isabelle check results (2026-12-13)

Checked on the Mini with Isabelle2026. Nothing committed or pushed. No other thinker's theory was edited, and `ROOT` was not changed: the checks ran in scratch sessions in `Fredrickson_checks/`. Isabelle wrote its usual heap and build-database files under `~/.isabelle/`, as in every build. That is the only write outside `~/C2A2-Formal`.

## Result

- **The draft's theorems all prove as written.** `Fredrickson_draft.thy` (unchanged) builds through all 8 theorems with the draft's own proof methods.
- **The draft's model checks all fail.** All 7 Nitpick calls returned `Unexpected outcome: "none"`, including M1 (consistency). So the draft as-is does not build.
- **Cause: Nitpick cannot handle this theory, and no card setting fixes it.** Time is `nat`, and every axiom quantifies over all of it, with `Suc` in FR2a/FR2b and FR5. Nitpick warns that the problem "lies outside Nitpick's supported fragment" and finds no model at all, not even a potentially spurious one. Tried: the draft's cards, cards 1–10 for nat, the house `lemma True nitpick[satisfy, ...]` form, `dont_box`, `binary_ints`, `dont_specialize`, `mono`. None found anything. The theory is not inconsistent (see M1 below). It is a limit of the tool.
- **Fix used: explicit models, proved by Isabelle.** *(Revised later the same day: see "Revision: one axiom" below. The current `Fredrickson.thy` states the axioms once, as `fr_model`. The first version, described in this bullet and kept as `Fredrickson_checks/Fredrickson_v1_copied_model.thy`, used a copy of them.)* In the first version the 7 Nitpick calls were replaced by:
  - `fr_model`: FR1a–FR6 restated with the constants as parameters;
  - `the_axioms_are_an_fr_model`: a proof that the real axioms satisfy `fr_model`, so the copy asks no more than the axioms;
  - one lemma per check, M1–M7. Each gives a concrete model (two people, nat time) that satisfies `fr_model`. For M2–M7, the claim the draft tested fails in that model. Each claim is written the way the draft's lemma is written, and Isabelle substitutes the model into it (`let`).
  - These are proofs, so they are stronger than Nitpick's "genuine". The build fails if one fails, just as `expect = genuine` does.
- **`Fredrickson.thy` builds clean (exit 0).** All 8 theorems use the draft's proof methods, unchanged, after `⟹` → `⟶`.
- **M1–M7 all come out as the notes predict:**
  - **M1, consistent:** model where nothing happens and resources stay at 0.
  - **M2, broadening without positivity:** everyone is always broadened, no one is ever positive, and resources = t.
  - **M3, growth without resonance:** the same model. Resources grow and no channel is ever open.
  - **M4, positivity alone is not resonance:** everyone is always positive and broadened, and no channel is ever open.
  - **M5, FRH1 (vagal) not forced:** everyone has the capacity and no one has high vagal tone.
  - **M6, FRH2 (upward spiral) not forced:** two people resonate at moment 0 only, and capacity holds at 0 only.
  - **M7, practice is not enough:** everyone always practises and has the capacity, and no channel is ever open.

## Broken copies of the first version (`Fredrickson_checks/broken/`)

Each copy is the first version (copied model) with one change. For the current version, see the revision section. All six failed. B5 failed only in the sense that it exposed a gap.

| Copy | Change | What failed |
|---|---|---|
| B1 | FR3 weakened to `shared_pos a b t ⟶ True` | `resonance_broadens_both` (T1), `grief_is_not_resonance` (T6), `the_axioms_are_an_fr_model` |
| B2 | FR2b weakened to `broad a t ⟶ True` | `resonance_builds_both` (T4) **hung** instead of failing. The session `timeout = 120` stopped it (`*** Timeout`, exit 142), and `the_axioms_are_an_fr_model` also failed. B2b (B2 without T4) failed only at the bridge lemma, which pins the hang on T4's `blast`. |
| B3 | FR6 weakened to `--> True` | `resonance_needs_capacity_in_both` (T7), `the_axioms_are_an_fr_model` |
| B4 | definition: `resonance` loses `shared_pos` (roughly ruling 1's alternative) | T1, T6, T7 |
| B5 | added `FR_BAD: positive a t ∧ negative a t` (makes the axioms inconsistent) | **Nothing failed: built with exit 0.** See the gap below. |
| B6 | M6's model broken (capacity never holds, which violates FR6) | `M6_FRH2_not_forced` |

**Gap (B5).** Nitpick's `user_axioms` checks consistency against *every* axiom. `fr_model` covers only the axioms copied into it. A new axiom added to `Fredrickson.thy` and not to `fr_model` is not checked. If it is contradictory, as in B5, the build stays green. Rule for whoever edits the file: **every new axiom must also go into `fr_model`.** The bridge lemma then forces the copy to stay no stronger than the axioms, but nothing forces the copy to stay complete. Unlike McGilchrist's B2, an added contradiction is *not* caught here.

B2 note: as with McGilchrist B3, loosening an axiom that a proof depends on can make the build hang instead of fail. This time the session timeout did stop it.

## Joint load (`Fredrickson_checks/joint/Fr_Joint.thy`)

A scratch theory imported all 22 `ROOT` theories, `McGilchrist` and `Fredrickson`, and built with exit 0. It reused the existing `C2A2_Formal` heap; the session was not rebuilt from clean. Results:
- Every Fredrickson name resolved to Fredrickson's types, with no ambiguity warnings.
- `time` is still Loughran's typedecl.
- McGilchrist's names, Carroll's `real` and `conscious`, and Kastrup's `living` were unaffected.
- **No clashes after the renames.**
- **The draft's `time` did clash, silently** (`joint_draft/`). Loaded with Loughran, `typ time` printed `nat`: the draft's synonym hid Loughran's `time`, with no error and no warning. That is the main reason for the rename.
- `positive` and `level` appear in other files only in comments. HOL's own `Rat.positive` did not interfere.

## Renames (draft → Fredrickson.thy)

These follow the McGilchrist convention: types get a thinker prefix, constants are lowercase snake_case, axioms use `-->`, and theorems get descriptive names.

| Draft | Renamed | Why |
|---|---|---|
| theory `Fredrickson_draft` | `Fredrickson` (new file; the draft is kept) | matches `McGilchrist`, `Wolfram` |
| `agent` | `frag` | thinker-prefixed type (`fr`; `f` would be ambiguous with Friston) |
| `time` (= nat) | `frtime` (= nat) | **clash**: Loughran has `typedecl time` (above) |
| `Positive`, `Negative`, `Broad`, `Narrow`, `Practice`, `Capacity`, `Synchrony` | lowercase | no clash |
| `SharedPos`, `MutualCare`, `HighVagal` | `shared_pos`, `mutual_care`, `high_vagal` | snake_case |
| `level` | unchanged | no clash |
| `Resonance` | `resonance` | snake_case |
| `VagalMarker`, `UpwardSpiral` | `vagal_marker`, `upward_spiral` | snake_case |
| labels H1, H2 | FRH1, FRH2 | H1–H4 are Hoffman's named assumptions |
| T1–T8 | `resonance_broadens_both`, `resonance_is_mutual`, `resources_never_fall`, `resonance_builds_both`, `valence_exclusive`, `grief_is_not_resonance`, `resonance_needs_capacity_in_both`, `resonance_means_high_vagal_given_FRH1` | T1–T4 are named assumptions (Kastrup_Time); draft label kept in a comment |
| M1–M7 (nitpick) | `M1_consistent` … `M7_practice_not_enough` (proved models, above) | Nitpick can't decide them |
| axioms FR1a–FR6 | unchanged | FR is unused |
| `⟹` in axioms/theorems | `⟶` | house style; same content; T8's two premises became one conjunction |

## Changes beyond renaming (all noted in the file header)

1. The 7 Nitpick calls were replaced by 7 proved model lemmas.
2. The axioms are stated once, as `fr_model` (axiom `FR`). FR1a–FR6 are derived lemmas with their usual names, each `using FR unfolding fr_model_def by simp`.
3. An ML check at the end of the file fails the build if the theory has any axiom other than `FR`.
4. No proof method in T1–T8 was changed.

## Not done (needs Tom)

- The five rulings at the end of `Fredrickson_draft_notes.md` are untouched. B4 shows what ruling 1's alternative would do: T1, T6 and T7 stop following.
- The time question is settled for now: `nat` stays, and the axioms are stated once (revision below). The departure from house style (Fredrickson's axioms sit inside a definition instead of being listed one by one in `axiomatization`) was noted by Tom on 2026-12-13, with no objection, "for as well as I understand the snag that prompted it and the implications". It is not a firm ruling, so revisit it if the pattern spreads to other thinkers.
- Not added to `ROOT`. No integration theory and no bridges (McGilchrist, Friston, etc.). Links map and accounting doc not updated.
- The notes are dated "Dec 14 2026", but the files were made on Dec 13. Probably a cloud-session date; left as is.

## Files

- `Fredrickson_draft.thy`, `Fredrickson_draft_notes.md`: unpacked, unchanged.
- `Fredrickson.thy`: the renamed, checked theory (one-axiom version).
- `Fredrickson_checks/Fredrickson_v1_copied_model.thy`: the first version, with the copied model.
- `Fredrickson_checks/`: draft copy, Nitpick probes, joint-load theories, broken copies B1–B6 and B2b, build logs, and `ROOT.scratch_build`, the scratch session file. It is named so it won't be picked up as a `ROOT`.

## Revision: one axiom (2026-12-13, later)

This revision closes the B5 gap. Tom chose to keep `nat` time.

**What changed in `Fredrickson.thy`**
- `fr_model` now comes before the axioms. Its conjuncts are FR1a–FR6, with each group's comment and PRS ids. Its parameters are `Pos`, `Neg`, … because the constant names cannot be reused there.
- **One axiom:** `FR: fr_model positive negative broad narrow level shared_pos synchrony mutual_care practice capacity`.
- FR1a–FR6 are now **lemmas** with the same names and statements. So T1–T8, the joint load and any future bridges see the same facts.
- `the_axioms_are_an_fr_model` was removed; it is no longer needed.
- New last section, "Axiom check": an ML block lists the theory's own axioms and fails unless the only one is `FR`. It skips definitions and the internal `arity_type_frag` axiom that `typedecl` adds. It must stay last, so that it sees every axiom above it.
- The derived lemmas use `simp`. `blast` hung for 120 s when FR3 or FR6 was weakened; `simp` fails in about 5 s and names the lemma.
- T1–T8 and M1–M7 are textually identical to the first version (diffed).

**Build:** exit 0. The build prints "Own axioms, definitions excluded: Fredrickson.FR".

**Broken copies** (`Fredrickson_checks/broken1/`). The failures were read from the build database (`isabelle build_log -H Error`), because the console output can leave errors out: for S5a it omitted M7.

| Copy | Change | What failed |
|---|---|---|
| S1 | FR3 conjunct weakened to `--> True` | lemma `FR3` |
| S2 | FR2b conjunct weakened | lemma `FR2b` |
| S3 | FR6 conjunct weakened | lemma `FR6` |
| S4 | `resonance` loses `shared_pos` | T1, T6, T7 |
| S5a | contradiction added **inside** `fr_model` (`Pos a t ∧ Neg a t`) | **M1–M7, all seven**, plus lemma `FR1c` |
| S5b | contradiction added as a **separate axiom** after FR | ML axiom check: `Axioms other than FR: Fr_S5b.FR, Fr_S5b.FR_BAD` |
| S5c | the same, just before the check section | the ML axiom check, the same way |
| S6 | M6's model broken | `M6_FRH2_not_forced` |

All fail quickly (4–8 s); nothing hung. **The B5 gap is closed for both routes:** a contradiction added inside `fr_model` breaks M1, and a contradiction added outside it trips the axiom check.

When a derived lemma fails (S1–S3), the theorems that use it still build, because a failed lemma keeps its statement. The build still fails, at the axiom, which is the right place.

**What still gets through**
- An axiom added *after* the ML check section. The header and the section title both say to keep the check last.
- A new axiom named `arity_…` would be skipped by the check.
- An `axiomatization` that adds a constant *and* an axiom is caught. Plain `consts` add no axioms and are not checked, which is fine.

**Joint load** (`joint1/`): exit 0 with all 22 `ROOT` theories, McGilchrist and the new Fredrickson. The names resolve as before, no warnings, no clashes.

**House-style note** (noted by Tom, no objection, 2026-12-13): this is the first thinker whose axioms are a single definition plus one axiom. The others list each axiom in `axiomatization`. The content is the same and the named facts are the same, but readers will find the axioms in `fr_model`, not in `axiomatization`.
