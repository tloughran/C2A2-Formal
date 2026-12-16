# McGilchrist: first-draft formal account (10th of 15)

*Drafted 2026-12-13 in a cloud session from his C2A2 wiki page and all 100 of his PRS triplets. **Isabelle has not checked any of it.** This session has no Isabelle and couldn't reach the Mini, so the names in the theory file are its own. They need matching to the shared vocabulary in `~/C2A2-Formal` before the file joins the joint theory.*

Theory file: `McGilchrist_draft.thy`, saved next to this note.

## The account in plain words

McGilchrist holds that there are two ways of attending: the right hemisphere attends to the living whole in its context, and the left hemisphere re-presents known parts so they can be used. Both hemispheres take part in everything. What differs is which one leads, so the draft records the leading mode of each act of attention.

**Axioms (9):**
- **MG1:** Nothing is disclosed to anyone except through attention.
- **MG2 (primacy):** Every re-presentation is of something that the right hemisphere first disclosed to someone. The left hemisphere's work is parasitic on that disclosure.
- **MG3:** Living wholes show up only under right-hemisphere attention.
- **MG4 (value realism):** Value, meaning the good, the beautiful and the true, is real and part of the world, not derived from it.
- **MG5:** Value is disclosed only under right-hemisphere attention. Making it explicit takes it out of its context and loses it.
- **MG6:** What is genuinely new is disclosed only under right-hemisphere attention. Method is bookkeeping, not the engine of discovery.
- **MG7:** A self-referring system attends only in the left-hemisphere mode, to its own re-presentations.
- **MG8:** Understanding needs embodied participation.
- **MG9 (freedom as attention):** What a person cannot attend to, they cannot think. Attending to something shows that they can attend to it.

**Optional hypotheses (premises, not axioms):**
- **H1:** AI systems are not embodied. McGilchrist calls the AI limit structural, but C2A2's working hypothesis allows agents to become members. So H1 is kept optional, as Levin's LV1 was.
- **H2:** Matter is a phase of consciousness, and consciousness is the primitive. It's optional because his wiki records him both calling himself a panpsychist and setting his view apart from panpsychism (open question 9).

**Theorems (6):**
- **T1:** No value is ever disclosed to a self-referring system.
- **T2:** Nothing new is disclosed to a self-referring system.
- **T3:** A self-referring system re-presents only what someone else first disclosed. It is parasitic on other people's attention, which is McGilchrist's reading of AI as a scaled-up left hemisphere.
- **T4:** Given H1, no AI system understands anything.
- **T5:** What cannot be attended to is not thinkable.
- **T6:** Living wholes are hidden from a self-referring system.

**Model checks to run (5), with domain sizes set by hand:**
- **M1:** The axioms are consistent. Expect a model.
- **M2:** The AI limit doesn't follow without H1. Expect a countermodel.
- **M3:** Embodied participation is necessary for understanding but not enough for it. Expect a countermodel.
- **M4:** The axioms don't force H2. Expect a countermodel.
- **M5:** The axioms don't force anyone to attend in the left-hemisphere mode. Expect a countermodel. If Nitpick finds none, the axioms say more than McGilchrist does.

The broken-copy test still has to be run, as for the other thinkers.

## What the logic leaves out

- **Paradox as depth (PRS-08):** classical logic can't hold a true contradiction. His "coincidence of opposites" might be modelled as a relation between levels, but this draft doesn't try.
- **Synthesis as "union at a higher level" (PRS-07, PRS-84):** a third thing beyond the parts. Only MG3 touches it, through living wholes.
- **Purpose without determinism (PRS-59, PRS-95):** outcomes drawn by lures rather than fixed. This could use the branching time from your wager theory.
- **Valence:** the recoil and the promise belong in the narrative, as you said on Dec 11.

## Candidate bridges (in prose, to be stated against the built theories)

- **Hoffman:** icons are left-hemisphere re-presentations. Hoffman's second, non-icon kind of access, from the Dec 10 revision, would then be right-hemisphere disclosure (PRS-56). This looks like the strongest bridge.
- **Friston:** the two modes as two patterns of precision-weighting, one trusting the prior model and one trusting the incoming context (PRS-05, open question 6).
- **Levin:** right-hemisphere wholes beside Levin's collective intelligence, where cells make a whole that no single cell contains (PRS-84).
- **Kastrup:** H2 beside Kastrup's idealism, together with the panpsychism question.
- **Wolfram:** computation describes reality without exhausting it (PRS-67). Open question 17 asks whether that is a real disagreement or only one of emphasis.
- **Stump:** suffering as a condition of a fulfilled life (PRS-63) beside her "a suffering can serve union" (open question 16).
- **MacIntyre:** education as formation into belonging, not the passing on of information (PRS-60, PRS-91), beside practices and mature membership.
- **Loughran:** freedom moves from "could I have done otherwise" to "what am I able to attend to" (PRS-64). That reads as friendly to your compatibilism.

## Rulings needed from you

1. Should H1, that AI is not embodied, stay optional, or does McGilchrist's own "structural" wording make it an axiom of his theory? This bears on FLAG-026, the comparison of stances on AI membership.
2. Should H2, matter as a phase of consciousness, stay optional while the panpsychism question is open?
3. Is "the leading mode" the right reading of the hemispheres, or should the modes be graded, as with your no-threshold ruling on agency?
4. Is it right to leave paradox out of the logic and carry it in the narrative?

## On the Mini

In a session on the formal thread, ask Claude to read this note and `McGilchrist_draft.thy` together with `HANDOFF.md`. Claude should then rename the constants to the shared vocabulary, build the file, run M1 to M5 and the broken-copy test, and state the bridges against the built theories.
