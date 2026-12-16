# Rohr: Isabelle check results (2026-12-14)

Drafted and checked on the Mini with Isabelle2026 in one session. Plain-language account and rulings: `Rohr_notes.md`. Nothing was committed or pushed, no other thinker's theory was edited, and `ROOT` was not changed. Scratch sessions are in `Rohr_checks/`, with the session list in `ROOT.scratch_build`. To use them, copy that file to `ROOT` in `Rohr_checks/`, build with `isabelle build -d .. -d . <session>`, then delete the ROOT. Isabelle's own files under `~/.isabelle/` were the only writes outside `~/C2A2-Formal`.

## Result

- **`Rohr.thy` builds clean** (exit 0, about 7 s). It has one type (`roob`), 9 constants, 2 definitions (`mystic`, and the optional `descent_required`, ROH1), axioms RO1–RO7, 5 theorems and 7 Nitpick checks.
- **M1–M7 came out as predicted.** M1 found a model at card 3. M2–M7 found counterexamples at cards 1–2. None was "spurious", read from `build_log`.
- **Probe** (`Rohr_checks/probe/`, exit 0) found a genuine model of a fuller world: a reordered mystic who transmits love to someone awake, while a third person is arrested in disorder and not awake. So the axioms are not satisfied only by an empty world.
- **No Fredrickson workaround was needed.** There is no `nat`, and `roob` is uninterpreted.

## Proof-method change (found by the broken copies)

The first version proved every theorem by `blast`. With RO3 or RO5 weakened (copies B2 and B3), `blast` **hung until the 120 s timeout** on three theorems: `the_mystic_excludes_no_one`, `no_shortcut_to_reorder` and `awakening_passes_through_descent_given_ROH1`.

`simp`, `meson` and `auto` were each tested on those three theorems (`Rohr_checks/meth/`). All three prove them in the real file, and all three fail in 7–9 s in B2 and B3. **`simp` was applied**, following the Fredrickson precedent.

The two remaining `blast` proofs were tested by weakening the axioms they use, RO2 (B8) and RO4 (B9). Both fail quickly, so they were kept.

## Broken copies (`Rohr_checks/broken/`, final file)

| Copy | Change | What failed (time) |
|---|---|---|
| B1 | RO1 → `True` | `the_mystic_excludes_no_one` (8 s) |
| B2 | RO3 → `... --> True` | `the_mystic_excludes_no_one` (9 s; hung with `blast`) |
| B3 | RO5 → `... --> True` | `no_shortcut_to_reorder`, `awakening_..._given_ROH1` (10 s; hung with `blast`) |
| B4 | `mystic` loses the "sees the pattern in everything" clause | `the_mystic_excludes_no_one`, and M5 (`"none"`) |
| B5 | added `RO_BAD: awake a ∧ ¬ awake a` | **all 7 Nitpick checks** (`"none"`) |
| B6 | RO2 → `⟷` (being awake suffices for recognition, close to ruling 1's other side) | M5 only |
| B7 | ROH1 made an axiom (RO8) | M3 only |
| B8 | RO2 → `--> True` | `the_unawake_recognize_nothing` (7 s) |
| B9 | RO4 → `--> True` | `every_link_of_love_is_awake` (9 s) |

Every change failed exactly the results that depend on it, and none of them hung.

## Joint load (`Rohr_checks/joint/`)

Exit 0 with all 22 `ROOT` theories plus McGilchrist, Fredrickson, Hawkins and Rohr. The session copies of McGilchrist, Fredrickson and Hawkins were diffed identical to the originals.

`build_log` returned nothing for this session (cause not found), so the type check was made part of the build instead. The joint theory states each name with its expected type, so any wrong resolution fails the build:
- Rohr's `recognizes`, `mystic`, `ordered`, `excludes` and `bears` all have `roob` types;
- `understands` is still McGilchrist's (`mgag`);
- `hwunderstands` is still Hawkins's;
- `part` is still Levin's (`ag`);
- `active` is still Friston's (`sys`);
- `candidate` is still Arkani-Hamed's (`atheory`).

The build passed, so there are no clashes.

## Not done / left open

- `Rohr.thy` is not in `ROOT`.
- The PRS-Formal links map and the accounting doc were not touched.
- The five rulings in `Rohr_notes.md` are open for Tom.
