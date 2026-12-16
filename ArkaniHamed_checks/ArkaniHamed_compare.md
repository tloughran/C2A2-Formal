# Arkani-Hamed: cloud draft vs built theory (2026-12-14)

**Arkani-Hamed is already built.** `~/C2A2-Formal/Arkani_Hamed.thy` (v0.4, built 2026-12-11 13:55, HANDOFF "UPDATE 2026-12-11 14:05") is in `ROOT` along with `C2A2_Integration_Arkani_Hamed.thy`. So, as instructed, the draft was **not** built into the house file. Nothing was replaced, renamed, or added to ROOT or HANDOFF. Only steps 1 and 2 ran on the draft, in scratch (`ArkaniHamed_checks/`).

The draft (`ArkaniHamed_draft.thy` + notes) looks like it was written without knowledge of the built file. Its header calls Arkani-Hamed the "13th of the 15" thinkers. HANDOFF has him as the 10th built, and lists Rohr as 13/15. This is one more ordinal mismatch, on top of the ones already noted at 2026-12-14. It has not been relabelled.

## Step 1: build (scratch session `Ah_Draft`, timeout 300 s)

- `isabelle build -d . Ah_Draft`: **exit 0**, about 11 s (`build_draft.log`). The draft parses as written. There is no `o`-style reserved-name problem.
- T1–T5 all prove with the draft's own methods (`metis`, `blast`). No method needed replacing, and none hung.
- The session list is in `ROOT.scratch_build`. It was copied to `ROOT` for each build and deleted afterwards, as for Hawkins.

## Step 2: model checks (read from `isabelle build_log Ah_Draft`)

| Check | Predicted | Got (cards: feature, desc, geom, process) |
|---|---|---|
| M1 consistent | model | genuine (3, 2, 1, 1), empty assignment |
| M2 H1 not forced | countermodel | genuine (3, 1, 1, 1), empty assignment |
| M3 H2 not forced | countermodel | genuine (3, 1, 1, 1) |
| M4 H3 not forced | countermodel | genuine (3, 1, 1, 1) |
| M5 duality allowed under H1 | countermodel | genuine (3, 2, 1, 1): d1 geometric and complete, d2 spacetime and complete |
| M6 nothing forced fundamental | countermodel | genuine (3, 1, 1, 1), empty assignment |

All six come out as their comments predict. None is spurious.

**Weak spots.**
- M1 is witnessed by a near-empty model: no complete description and nothing in scope. M5's model is the real evidence that H1 is consistent with the axioms.
- The draft never says that Locality, Unitarity and Spacetime are different. A probe (P3) shows they can all be the same element. T1–T4 do not need them to differ, but the reading "three distinct features" is not enforced.
- Probe (`probe/Ah_Draft_Probe.thy`, exit 0, `build_probe.log`) found genuine models of two stronger claims:
  - P1: H1, three distinct features, a complete spacetime description, and an in-scope process.
  - P2: H1 with something fundamental.

## Comparison: what each covers

| Topic | Built `Arkani_Hamed.thy` | Draft | Relation |
|---|---|---|---|
| Spacetime not fundamental | AH2 (every spatiotemporal item is derived) + AH6. **Asserted outright**: `spacetime_is_not_fundamental` | T3, **only under optional H1** (GeomComplete) | **Conflict of strength.** The built file carries the thesis as an axiom; the draft keeps it conditional. Same open question: HANDOFF "AH2: carry the program's thesis as an axiom?" and draft ruling 1. |
| Locality and unitarity are outputs | AH4 (standard inputs derived) | AH3 + AH4 (geometric description neither presupposes them nor fails to entail them), T1, T2, T4 under H1 | Same idea. The draft is more articulated and conditional. |
| Observables from geometry | AH3, unrestricted | AH1, restricted to `InScope` | The draft is weaker and more cautious. It matches the built file's own "Limitation" note. |
| Test for "fundamental" | AH6: derived ⇒ not fundamental | AH2: fundamental ⇒ presupposed by every complete description | **Different tests.** Each is a defensible reading. Draft ruling 4 asks which one. |
| Derivation only from geometries | AH1 | none | Gap in the draft |
| Geometries lie outside spacetime | AH5, theorem `spacetime_comes_from_outside_spacetime` | none | Gap in the draft |
| Nothing derived varies with the onlooker (FINDING-061) | AH7, two theorems; **both integration collisions rest on it** | none | **Gap in the draft.** The draft could not stand in for the built file under `C2A2_Integration_Arkani_Hamed`. |
| Beauty / evidence | AH8 (inevitable ⇒ candidate), AH9 (warranted ⇒ fits data); countermodel: inevitable does not entail warranted | H3 `BeautyEvidence` (inevitable ⇒ credible), optional | **Tension.** Asserted, H3 would lean toward PRS-04 against the built file's PRS-27 reading. It is the same open AH9 question in HANDOFF. |
| Hoffman link | A8 `geometries_are_agents` + `physics_from_consciousness`, in the integration file | H2 `AgentDerived` + T5, inside the thinker file | Same bridge. The built file keeps it out of the thinker file, which is better placement. |
| Spacetime brings locality; spacetime description presupposes spacetime | none | AH5, AH6 | **New in the draft** |
| Emergence (complete description yields f, f not fundamental) | none (no `Emergent`) | `Emergent` definition, T4 | **New in the draft** |
| Duality: complete spacetime and geometric descriptions coexist | none | M5 | **New in the draft.** It is worth keeping as a point. |
| Other things derived, nothing forced fundamental | countermodels | M6 | Covered by both |

## Names, if any of the draft were ever merged

- Axiom names AH1–AH6 are reused with **different content** from the built AH1–AH9. They would need new names, for example AH10 and up.
- The draft's **type** `geom` would sit beside the built **constant** `geom`. These are separate namespaces, so there is no error, but it is confusing.
- The house style is not followed: bare T1–T5 prefixes, H1–H3 labels and CamelCase constants.
- No clash with any other built theory. A word search found `Locality`, `Spacetime`, `feature` and `emergent` only in comments elsewhere.

## What could be worth carrying over (Tom's call, nothing done)

Three things in the draft add something the built file lacks:
1. the description layer (presupposes vs entails) that gives "emergent" a definition;
2. the derived step that spacetime brings locality (draft AH5);
3. the duality point (M5).

The built file covers more: geometries outside spacetime, FINDING-061 and onlooker-independence, and the data-disposes rule.

The rulings stay open for Tom:
- the draft's notes 1–4;
- the AH2, AH7 and AH9 questions in HANDOFF.
