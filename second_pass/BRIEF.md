# Second pass, step 2: triage brief (2026-12-15)

## Goal
For one thinker, go through every PRS triplet that the PRS-Formal links map leaves
unlinked, and sort each into exactly one class. The output is a reading of the
vault against the thinker's Isabelle theory. It decides nothing: theory files and
the map are NOT edited in this step.

## Inputs (all local, read-only)
- Unlinked triplets for the thinker: the thinker's section of
  `~/C2A2-Formal/prs-formal-links/SECOND_PASS_READING_LIST.md`.
- The triplets themselves: `~/Documents/Claude/Projects/RC Karpathy Wiki Project/wiki/traditions/<slug>/prs_triplets.md`.
  Read each listed triplet IN FULL (Label, Problem, Resource, Solution, and any
  other fields). The first pass read only first lines; that is the gap this fixes.
- The theory: `~/C2A2-Formal/<Theory>.thy` (axioms, definitions, theorems, and the
  header's "Not formalized" list).
- The thinker's notes file in `~/C2A2-Formal/` (rulings, deliberate exclusions).
- Current links for this thinker: the `@<slug>` section of
  `~/C2A2-Formal/prs-formal-links/prs_formal_links_map.txt`
  (format: `id | kind | plain words | PRS it compresses | PRS that qualify it`).
- Open rulings: `~/C2A2-Formal/RULINGS_LEDGER.md` (so you do not re-raise one).

## Classes (one per triplet)
- **C** (compresses): an existing proposition already states, in one line, the claim
  this triplet's Solution or Resource makes at length. Name the proposition id(s).
- **Q** (qualifies or contests): bears on an existing proposition without supporting
  it as written: narrows it, leaves it open, or says the opposite. Name the id and
  say which in a few words.
- **T** (theorem candidate): a first-principles claim the CURRENT axioms and
  definitions should already prove. State it in plain words and in rough HOL over
  the theory's own constants, and name the axioms you expect the proof to use.
  Do not run Isabelle; step 4 will.
- **A** (axiom candidate): a first-principles claim of the thinker's that the theory
  neither states nor proves, and that could be stated with the theory's
  vocabulary plus at most one or two new constants. State it in plain words and
  rough HOL; list new constants. Mark **CALL** if adding it needs a ruling from Tom
  (it forces a reading, contradicts or strains an axiom or a ruling, imports a
  contested empirical claim, would collide with another thinker, or changes the
  theory's scope), and say in one sentence what the call is.
- **X** (already excluded on purpose): the header's "Not formalized" list or the
  notes file already put it out, with a reason. Cite where.
- **O** (out): empirical result, method, number, application (AI, medicine, ethics,
  institutions, pastoral), history or biography, reception, or the program
  describing itself. One-to-four-word reason.

Be strict about A. The theories are minimal on purpose: every axiom is a liability
(a fresh chance of inconsistency, a check to maintain). A claim earns A only if it is
a principle of the thinker's, not a consequence, an example, or a restatement. When
in doubt between A and O, choose O and say why in the note. When in doubt between C
and Q, choose Q.

## Output (write both; nothing else)
1. `~/C2A2-Formal/second_pass/<slug>_triage.tsv`, tab-separated, header line
   `prs	class	props	note`, one row per listed triplet, in list order.
   `props` is a space-separated list of proposition ids from the map (C/Q), or
   `-`. `note` is one line, no tabs.
2. `~/C2A2-Formal/second_pass/<slug>_triage.md` containing:
   - counts by class;
   - every T and A in full (plain words, rough HOL, axioms used or new constants,
     CALL text), grouped where several triplets support one candidate;
   - any C/Q link you were unsure of;
   - anything in the theory that the triplets suggest is mis-stated (with PRS ids).

The row count of the TSV must equal the number of triplets listed for the thinker.
Check this before finishing and report both numbers.

## Do not
Edit any `.thy`, map, ledger, notes or vault file. Run Isabelle. Read other
thinkers' triplets except where a triplet explicitly points to one. Write outside
`~/C2A2-Formal/second_pass/`.
