# Levin: second-pass triage (2026-12-15)

Inputs: reading list section "Levin (137 unlinked)"; `wiki/traditions/levin/prs_triplets.md` (all 137 listed triplets read in full, every field); `Levin.thy`; `C2A2_Integration.thy`; map sections `@levin` and `@bridges`; `prs-formal-links/findings.md` (Levin rows); `HANDOFF.md` (grep for Levin / LV); `RULINGS_LEDGER.md`. Levin has no per-thinker notes file, and `Levin.thy` has no "Not formalized" list, so no triplet could be classed X. Nothing was edited outside this folder. Isabelle was not run.

TSV rows: **137**. Listed triplets: **137**. Order matches the list. `merge_triage.py levin` (check mode): `ERRORS 0`, 11 links.

## Counts by class

| Class | Count | PRS |
|---|---|---|
| C | 4 | 28, 65, 69, 157 |
| Q | 7 | 48, 70, 82, 118, 128, 151, 184 |
| T | 0 | |
| A | 10 | A1: 16, 34, 75, 99, 152, 175, 176. A2: 21, 29, 173 |
| X | 0 | |
| O | 116 | the rest |

The O count is high because the file is mostly wet-lab results, methods, instruments, AI and medical applications, and the program describing itself (2026 preprints, talks, blog posts). That matches the first pass's finding that about a quarter of Levin's file is touched.

## Theorem candidates (T)

None. Every triplet I read that bears on what the current axioms already say is either already one of the theorems (`whole_exceeds_part`, `service_beyond_cone`, `nested_service`, `defection`) or pulls against an axiom (see "Possibly mis-stated").

## Axiom candidates (A)

### A1. Platonic space, ingression and free competence (CALL)

Triplets: 16, 34, 152, 175, 176 (the space and ingression); 75, 99 (free competence, the evidence Levin offers for it). Related but classed elsewhere: 79, 86, 121-123, 145 (O, dialogue records, a chapter list, or a calibration note); 98 (O, the "free gift from mathematics", already the open ledger item "Levin free lunch"); 118 (Q reach_le); 165 (O, but it decides how A1 should enter; see below).

