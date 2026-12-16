# Hawkins: second-pass triage (2026-12-15)

Inputs: `Hawkins.thy`, `Hawkins_draft_notes.md`, `Hawkins_check_results.md`, the `@hawkins` section of the links map (ids: `percept`, HW1-HW7, `text_no_frame`), `RULINGS_LEDGER.md`, and all 97 listed triplets read in full from `wiki/traditions/hawkins/prs_triplets.md`. Nothing else was edited.

TSV rows: **97**. Triplets listed for Hawkins: **97** (PRS-01..19, 22..99; PRS-20 and PRS-21 are already linked). Row order matches the list.

## Counts by class

| Class | Count |
|---|---|
| C | 9 |
| Q | 12 |
| T | 0 |
| A | 2 (one candidate, A1) |
| X | 1 |
| O | 73 |

Most of the file (PRS-36 on) is Thousand Brains Project roadmap, Monty engineering, brainstorm chapter titles, and neuroscience reports. These are O. The first-principles claims are concentrated in PRS-01..21.

## Support found for the uncited propositions

- **percept**: C PRS-02, PRS-10. Q PRS-26, 29, 30, 62, 83.
- **HW1** (every model anchored to a frame): C PRS-01, 04, 11, 37. Q PRS-40.
- **HW2** (vote only for what is modelled in full): C PRS-10, PRS-15 (both from the Resource field only).
- **HW3** (prediction error drives learning): no clean C. PRS-13's Resource states it, but that row is classed A. Q PRS-54, 60, 68, 77: each widens prediction error's role beyond learning, to attention, policy, hypothesis reset and splitting.
- **HW5** (predicting one's own action needs a model): C PRS-01, PRS-18 (with HW4).
- **HW7** (`~ component x x`): **no triplet supports it.** See "Possibly mis-stated" below.
- **text_no_frame**: C PRS-18. Ruling 1 (keep HWH1 optional) is already open, so it is not raised again.

## T candidates

None. The triplets' first-principles claims that follow from the axioms are already theorems: `understanding_needs_frame` (PRS-01), `text_trained_understands_nothing_given_HWH1` (PRS-18), and M4 for no homunculus (PRS-02).

One derived claim, which no row is classed under, is listed for step 4 in case it is wanted:
- *Plain:* if x is a percept of s and p is a component of x, then some column models p.
- *HOL:* `percept s x ∧ component p x ⟶ (∃c'. models c' p)`
- *Uses:* `percept_def`, HW2, HW6. (Suggested by PRS-67 and PRS-20.)
- The stronger claim, that some column **of s** models p, does **not** follow. See the HW6 item below.

## A candidates

### A1: learning (model-building) requires movement. Rows PRS-13, PRS-17. Also echoed in PRS-08 and PRS-18, which are classed O and C.

- *Plain:* a column comes to model an object only by moving its sensor over that object, that is, by sensorimotor exploration. Passive ingestion cannot substitute. PRS-17 calls this "the core HTM claim that intelligence requires movement", and PRS-13 says passive data ingestion "cannot substitute".
- *Rough HOL:* new constant `explored :: hwcol ⇒ hwob ⇒ bool` ("c's sensor has moved over x"). Then either
  - weak: `learns c x ⟶ explored c x`, or
  - strong: `models c x ⟶ explored c x`.
- *New constants:* `explored` (1).
- **CALL.** With the strong form, the premise "a text-trained system's columns explore nothing" gives HWH1 at once, through HW1's contrapositive on models (`text_trained s ∧ hwpart c s ⟶ ¬ models c x`). So A1 is a second road to the conclusion that ruling 1 holds open: that C2A2's text-trained agents understand nothing. Tom should rule on A1 together with ledger cluster 1b (HWH1) and decide whether it is in scope. It also bears on the Hawkins–Friston bridge, since "action is constitutive of learning" is active inference's ground as well. The weak form avoids the HWH1 route but is close to idle without the strong one.

## C/Q links I was unsure of

- **PRS-04, 10, 11, 15 (C):** each is classed C on its **Resource** field alone. In each, the Solution is a C2A2 application or a cross-tradition bridge, and that part would be O. If the step-3 rule is that the Solution decides, these four become O.
- **PRS-18 (C text_no_frame HW4):** the triplet asserts HWH1, but the theory keeps HWH1 as an optional definition. C here means "states the definition's content", not "supports it as an axiom".
- **PRS-37 (C HW1):** this rests on `hwob` covering concepts (its comment says "object or concept"). If `hwob` is meant to be physical objects only, PRS-37 becomes Q, or a scope question.
- **PRS-29, 30, 62 (Q percept):** together they say that voting presupposes a frame shared across columns (`percept s x ⟶ ∃r. ∀c. hwpart c s ∧ hwactive c ⟶ anchored c x r`). The programme states this as an *open problem*: columns anchor independently (PRS-62), and PRS-30 is Speculative. So it is held at Q, not A. If it ever becomes a stated position, it would be an A candidate under the open voting-rule ruling 3.
- **PRS-54, 60, 68, 77 (Q HW3):** these could be read as O (Monty mechanisms). They are Q because each makes prediction error do work that HW3 does not name. None contests HW3, and M6 is untouched.
- **PRS-77, 84, 96 (Q HW6):** together they suggest the component relation is learned and revisable (split on prediction error), with role assignment fluid. HW6 treats `component` as given and static. None of them contradicts it.

## Possibly mis-stated in the theory

1. **HW6 is not tied to the system** (PRS-20, PRS-67). `component p x ∧ models c x ⟶ (∃c'. models c' p)` lets the component be modelled by a column of *any* system, including a different brain. PRS-20 and PRS-67 describe lower modules **in the same system** modelling the child. The intended form is probably `component p x ∧ models c x ∧ hwpart c s ⟶ (∃c'. hwpart c' s ∧ models c' p)`. `components_anchored` would then strengthen to the same system. This is a reading change, so Tom should see it before anything is edited.
2. **HW7 is irreflexivity only, and no triplet supports it.** If composition is meant to be a well-founded part-whole order (PRS-67: room → table → mug → logo), HW7 forbids only 1-cycles: `component p x ∧ component x p` is still consistent. Either HW7 is formal hygiene (then say so in a comment) or it wants acyclicity or transitivity. PRS-95's parent/child "loop" is an inference loop, not a component cycle, so it does not bear on this.
3. **Time (PRS-05).** The header says "No time index" but gives no reason. PRS-05 states that temporal-sequence prediction is "the fundamental unit of cortical learning" (an HTM-era principle). It is classed O here because its Solution is a C2A2 application. The exclusion has no recorded reason, though, so it is not an X. Worth a sentence in the header.
