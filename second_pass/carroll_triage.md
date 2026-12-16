# Carroll: second-pass triage (2026-12-15)

Inputs read: `Carroll.thy`, `C2A2_Integration_Carroll.thy`, the `@carroll` section and the Carroll-relevant `@bridges` rows of the map, the Carroll parts of `findings.md`, `RULINGS_LEDGER.md`, and the Carroll passages of `HANDOFF.md` (12-10 13:15 to 15:55). Every listed triplet was read in full from `wiki/traditions/carroll/prs_triplets.md` (vault file last changed at 49d0950d), including the four new since bfdbd14 (PRS-123 to 126). Nothing else was edited.

**Rows: 96 in `carroll_triage.tsv` = 96 listed.** `merge_triage.py carroll` (check only, no `--apply`) reports `ERRORS 0`, 10 C/Q links.

## Counts

| Class | n |
|---|---|
| C | 1 |
| Q | 6 |
| T | 0 |
| A | 6 rows (2 candidates) |
| X | 8 |
| O | 75 |

The O rows are mostly cosmology and physics results (the Boltzmann-brain, cyclic-universe, dark-energy and black-hole cards), guests' empirical work (attention restoration, urban scaling, LLM cognition, organoids, ecology), ethics and end-of-life applications, and cards whose Solution was never heard ("pending audio", "not determined"). The X rows are all Many-Worlds or Bayesian arithmetic, both named in the header's "NOT formalized" list.

## T candidates

None. Several triplets restate what the theory already proves (PRS-104 and PRS-106 restate `higher_levels_are_real_and_emergent`; PRS-08 restates `real_consciousness_is_emergent`), but those are not new theorems. No listed triplet makes a claim that CA1-CA8, alone or with B14-B19, should prove and does not yet.

## A candidates

### A1. Cognitive instability disqualifies a theory (CALL)

**Supporting triplets:** PRS-98 (Carroll's stated view), PRS-56 (a listener's challenge to it, Solution pending audio). Related but classed O: PRS-23, 43, 54.

**Plain words.** A theory is not warranted if, once accepted, it would undermine the evidence used to support it. Carroll's case is Boltzmann-brain cosmologies: a fluctuated brain has no reason to trust memories that are not causally linked to a real past. This is a second necessary condition on warrant, next to CA7's "tangible gains".

**Rough HOL:**
```
CA9: "warranted T ⟶ ¬ self_undermining T"
```

**New constants:** `self_undermining :: ptheory ⇒ bool` (accepting T would remove the grounds for accepting T).

**Axioms it sits beside:** CA7. Together they give `warranted T ⟶ gains T ∧ ¬ self_undermining T`.

**CALL.** The header puts the Bayesian arithmetic behind his standard out of scope, and the vault records this rule as contested inside the tradition (PRS-56 asks why "we cannot coherently believe it" should mean "the theory is disfavored"), so Tom has to decide whether a methodological criterion of this kind belongs in a minimal theory or stays with the excluded method.

### A2. Free will is not settled by determinism (CALL)

**Supporting triplets:** PRS-92 (Carroll: determinism is a physics question, free will a question about agents), PRS-112 (describing deliberating agents and organizing justice are separate questions; libertarian free will rejected as unclear), PRS-93 (rejecting desert is compatible with compatibilism). PRS-40 gives List's stronger reading (free will needs indeterminism at the agent level, which is compatible with micro determinism). Related, classed Q: PRS-18. This is the "Carroll, free will" group in `findings.md`; PRS-04, already linked to CA3, is its root.

**Plain words.** Whether the Core Theory is deterministic does not decide whether agents choose. Choices are what a useful agential vocabulary speaks of, so by CA3 they are real whatever the fundamental dynamics are like.

**Rough HOL.** No new axiom is needed for Carroll's version. Two new constants and one check would be enough:
```
consts deterministic :: "voc ⇒ bool"   chooses :: "ent ⇒ bool"
lemma "deterministic core ∧ (∃x. chooses x ∧ real x)"   nitpick[satisfy]   (compatibilism: consistent)
lemma "deterministic core ⟶ ¬ (∃x. chooses x ∧ real x)" nitpick           (incompatibilism does not follow)
```
List's version (PRS-40) would need an axiom, roughly `chooses x ⟶ (∃v. useful v ∧ speaks_of v x ∧ ¬ deterministic v)`.

