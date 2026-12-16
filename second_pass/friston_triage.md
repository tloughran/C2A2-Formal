# Friston: second-pass triage (2026-12-15)

Inputs: `Friston.thy`, `C2A2_Integration_Friston.thy`, `C2A2_Integration_SameFEP.thy`, `C2A2_Integration_FEP.thy`, the `@friston` and `@bridges` sections of the links map, `findings.md` (Friston rows), `RULINGS_LEDGER.md`, the Friston passages of `HANDOFF.md`, and all 77 listed triplets read in full from `wiki/traditions/friston/prs_triplets.md`. There is no Friston notes file. Nothing else was edited.

TSV rows: **77**. Triplets listed for Friston: **77**. The order matches the list. `merge_triage.py friston` (check mode): `ERRORS 0`, 6 links.

## Counts by class

| Class | Count |
|---|---|
| C | 1 |
| Q | 4 |
| T | 0 |
| A | 4 (one candidate, A1) |
| X | 2 |
| O | 66 |

Most of the unlinked triplets are methods (DCM, ODEM, SPM, DR-FREE), empirical results, clinical and AI applications, and the program describing itself. The theory's first-principles core (FR1-FR8) was already linked to the triplets that state it in the first pass (1, 4-8, 22, 23, 33, 34, 41-44, 55-57, 74, 84, 95-99).

## T candidates

None. No listed triplet states a claim that FR1-FR8, or the bridges, prove and that no theorem already names.

## A candidates

### A1: consciousness needs a lasting, active thing that models itself (CALL)

Supported by PRS-87 (main source), PRS-09, PRS-21 and PRS-85. Related but classed O: PRS-62 (a conditional assumption only), PRS-92 (Bach's thesis), PRS-71 (a measure, classed X). This is the "what consciousness adds" doctrine that `findings.md` already lists as uncovered.

- *Plain:* whatever is conscious is a lasting thing that can act and whose internal states track itself, that is, it models itself as the author of its own sensations.
- *Rough HOL:* `conscious s ⟶ persists s ∧ active s ∧ tracks s s`
- *New constants:* `conscious :: sys ⇒ bool`. Self-modelling uses the existing `tracks`, applied to s itself. Nothing in FR1-FR8 rules out `tracks s s` (FR7a makes only `subsys` irreflexive).
- *What follows with it:* `conscious s ⟶ conforms s`, by FR1 and FR2. The "as if" register is kept: A1 does not give `infers s`.
- *Stronger reading, not proposed:* PRS-09 states sufficiency ("consciousness is inevitable" given a self-referential model under a blanket): `blanket s ∧ tracks s s ⟶ conscious s`. That would make every lasting self-tracker conscious, at any scale, cells included.
- *Each conjunct and its source:* `tracks s s`: PRS-87, 09, 21. `persists s`: PRS-85 (mortal computation; hedged, "may"). `active s`: PRS-87 ("you are authoring your own sensations").
- **CALL:** this would add consciousness to a theory that has none so far. It imports a contested theory of consciousness (the INTREPID collaboration, PRS-38, puts it under test). It would also meet Kastrup's and Hoffman's "consciousness is fundamental" and Levin's basal-cognition claims through the bridges, possibly in a collision. Tom has to rule on whether Friston's consciousness theory belongs in the formal core at all, and if it does, on necessity only or necessity and sufficiency.

## Unsure C/Q links

- **PRS-79, C FR1.** Classed C on the Resource only: "any random dynamical system ... can be described as minimizing variational free energy". "Any random dynamical system" is wider than FR1's antecedent (has a blanket and lasts). It matches the open lemma `conforms s ⟶ persists s` rather than contradicting anything. It could be Q.
- **PRS-10, Q FR5 FR6.** Reasoning, read as model selection, is put beside action and perception as a third form of free energy minimisation. It widens the theory. It does not contest it, and the theory has no constant for model selection.
- **PRS-88, Q `type sys`.** The map row `type sys` is named by its first token, `type`. The triplet qualifies the theory's premise that things are given: on Friston's account, carving the world into things, selves and others is itself learned inference.
- **PRS-91, Q FR8.** Alignment, read as mutual predictability among agents and their non-agent niche (air, food), widens mutual tracking beyond agents. This fits Tom's earth-and-moon ruling, so it supports rather than strains `any_two_that_sense_each_other`. Q, not C, because FR8 is stated for any two lasting things and the triplet is mainly an AI argument.
- **PRS-16, PRS-71, X.** Both are excluded by the header's statement that plain HOL has no probabilities and does not compute free energy. The header has no list headed "Not formalized", so X rests on that coarsening paragraph. If that is too loose a reading, both become O.

## Possibly mis-stated in the theory

1. **FR4 and `expects` range over states, not paths** (PRS-75, with PRS-82; also the already-linked PRS-95, "circulates through its characteristic states"). Friston's path-integral formulation and homeorhesis put the preference on trajectories. FR4 ties `settles` (coming to rest) to `expects`. For an itinerant thing that never comes to rest, such as an oscillating climate, a business cycle or a life cycle, FR4 is true only because nothing satisfies its premise. It says nothing about the case Friston treats as typical. Possible repair: let `st` stand for paths, or read `settles` as "stays within" rather than "comes to rest". (The connection to the path-integral FEP in PRS-75 is the vault agent's own inference, not a claim the paper makes.)
2. **`type sys` treats individuation as given** (PRS-88; compare the already-linked PRS-43, the FEP as "a map of any possible map"). This may be an acceptable simplification and not a mis-statement. It is noted because Friston calls the division into things "a real frontier problem".
3. **FR1's antecedent may be too narrow** (PRS-79): the vault states the principle for any random dynamical system. The theory already leaves `conforms ⟶ persists` open, so nothing has to change. Recorded only so the open lemma has a source.

## Not re-raised (already open)

- Planning as the mark of true agency: ledger section 4 item 5 (PRS-34). PRS-76, 86 and 94 bear on it and are classed O, each with a note.
- Hoffman–Friston trace blankets (parked 12-14), Hawkins–Friston thalamus (Hawkins ruling 2), and the earth-and-moon gap (parked set). No listed triplet adds to these beyond PRS-91 above.