**Plain words.** Patterns, goals among them, exist independently of any body. A body is an interface (a "thin client") through which patterns ingress. So some agents pursue goals that nothing in their making supplied: not design, not evolution, not training (bubble sort's "side quests"; xenobots and anthrobots with competencies never selected for).

**The minimal form.** The part a theory with no substrate can actually state is the free-competence claim. The theory already has goals as a type of their own, independent of agents, so "patterns exist" costs nothing. What is new is that pursuit can outrun provenance:

```
consts supplied :: "ag => goal => bool"
  (* design, evolution or training supplied a's pursuit of g *)
A1: "EX a g. pursues a g & ~ supplied a g"
```

An optional stronger form adds the ingression relation explicitly:

```
consts ingresses :: "goal => ag => bool"
A1': "pursues a g & ~ supplied a g --> ingresses g a"
```

New constants: `supplied` (and `ingresses` only if A1' is wanted). Interacts with LV2, since an ingressed goal must still lie within the cone. That fits 118: what an agent can reach varies, the contents do not.

**CALL.** Should the Platonic hypothesis enter at all, and as an axiom or as a named, optional hypothesis like LV1? It forces a reading (non-physical causation). It collides with Carroll (CA5 closure, B16, E1/E2) and probably with Wolfram (W6) and Kastrup. And Levin himself (PRS-165) says it is "a distinct hypothesis" that the operational study of goals "does not require". My recommendation is a named hypothesis, not an axiom. Note too that `supplied` is a free-lunch constant, so this overlaps the open ledger item "Levin free lunch" (Fields H2/T5). I have not raised that item again; deciding A1 would settle it.

The consciousness half of 152 ("consciousness is the view from the Platonic space") is out of scope, because Levin.thy has no consciousness constant. The same goes for 43, 44, 148 and 151.

### A2. Thoughts are thinkers (CALL)

Triplets: 21, 29, 173. Related applications, classed O: 56, 101 (clinical).

**Plain words.** Cognitive content and cognitive agents are the two ends of one continuum. Some content that an agent holds or uses (a bioelectric pattern, a memory, an idea) is itself a low-grade agent pursuing its own goals. Whether a thing counts as a pattern or as an agent depends on the scale of whoever is looking (173).

**Rough HOL.**

```
consts content :: "ag => ag => bool"    (* c is content held or used by a *)
A2: "EX a c. content c a & (EX g. pursues c g)"
```

New constant: `content`. Because `ag` mentions no substrate, an idea can already be an `ag`. What is new is the holding relation and the claim that it is sometimes inhabited.

**CALL.** Should content-as-agent be admitted (a change of scope), and if so, is `content` a kind of `part`? If it is, LV4a, LV5 and LV6 apply to ideas, and "defecting thoughts" follow, which is in effect PRS-56 and PRS-101. A2 also leans on LV1 ("low-grade" agents) and on the open "spectrum partial or linear" ruling. And it would collide with Kastrup (alters and complexes, KA3) and with Hoffman's traces.

## C/Q links I was unsure of

- **28, 157 C type.** Both state substrate-free agency outright (an algorithm; cells and tissues, not brains only). They could equally be O as examples. I chose C because each Solution states the principle, not just the case.
- **65 C LV1.** "Cognition all the way down" matches LV1, which the theory holds as a hypothesis, not an axiom. That fits Levin's hedging. If a row should only compress an asserted axiom, make it Q.
- **69 C LV4.** An in-silico existence proof (NCA repair with no central planner). It could be O as a model result.
- **82 Q type.** "Continuity is carried by pattern, not substrate". The substrate silence encodes this, but the claim is about turnover over time, and Levin.thy has no time (the "time in Levin" item is parked). It could be O (application: embodiment, longevity).
- **118, 151 Q reach_le.** 118 fits the cone order: reach varies by agent, contents do not. 151 ("how much and what kind, not whether") favours the partial order, because kinds can be incomparable. That runs against findings.md's reading of PRS-13/73/172, which favour one line. This is evidence for the open ledger point. It is not a new ruling.
- **48 Q LV4.** Aging as a coupled collective's set point decaying. One could argue this is O (a theory of aging). I kept Q because it names a way a coupled collective stops pursuing its goal that LV4 forbids, since LV4 has no time.
- **116 O.** This is Loughran's recasting, applied to virtue ethics. Its own caveat (a stored setpoint lies inside the collective's light cone) is plain LV2, so it could be a weak C LV2.

## Possibly mis-stated (with PRS ids)

1. **LV4 makes coupling sufficient.** PRS-70 gives necessary conditions on the topology of the interaction graph for any collective order to exist. PRS-128 has invasive tumours re-expressing connexins, so the cells are coupled and still pursue a non-body goal. Both add to PRS-129, which is already in ledger section 4, item 1. PRS-135 (connectivity alone suffices for pattern) leans the other way, but it is about pattern, not goals.
2. **LV6 knows only one way to fail (decoupling).** PRS-184 separates goal-scale disorders (defection, which LV6 covers) from goal-content disorders (a wrong set point, which it cannot express). PRS-128 and PRS-48 (aging as set-point decay in a still-coupled collective) are further cases. Together with PRS-129, that is three or four triplets now asking for a second failure mode.
3. **LV4 is timeless.** PRS-48 and PRS-51 describe a coupled collective's goal-directedness degrading over time, with no decoupling. This cannot be stated until Levin has time (parked).
4. **Typing of goal and ag.** If A2 is taken (173: "pattern or agent depends on the observer's scale"), the strict separation of `goal` (patterns, targets) from `ag` becomes a modelling choice that needs defending, not a neutral one. That is not a mis-statement yet, only a pressure point.

## Note on budget

The user's CLAUDE.md caps a task at 4,000 tokens. This triage needed the full read the brief requires (about 135 KB of triplet text), so it went well over that cap. I am flagging the overrun here rather than leaving it silent.
