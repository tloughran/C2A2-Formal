# McGilchrist draft: Isabelle check results (2026-12-13)

Checked on physmini02 with Isabelle2026. Nothing committed or pushed (C2A2-Formal is not a git repo). No other thinker's theory was edited, and `ROOT` was not changed: the checks ran in scratch sessions outside it.

## Result

- **The draft builds as-is.** `McGilchrist_draft.thy` (unchanged, original names) built clean, and all five Nitpick checks returned genuine results.
- **The renamed file builds.** `McGilchrist.thy` is the draft with names matched to house style. All 6 theorems proved with the draft's own proof methods, unchanged.
- **M1–M5 all came out as the note predicted:**
  - **M1 (consistency):** genuine model at mgag = 2, mgob = 3.
  - **M2 (AI limit needs MGH1):** genuine countermodel at 2/2. Without the hypothesis, an AI system can understand.
  - **M3 (embodied participation is not enough):** genuine countermodel at 2/2.
  - **M4 (MGH2 not forced):** genuine countermodel at 1/3.
  - **M5 (no LH disclosure forced):** genuine countermodel at 1/2. So the axioms do not say more than McGilchrist does on this point.
  - Some checks printed a "potentially spurious" result before the genuine one. That is the usual pattern.
- **Joint load:** a scratch theory imported all 22 ROOT theories plus `McGilchrist` and built. Every McGilchrist name resolved to McGilchrist's own types. Carroll's `real` and `conscious` and Kastrup's `living` were unaffected, so there is no clash. As a side effect, the full `C2A2_Formal` session rebuilt from clean with exit 0 (77 s).
- **Broken-copy test:** all three copies failed, as they should.
  - **B1:** M3 was turned into a theorem (`understands --> embodied`). It failed with `Unexpected outcome: "none"`, so `expect = genuine` is enforced.
  - **B2:** an axiom contradicting MG4b was added (`MG_BAD: ~ mgvalue x`). M1 and every countermodel check failed with `"none"`, so the inconsistency was caught.
  - **B3:** MG9a was weakened to `--> True`. `the_unattendable_is_unthinkable` failed with `Failed to apply initial proof method`.
  - Gotcha: a first B3 weakened MG7 instead. The `metis` proofs that depend on MG7 then **hung** instead of failing, and the session's `timeout = 300` did not stop them, so I killed my own poly process. This matches the earlier HANDOFF note that timeouts do not stop hung builds. If an axiom used by a `metis` proof is ever loosened, a build may hang rather than fail.

## Extra probes (not in the theory file)

- **M5 as the note words it:** the note says "nobody need **attend** in LH", but the file's M5 tests `disclosed`. A probe tested `∃a x. attends a LH x` and also found a genuine countermodel, so both readings hold.
- **AI and self-reference:** `ai_system a --> self_referring a` has a genuine countermodel. No axiom ties AI systems to self-reference. So T1, T2, T3 and T6 (no value, nothing new, parasitic, no living wholes) are about self-referring systems, **not about AI**. They reach AI only if a further hypothesis says AI systems are self-referring. The note's line on T3, "McGilchrist's reading of AI as a scaled-up left hemisphere", needs that extra premise. I did not add it.
- **T5 is just MG9a turned around** (its contrapositive), so it adds nothing logically.

## Renames (draft → McGilchrist.thy)

House convention: each type name carries a thinker prefix (`hob`, `kob`, `wob`, `aob`). Constants are lowercase snake_case, with a thinker prefix only where a name would collide. Axioms use `-->` (HOL implication). Theorems get descriptive names. The consistency check is `lemma True nitpick[satisfy, ...]`. The `m` prefix belongs to MacIntyre (`mtrad`, `mperson`, `mtime`), so McGilchrist gets `mg`.

| Draft | Renamed | Why |
|---|---|---|
| theory `McGilchrist_draft` | `McGilchrist` (new file; the draft is kept) | matches `Arkani_Hamed`, `Wolfram` |
| `agent`, `item` | `mgag`, `mgob` | thinker-prefixed types; `agent` is common in the integration files |
| `mode = RH \| LH` | `mgmode = RH \| LH` | prefixed type; constructors are unique |
| `Attends`, `Disclosed`, `Represents` | `attends`, `disclosed`, `represents` | lowercase, no clash |
| `Value` | `mgvalue` | `value` is an Isabelle command keyword |
| `Real` | `mgreal` | Carroll has `real` |
| `Living` | `living_whole` | Kastrup has `living` (a metabolising organism), a different sense |
| `Novel`, `SelfReferring`, `CanAttend`, `AISystem`, `PhaseOf` | `novel_to`, `self_referring`, `can_attend`, `ai_system`, `phase_of` | snake_case |
| `Embodied`, `Participates`, `Understands`, `Thinkable`, `Material` | lowercase | no clash |
| `Consciousness` | `consciousness` | means "x is consciousness"; Carroll, Hoffman and Kastrup have `conscious`/`hconscious`/`kconscious` for "x is conscious" |
| `AIDisembodied`, `MatterPhase` | `ai_disembodied`, `matter_phase` | snake_case |
| labels H1, H2 | MGH1, MGH2 | H1–H4 are already Hoffman's named assumptions |
| `T1_no_value_for_self_referring` … `T6_…` | `no_value_for_the_self_referring`, `nothing_new_for_the_self_referring`, `the_self_referring_live_on_others_attention`, `ai_does_not_understand_given_MGH1`, `the_unattendable_is_unthinkable`, `no_living_whole_for_the_self_referring` | T1–T4 are already named assumptions (Kastrup_Time) |
| axioms MG1–MG9b | unchanged | MG is unused |
| `⟹` in axioms and theorems | `⟶` | house style; same content |

Card sizes and proof methods are unchanged. PRS ids stay in comments. The PRS-Formal links map was **not** updated.

## Not done (needs Tom)

- The four rulings at the end of `McGilchrist_draft_notes.md` are untouched.
- The file has not been added to `ROOT`, and no integration theory or bridges were built.
- The links map and the accounting doc have not been updated.
- One possible new question: whether AI systems are self-referring systems. Without that link, T1–T3 and T6 do not reach AI.

## Files

- `McGilchrist_draft.thy`, `McGilchrist_draft_notes.md`: unpacked, unchanged.
- `McGilchrist.thy`: the renamed, checked theory.
- `McGilchrist_checks/`: the probe, joint-load and broken-copy theories, plus `ROOT.scratch_build`, the scratch session file used to build them. It is named so it won't be picked up as a `ROOT`.
