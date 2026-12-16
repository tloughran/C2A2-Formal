# Hoffman: second-pass triage (2026-12-15)

35 triplets listed, 35 rows in `hoffman_triage.tsv`. `merge_triage.py hoffman` (check mode): ERRORS 0.
Each triplet was read in full from `wiki/traditions/hoffman/prs_triplets.md`, against `Hoffman.thy`,
`Hoffman_Time.thy`, `C2A2_Integration_Hoffman.thy`, `C2A2_Hoffman_Informative.thy`, the `@hoffman` and
`@bridges` map sections, `findings.md`, the ledger and the Hoffman passages of `HANDOFF.md`.

## Counts

| C | Q | T | A | X | O |
|---|---|---|---|---|---|
| 0 | 2 | 0 | 0 | 9 | 24 |

Most of the list is the program describing itself (TRACE Institute, outreach, reception: 19, 20, 39, 44,
50, 51, 57, 61), applications (AI, ethics, UAP, DMT: 05, 06, 26, 33, 38, 40, 52, 65) and kernel-level
mathematics the header leaves out (09, 35, 45, 54, 56). The X rows are the header's own exclusions:
the eight conjectures (28, 64, 67), the kernels (12, 29), quantum theory (11), and the Friston relation,
whose formal version is parked as Q2 (10, 31, 47).

## T and A candidates

None.

Considered and not taken:
- **PRS-23, Hoffman's Law** ("a theory of everything starts with a theory of mind"). It is his own named
  principle, but its ontological content is already HO3 plus `spacetime_is_not_fundamental`. What it adds
  is a rule about which theories count as candidate TOEs, and the file has no type of theories. Adding one
  would be a scope change and would aim the rule at Carroll, Wolfram and Arkani-Hamed (the triplet names
  all three). Classed Q HO3. If Tom wants it, it is an A with a CALL (scope change; collides with every
  physics-first thinker).
- **PRS-55, "locally Boolean"** (the traces below any agent form a Boolean algebra). A theorem of the
  kernel mathematics (Thm 7.5), not a first principle, and it would need meet, join and complement, more
  than two new constants. Classed Q on the "no universal trace order" check.

## C/Q links I was unsure of

- **PRS-23 Q HO3.** Could be read as C (the ontology is HO3), but the triplet's weight is the methodological
  gate, which HO3 does not state. Q per the brief's tie rule.
- **PRS-55 Q `no`** (the check row "no universal trace order"; `no` is that row's first token, which is how
  `merge_triage.py` keys it). It agrees with the check (globally non-Boolean) and adds the local Boolean
  structure. Could equally be O (a mathematical result). PRS-35 says the same thing in one clause and was
  left O, since its main claim is the Lebesgue-logic homomorphism.

## Evidence bearing on open items (not new rulings)

- **A6 `icons_vary_with_the_agent`** (open, ledger "A2/A6"): PRS-11 locates "observer-dependence" in the
  agent's interface, and PRS-56 stresses "many observer-relative views of one ambient computation". Both read
  as support for A6, hence for `collision_over_the_onlooker_hoffman`. Neither is from Hoffman's own words on
  icons, so this is evidence for the ruling, not the ruling.
- **Q2 (parked):** PRS-31 extends the trace-blanket claim from boundaries to the inference dynamics (surprise
  minimization without substrate or a true world state); PRS-47 leaves exact vs structural identity open. Add
  them to the reading for Q2 beside PRS-10.

## Possible mis-statements in the theory

- **PRS-29 against the word "perceptual".** The current formalism withdraws the perception/decision/action
  split as "dualist residue". `icon_of` is glossed "an icon on a's *perceptual* interface", and HO5's
  `shaped`/`veridical` speak of "a's perception". The formulas do not depend on the split, so this is a gloss
  question only. (PRS-05 and PRS-06 still assume the split; PRS-29 says they are superseded.)
- **PRS-06 against yes-or-no `cagent`.** It speaks of "a conscious agent to some degree". HO3 and HO4 make
  agency and experience all-or-nothing. Weak evidence (an ethics application, pre-PRS-29), but it is the same
  question as Levin's spectrum and dissociation by degree.
- **PRS-59 against HO5's primitive `shaped`.** The program asks whether natural selection can be derived from
  agent dynamics, rather than standing beside it. HO5 takes selection as given. Not a contradiction (HO5 says
  nothing about what selection is), and the source is one sentence; record only.
- **PRS-54 on the order.** It speaks of "trace equivalence", which supports keeping `trace_of` a preorder
  (HO8a, HO8b, no antisymmetry), as built.
