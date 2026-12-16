# Wolfram: second-pass triage (2026-12-15)

Inputs read: `Wolfram.thy`, `C2A2_Integration_Wolfram.thy`, the `@wolfram` section and the W/A rows of `@bridges` in the map, the Wolfram part of `findings.md`, the Wolfram passages of `HANDOFF.md` (design note, 12-10 build, 12-11 rulings), `RULINGS_LEDGER.md`, and every listed triplet in full from `wiki/traditions/wolfram/prs_triplets.md`. Nothing else was edited.

**Rows: 78 in `wolfram_triage.tsv` = 78 listed.** `merge_triage.py wolfram` (check only, no `--apply`): `ERRORS 0`, 9 C/Q links.

## Counts

| Class | n |
|---|---|
| C | 0 |
| Q | 5 |
| T | 0 |
| A | 1 row (1 candidate) |
| X | 40 |
| O | 32 |

X is large because the header's "Not formalized" list names hypergraph rewriting, the derivations of relativity and QM, branchial vs rulial space, the Principle of Computational Equivalence (beyond one check), ruliology, AI, mathematics and science policy. Most of the unlinked Wolfram triplets are AI or mathematics. A row is X only when the header names its topic. O covers method, history, reception, institutions, numbers, empirical ruliology and biology, and the program describing itself.

## T candidates

None. Several rows apply existing results, but none is new:
- PRS-75, 49 and 34 apply WO5 (nobody jumps ahead of an irreducible computation) to AI alignment, verification and accountability. Read inside the theory, that is `nobody_outruns_an_observer_like_us`.
- PRS-95 ("minds with multiple selves differ") restates the contrapositive of `felt_time_needs_the_single_thread`.

## A candidates

### A1. Pockets of reducibility (CALL)

**Classed A:** PRS-36.
**Also supporting, classed otherwise:** PRS-25 (Q), PRS-66, 68, 72 and 87 (X, mathematics or science policy), and PRS-37 (already linked to WO9 and `wreach`).

**Plain words.** Every observer like us can jump ahead of *something*. Inside the irreducible bulk there are pockets of computational reducibility. A bounded observer's science, mathematics and understanding consist in finding and using those pockets. As written, the theory states only limits: `shortcuts` could be empty everywhere, and every theorem would still hold. That leaves no room for the regularities that PRS-06 says observers like us find ("why these laws of physics").

**Rough HOL:**
```
WO13: "like_us a ⟶ (∃x. shortcuts a x)"
```
**New constants:** none.
**Consistency, by hand:** x cannot be the ruliad (WO7), and it cannot be irreducible (WO5), so it cannot be an observer like us (WO6). A construct of a's own sample can serve as a witness. No conflict is visible, but nitpick should confirm this in step 4.

**CALL.** This forces a reading of `shortcuts`. Does predicting a coarse-grained construct (where a thrown ball lands) count as "telling what x will do faster than x does it"? Or does shortcutting apply only to whole computations? Tom should rule on this before the axiom is added. The same reading decides whether PRS-25 (below) is a real tension. A second, smaller point: the evidence for this principle comes mostly from mathematics and AI rows that the header excludes. The axiom would state only the observer-level principle.

### Considered and not made A
- **Life and evolution as rulial processes** (PRS-21, 24, 33, 52, 73; `findings.md` names 21/24/25/33 as a candidate group). Each version needs at least three new constants (living, purpose or rule-ensemble, and selection history), or it collapses into a consequence ("living things are not fundamental"). PRS-21 and 73 are conjectured ruliological results, not principles. All are O. If Tom wants this group formalized, it needs its own small design, not a single axiom.
- **Objectives as observer-attributed** (PRS-93): "having an objective is a description an observer applies, not a property of the rules." This could be stated with one constant (`has_objective x ⟶ ∃a. construct_of x a`, or similar). But the only source is a secondary summary rated Speculative, and the topic is AI. It is X, noted here in case a better source turns up.

## C/Q links I was unsure of

- **PRS-25 → Q WO5 WO6.** Organisms reliably reach developmental targets, even though their substrate is irreducible. I read this as narrowing WO5/WO6, which apply irreducibility to a whole object, not to a scale or a feature. It could also be read as not touching them at all: an organism "constrains" its future and does not predict it. I chose Q (narrows) because a biologist does predict the target, which looks like `shortcuts b a` for an organism a that is like us.
- **PRS-53 → Q WO1 (contests).** This records McGilchrist denying that the computational description exhausts what there is. It is a rival's position, not Wolfram's, and the evidence gate is open (no transcript). The real home may be a McGilchrist-Wolfram bridge (the ledger lists that pair as "mixed"), not WO1.
- **PRS-85 → Q WO6 WO5 (leaves open).** See the mis-statement note below.
- **PRS-94, PRS-95 → Q WO8 like_us.** Both are about consciousness or inner experience, which the theory does not have as a constant. WO8 is about felt passage of time. The link holds through the single thread (PRS-94: consciousness is an evolved single thread for action choice) and through what observers not like us experience (PRS-95). Both sources are chapter titles plus summaries; PRS-94 is rated Speculative.

## Possible mis-statements in the theory

1. **WO6 asserts something Wolfram's own program calls unproven** (PRS-85; compare PRS-09, already linked to WO5). Irreducibility is not proven for any specific simple rule, Rule 30 included. Yet WO6 states as an axiom that every observer like us is irreducible. That is a fair reading of Wolfram's position, but the axiom's comment should say it is his conjecture, not a result.
2. **Whole-object `shortcuts`** (PRS-25; also PRS-48 and PRS-92, already linked). Wolfram's irreducibility comes with reducible pockets and a tradeoff between reducible and irreducible behaviour. Because WO5/WO6 make "no shortcut" hold for the whole object, `nobody_outruns_an_observer_like_us` forbids even coarse prediction of a person or organism. That is likely stronger than Wolfram's view. This is tied to the A1 CALL; the header's "Limitation" paragraph already notes that irreducibility comes in degrees.
3. **WO12 requires only one other near observer.** For Wolfram, objectivity rests on *plurality*: "lots of us" (PRS-51). PRS-100 adds "many similar, self-replicating, communicating entities". Both are already linked, so neither is in this list. WO12 says `∃b. b ≠ a ∧ near t a b ∧ samples t b x`, so two observers are enough. This is a weakening, not an error. Making it exact needs a counting or "many" notion the theory lacks.
4. **PRS-99 ("branches always merge"; the ruliad is far larger than mathematics)** is X, because branchial space and mathematics are excluded. It is a direct counter-position to Carroll's many-worlds, and a possible future collision theorem if a Carroll-Wolfram bridge is built.