**CALL.** Tom ruled on 12-10 (15:19) that compatibilism needs only "if the physics story were complete, free choice could remain", and compatibilism is also on the Loughran list. So Tom has to decide whether this goes in `Carroll.thy` as Carroll's own (checks only), or takes List's stronger axiom, or stays with the Loughran compatibilism thesis to avoid a duplicate.

## C/Q links I was unsure of

- **PRS-79, C CA2.** "Life uses the second law; no new physics; life is not anomalous." CA2 says the Core Theory is accurate across the everyday regime, which includes living things. The card's content is the thermodynamic accounting, so this could be O instead.
- **PRS-05, Q CA1 CA3.** This is an application to religion. It is kept as Q because the split it proposes ("science owns the core ontology, religion provides stories") reads CA3 more weakly than the axiom does: CA3 makes whatever a useful religious vocabulary speaks of real.
- **PRS-16, Q CA1 bridges:H2.** Many-Worlds itself is X. The link is to what it implies about CA1 (see below).
- **PRS-61, Q bridges:H2.** The direction of Carroll's answer is not recorded. The link rests on the program the card describes (space derived from Hilbert space), not on his verdict.
- **PRS-18, Q CA4 bridges:E1.** The supervenience half fits CA4 (`fixed_by`). The non-reducibility half bears against E1, as PRS-41 already does. This is List's view as Carroll took it up, not a statement Carroll made in his own words.
- **PRS-29, Q CA6.** The link is to the coarseness of the predicate `conscious`, not to the content of CA6.
- **PRS-111, Q CA3.** See below.
- **PRS-108** (O) could be Q CA3, for "effective theory with a known domain of validity". It was left O because the episode was not heard and the framing is the agent's inference. The header's Limitation already says that domains of applicability are not computed.
- **PRS-126** (O). The distinction between physical stuff and descriptions of it is already built into the theory's types (`ent` and `voc` are separate). No proposition id states it, so there is nothing to link.

## Possible mis-statements in the theory

1. **CA1 against Mad-Dog Everett (PRS-16; also PRS-13 and PRS-61, alongside PRS-14, 62 and 90 from the first pass).** CA1 says the fundamental things are *exactly* those the Core Theory speaks of. But in Carroll's own ontology, the wave function evolving under the Schrödinger equation is the only fundamental ingredient. On that view the Core Theory (quantum field theory plus general relativity, in the everyday regime) is an effective theory, and its fields, and spacetime with them, are emergent. The first pass raised this against bridge H2. It also bears on CA1 itself, because CA1 assigns fundamentality to an effective theory. The header's exclusion of Many-Worlds does not settle this, because CA1 is still a substantive claim about what is fundamental. One possible fix: read `core` as "the fundamental theory, whatever it is", and keep "the Core Theory in the everyday regime" only for CA2. That is a ruling for Tom, not something to change in this step.
2. **CA3 and moral anti-realism (PRS-111, against PRS-31).** Carroll now says he is "not a moral realist anymore": moral principles are constructed, and evolved instincts are inputs to them. CA3 makes whatever a useful moral vocabulary speaks of real. That is consistent with his new view only if "real" in CA3 means real-as-emergent (possibly constructed), and not objective. The theory does not say which, and someone importing CA3 into an ethics bridge could read moral realism into it.
3. **`conscious` is yes/no (PRS-29).** The triplet records Carroll resisting sharp sentience boundaries. The header's Limitation names `useful`, `real` and `fixed by` as yes/no simplifications, but not `conscious`. A one-word addition to the header would cover it.
4. **CA7 may be incomplete (PRS-98).** If A1 is right, "gains" is not the only necessary condition Carroll places on warrant. This is the A1 candidate, not an error in CA7 as stated. Separately, the first pass already recorded that PRS-110 widens "tangible gains" to more than empirical gains.
