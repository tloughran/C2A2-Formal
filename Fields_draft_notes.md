# Fields: notes for Tom (draft, Dec 14 2026)

> **Superseded in part (2026-12-14, later).** Kept as the record of the draft. The checked theory is `Fields_Anthropic_FEP.thy`, not `Fields_draft.thy`; it was renamed because "Fields" clashes with HOL.Fields. The candidate bridges below were settled as follows. Loughran: B21. Friston and Levin: one FEP asserted (B22–B25), so the scope question is closed. Hoffman and Wolfram: still open. Results: `Fields_check_results.md`.

Companion to `Fields_draft.thy`. Drafted from the C2A2-wiki (`wiki/traditions/fields/wiki.md` and `prs_triplets.md`, 12 PRS, approved Dec 14). Not yet run through Isabelle.

## The account in plain words

- **The free energy principle as an anthropic principle.** Whatever can be observed has a sustainable interaction with its environment (FD1; PRS-03).
- **The interaction window.** A sustainable interaction is strong enough to exchange information and not so strong that it destroys the system (FD2; PRS-04). In a uniform environment that window sets the spherical optimum (FD3).
- **The scale-free, quantum FEP.** A weakly coupled system with enough degrees of freedom acts to reduce variational free energy (FD4; PRS-10). This is a proved result within its assumptions, so it enters as an axiom.
- **Neuromorphic architecture for free.** A sustainable system with mutable form and limited local free energy, in a non-uniform environment, is layered (FD5; PRS-05).
- **The interaction is the target.** Keeping a specific interaction going requires that it be sustainable (FD6). Viability is defined on the system-and-environment pair, not on the system (PRS-07).
- **Precise goals.** A goal is a specific interaction with a specific environment (definition PursuesGoal; PRS-09).
- **Cognition without a world model.** Conscious-agent networks give memory, attention and categorization (FD7; PRS-11).

Three hypotheses are kept out of the axioms, so they can be switched on and tested:
- **H1 Islands (PRS-08):** any two distinct stable forms are separated by an unstable one.
- **H2 History as local search (PRS-06):** whatever a historical process produces that persists is a form the deeper principles already made stable.
- **H3 Your resolution (stated Dec 14, pending as proposal LF1):** from the all-at-once standpoint every form is free lunch; for some observer travelling through it, some form is agentic work instead.

## What follows (theorems)

- T1: whatever is observable sits inside the interaction window.
- T2: the layered architecture comes with the principle. No separate adaptation is needed.
- T3: in a uniform environment, observable systems sit at the spherical optimum.
- T4: a goal in Fields's sense is a viable interaction.
- T5: under H2, two different histories that reach persisting forms both reach stable forms. The history does not decide stability.
- T6: under H1, no two distinct stable forms are joined by stable forms at every point between them.

## What is not forced (model checks)

- M1: the axioms are consistent.
- M2: a buildable system need not be viable (PRS-07).
- M3 and M4: **the triviality objection fails at the level of logical form.** The axioms force neither that every system pursues a goal nor that none does. This is Chis-Ciure's "all or nothing" objection, answered.
- M5: a conscious-agent network need not model the world as it is (PRS-11).
- M6: H1 and H2 are not forced.
- M7: **your resolution is consistent** with Fields's axioms and both his hypotheses. Free lunch for the whole and agentic work for an observer can hold together. That answers, in a first form, the tension with tradition-constituted rationality noted in the Fields wiki.
- M8: being inside the window does not by itself make a system observable.

## What the logic leaves out

- Quantities. The window, the bulk-to-boundary ratio and the free energy itself are kept as yes-or-no predicates.
- Isospin (PRS-02). It is a template for what a constraint would look like, not a claim about biology.
- Embedding spaces (PRS-12). It is co-authored and Fields is not the lead, so it is left for the Levin theory.
- Quantum reference frames and the holographic screen. These are in his papers but not yet in the approved PRS.

## Candidate bridges (to be stated against the built theories)

The plan was for Fields to import the Friston, Levin and Hoffman theories. Those theories are on the Mini and I couldn't see their names, so this draft imports only Main, like the others. The bridges below are for the Mini session to state once it has matched the names.

- **Friston (strongest):** FD4 says the FEP holds for generic weakly coupled quantum systems, not only organisms. Check whether Friston's theory restricts the FEP to "sufficiently complex systems" (your note of Dec 9 on Levin and Friston). If it does, FD4 with ManyDOF is the same restriction in other words; if not, the two disagree on scope.
- **Levin:** "free lunch". H2 and T5 are Levin's free-lunch idea stated for form, and T2 is a free lunch for architecture. Match Levin's free-lunch constant, and check whether Levin's "no system has zero agency" (your Dec 9 reading: his suspicion, not his commitment) collides with M3. It shouldn't, if it stays a hypothesis.
- **Hoffman:** FD7 and M5 are Hoffman's own conscious-agent claims, seen from the co-author's side. Identify CANetwork with Hoffman's conscious-agent type.
- **Wolfram:** H3 rests on computational irreducibility being an observer problem. Wolfram's observer constant is the natural home for `fobs`.
- **MacIntyre and you:** M7 is the first formal step on the tension between explaining form by principle and tradition-constituted rationality. Your proposal LF1 states it in words.

## Rulings (Tom, Dec 14 2026)

1. **FD1 stays a fixed axiom.** The FEP read as an anthropic principle enters the joint theory as an axiom.
2. **Your resolution goes in both files.** It stays in Fields's file as the optional hypothesis H3, and the same definition goes into your own (Loughran) theory, matched to its observer vocabulary.
3. **Islands keeps the strong form, for now.**

## On the Mini

Check that it builds; that T1 to T6 prove; that M1 to M8 come out as predicted; that broken copies fail; and that it has no name clashes, especially Observable, Sustainable, Viable, Memory and Layered. The types are already prefixed with f (fsys, fenv, fform, fproc, fobs) to avoid clashes. There is no time type, so Nitpick should find its models directly. Do not commit.
