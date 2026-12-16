# Fredrickson: second-pass triage (2026-12-15)

Inputs: reading list section "Fredrickson (52 unlinked)"; `wiki/traditions/fredrickson/prs_triplets.md` (520 lines, line anchors match vault `7584211`); `Fredrickson.thy`; `Fredrickson_draft_notes.md`; `Fredrickson_check_results.md`; map section `@fredrickson`; `RULINGS_LEDGER.md`. Nothing edited outside this folder. Isabelle not run.

TSV rows: **52**. Listed triplets: **52**. Order matches the list.

## Counts by class

| Class | Count | PRS |
|---|---|---|
| C | 4 | 06, 15, 21, 28 |
| Q | 7 | 02, 25, 36, 37, 38, 53, 54 |
| T | 1 | 55 |
| A | 5 (two candidates) | A1: 08, 31, 41, 48. A2: 49 |
| X | 4 | 03, 33, 34, 50 |
| O | 31 | the rest |

## Theorem candidate

**T1. Positivity excludes defensive narrowing, and so does resonance (PRS-55).**
- Plain words: a person in a positive state at a moment is not narrowed at that moment; so two people in resonance are both un-narrowed at that moment.
- Rough HOL: `positive a t --> ~ narrow a t` and `resonance a b t --> ~ narrow a t & ~ narrow b t`.
- Expected proof: FR1a, FR1c (first); resonance_def, FR3, FR1a, FR1c, or `resonance_broadens_both` plus FR1c (second).
- Limit: PRS-55 speaks of loosening defensive *habits* over time. That does not follow: nothing stops narrowing at t+1. Only the moment-level form is a theorem.

## Axiom candidates

**A1. Resonance needs real-time sensory connection and perceived safety (PRS-08, 31, 41, 48).** CALL.
- Plain words: positivity resonance happens only between two people who have real-time sensory connection and who each feel safe. Her lab states this as the theory's own requirement (PRS-41 quotes it: resonance "emerges in circumstances in which real-time sensory connection ... is combined with perceived safety"). Listening is the empirical route to these two conditions; listening itself stays out (O).
- Rough HOL, as an extra conjunct of `fr_model` (new parameters `SC`, `Sf`):
  `(a ~= b & SP a b t & Syn a b t & MC a b t) --> (SC a b t & Sf a t & Sf b t)`
  Optionally symmetry `SC a b t --> SC b a t`, in line with FR4. The ML check needs the new constants to be passed to `fr_model` in axiom `FR`, and M1-M7 need the two extra lambdas (all-False works for M1-M5 and M7; M6 needs them true at t = 0).
- New constants: `sensory_conn :: frag => frag => frtime => bool`, `safe :: frag => frtime => bool`.
- Consequence worth having: with A1, resonance needs safety in both, a second necessary condition beside capacity (T7).
- CALL: her wording ("emerge in circumstances in which ... is combined with") can be read as necessary preconditions (as above) or as enabling conditions; the strict reading is the same strict-or-tendency question as open ruling 4, and PRS-41 records that the face-to-face requirement is now under empirical test (mediated delivery, NCT07005817), so Tom should choose whether it enters as axiom or as an optional FRH-style definition.

**A2. Resonance builds a between-person resource that individual positive affect does not (PRS-49; also PRS-53, PRS-47 as evidence).** CALL.
- Plain words: co-experienced positive affect is not just two people's positive feelings at once; it has consequences of its own. In the current theory every building effect runs through each person's own positive state (FR3 then FR1a then FR2b), so a solitary positive moment builds exactly as much as a resonant one. A2 gives resonance an effect of its own: it builds a bond between the two.
- Rough HOL, as an extra conjunct of `fr_model` (new parameter `Bd`):
  `(a ~= b & SP a b t & Syn a b t & MC a b t) --> Bd a b (Suc t)`
  Durability (`Bd a b t --> Bd a b (Suc t)`) is a further, separate choice and is not proposed here.
- New constant: `bond :: frag => frag => frtime => bool`.
- What would then follow: a model check that solitary positivity does not give a bond (M4-style model with Bd false) shows the dyad-level effect is not reducible.
- CALL: it sits next to FRH2 (upward spiral, also "resonance now brings something next"), which ruling 3 keeps optional; it rests on observational and review-level evidence (PRS-53 single sample, PRS-47 marginal, PRS-50 Speculative); and a bond relation invites the Stump (union) and Kastrup bridges that the ledger holds on Fredrickson rulings 4 and 5. Tom should say whether a dyad-level build belongs in the axioms while FRH2 stays optional.

## C/Q links I was unsure of

- **PRS-49** could be C (resonance, FR3): the theory already says shared affect is more than co-occurring positivity in its *characteristics* (FR3 is one-way, and model M4 shows positivity without resonance). I put it as A2 because its *consequences* claim is what the theory lacks.
- **PRS-06** C (FR5, FR2b): "available to all" read as FR5 quantified over every agent; "non-zero-sum" read as both parties gaining (`resonance_builds_both`, not itself in the map). The triplet's Solution is ethics.
- **PRS-15** C (FR2a, FR2b): the compressing statement is the theorem `resonance_builds_both`, which is not a map id; the map ids cited are its axioms.
- **PRS-28** C (FR1a, FR2b, FR3): same: `resonance_broadens_both` / `resonance_builds_both` are not map ids.
- **PRS-02** Q (vagal_marker) could equally be O: the Solution is a C2A2 reframe; only the Resource touches FRH1.
- **PRS-25** Q (FR5, upward_spiral) could be O (developmental empirical theory, co-authored).
- **PRS-54** Q (FR1c, grief_is_not_resonance): `valence_exclusive` is the real target, but it is not a map id.

## Possibly mis-stated

1. **Map: wrong thinker on `grief_is_not_resonance`.** The map's qualifier column reads `rohr:36 rohr:37 rohr:38`, taken from the theory comment "Rohr's witnessed grief, PRS-36..38". Rohr's PRS-36..38 are about sacred wound, the two halves of life, and action vs contemplation, not grief and resonance. Fredrickson's own PRS-36, 37, 38 are the valence-general imaging results and the grief boundary test, and the draft notes call PRS-36/37 "the tradition's own imaging results". So the ids are almost certainly `fredrickson:36 37 38`, which is why those three are still on the unlinked list. (I read only the three Rohr headlines to check this, since the theory comment points at them.)
2. **All building runs through solitary positivity** (PRS-53, PRS-49, PRS-47). FR3 + FR1a + FR2b make resonance build resources only because each person is positive. So the theory says resonance has no effect beyond each partner's own positive affect, which is the opposite of PRS-53's headline (effects robust to solo positive affect). Not a contradiction in the logic, but a gap in what the theory says about its central construct. A2 is the candidate fix.
3. **FR5 (practice raises capacity) has thin support.** PRS-55's caution cites White, Fredrickson et al. 2023: meditation frequency did not raise positivity resonance. M7 already says practice is not enough for resonance, so nothing breaks, but FR5's own evidence is the loving-kindness work and is contested inside the tradition.
4. **FR2b's fixed increment.** Every broadened moment adds at least one unit, whoever you are. PRS-34 (Speculative) suggests lonely people convert connection into resource less well. This is already ruling 4 (strict or tendency) and is not re-raised.
5. **Theory header** says the PRS-Formal links map "has NOT been updated for this file"; the map does now carry an `@fredrickson` section. Stale comment, minor.
