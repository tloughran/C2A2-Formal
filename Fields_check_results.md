# Chris Fields: Isabelle check results (2026-12-14)

Checked on the Mini with Isabelle2026 in one session, following the Rohr and Wright checks. The draft and notes came from a cloud session as an xz tarball (SHA-256 `8a26dda2…7012e9`, verified). It held two files: `Fields_draft.thy` and `Fields_draft_notes.md`. The notes file is unchanged. Nothing was committed or pushed, and `ROOT` was not changed. Scratch sessions are in `Fields_checks/`, with the session list in `ROOT.scratch_build`. To use them, copy that file to `ROOT` in `Fields_checks/`, build with `isabelle build -d .. -d . <session>`, then delete the ROOT. Isabelle's own files under `~/.isabelle/` were the only writes outside `~/C2A2-Formal`.

## Result

- **The draft built clean as written** (exit 0, about 9 s). **T1–T6 all prove** with the drafted methods (`metis` for T1–T4, `blast` for T5–T6). No proof was changed.
- **M1–M8 came out as predicted.** There are 9 Nitpick checks, because M6 is split into M6a and M6b. All 9 are genuine, read from `build_log`, and none is spurious. M1 found a model at card 1. That model is the trivial one, with every predicate false.
- **Probe** (`Fields_checks/probe/`, exit 0): Nitpick found a genuine fuller world at card fsys = 2, fform = 2 and fobs = 2. In it, one system is observable and pursues a goal in a non-uniform environment. That system is also layered and is a conscious-agent network that is not veridical. A second system is built but not viable. H1, H2 and H3 all hold. So the axioms are not satisfied only by the empty world.

## Changes

1. **Renamed to `Fields_Anthropic_FEP.thy` (theory `Fields_Anthropic_FEP`), not `Fields.thy`.** "Fields" is already the name of an Isabelle/HOL theory, `HOL.Fields` (algebraic fields). A session holding `Fields` builds on its own. But any theory that imports it fails with `Duplicate theory name`, because it also gets `HOL.Fields` through Main. The probe hit this. A first fix, `Chris_Fields`, was replaced on Tom's ruling to specify the name beyond the author's name. The descriptor names FD1, the FEP read as an anthropic principle, which is the core axiom fixed by ruling 1. The checks below ran under the earlier names (`Fields`, then `Chris_Fields`); only the theory name differs.
2. Header: "NOT YET CHECKED" is replaced with the check date and the reason for the name.
3. A comment section, "Name matches", is added at the end (see below). No logical content changed: axioms, definitions, theorems and checks are as drafted.

## Broken copies (`Fields_checks/broken/`)

| Copy | Change | What failed (time) |
|---|---|---|
| B1 | FD1 → `Observable s e ⟹ True` | T1, T2, T3 (11 s) |
| B2 | FD2 → `Sustainable s e ⟹ True` | T1 (10 s) |
| B3 | FD6 → `Maintains s e ⟹ True` | T4 (10 s) |

Each change failed exactly the theorems that depend on it, and none hung. These copies were made from the draft before the header and comment edits, so their logical content is the same as the final file.

Not covered: FD4 and FD7 are used by no theorem, so breaking them would fail nothing. FD3 and FD5 were not broken; T3 and T2 rest on them. Change 1 had no broken copy of its own.

## Joint load (`Fields_checks/joint/`)

Exit 0 (100 s). The load holds all 22 `ROOT` theories plus McGilchrist, Fredrickson, Hawkins, Rohr, Wright and `Fields_Anthropic_FEP`. It was rerun after the rename and the H3 change (exit 0, 112 s). The `Fields_Anthropic_FEP` copy there is byte-identical to the repo file. As with Rohr and Wright, each name is stated with its expected type, so a wrong resolution would fail the build. Checked:
- Fields's names: `Observable`, `Sustainable`, `Memory`, `Layered`, `Viable`, `Built`, `Persists`, `Veridical`, `Between`, `Whole`, `ObserverRelativeLunch`, and FD1–FD7 and T1–T6.
- Names they could be mistaken for: Friston's `persists`, Levin's `pursues`, Hoffman's `veridical`, Wolfram's `observer`, and Loughran's `whole`.
- Names other theories own: `understands`, `recognizes`, `knows`, `hwunderstands`, `part` and `active`.

**There are no clashes.** Before the build, a grep found no exact name collision. `Built` appears only in comments in the Wolfram and Kastrup_Time files. Isabelle is case-sensitive, so `Persists` and `persists` (and `Veridical` and `veridical`) are different names. They are false friends, though, so they are noted.

## Name matches (recorded as comments, no bridge lemma)

- **Friston:** `MinimizesVFE` ~ `conforms`. FR1 limits the FEP to things that have a blanket and persist. FD4 limits it to WeaklyCoupled and ManyDOF systems. The "sufficiently complex systems" limit is in the text of Levin.thy's LV1, not in Friston.thy. **As written, Fields and Friston disagree on the FEP's scope.** Also, Friston's `persists` applies to systems, while `Persists` in Fields_Anthropic_FEP applies to forms.
  - *Superseded (Tom, 2026-12-14):* B22–B24 assert one FEP, scope included, and B25 makes FD1 the same principle as FR1. See "One FEP asserted" below.
- **Levin:** Levin.thy has **no free-lunch constant**, so H2 and T5 have nothing to match. `PursuesGoal` ~ `pursues`, but the two index goals differently: by environment in Fields_Anthropic_FEP, by goal in Levin. M3 can sit alongside LV1 only while LV1 stays an unasserted hypothesis.
- **Hoffman:** `CANetwork` ~ `cagent`, and `Veridical` ~ `veridical`.
- **Wolfram:** `fobs` ~ `observer`, and `Whole` ~ `ruliad`. The second is Claude's reading, not in the notes.

## Loughran (Tom's ruling 2, then the person and time ruling)

The pre-edit copy is `_backup_2026-12-14_1640/Loughran_pre_H3.thy`. The first version, on local types `lstand` and `lform`, is kept as `Loughran_H3_lstand.thy` in the same folder.

The new last section is "H3 Observer-relative lunch". It defines `observer_relative_lunch`, now indexed by Loughran's own `person` and `time`:

- `free_at_once :: lform ⇒ bool`: the all-at-once standpoint. It is no person at no time, so it is timeless.
- `free_for` and `agentic_for :: time ⇒ person ⇒ lform ⇒ bool`: the observer is a person, and travelling through means being at a time.
- Definition: `(∀f. free_at_once f) ∧ (∃t p f. ¬ free_for t p f ∧ agentic_for t p f)`.

Fields's `ob ≠ Whole` now holds by type, because no person at a time is the all-at-once standpoint. `lstand` is gone, and `lform` is the only new type. Two Nitpick checks show H3 is consistent with Loughran's axioms and not forced by them. No axiom was added.

**Rebuild:** `isabelle build -D .` exit 0 (86 s), which covers all 22 ROOT theories.

**Divergence, resolved by option B** (Tom: "B per your rec; taking person as subset of system, then system"). A new file, `Fields_Anthropic_FEP_Time.thy`, imports the base file and leaves it untouched, as Hoffman_Time and Kastrup_Time do. Its vocabulary:

- `ftime`, a new type.
- `FPerson :: fsys ⇒ bool`: persons are a subset of systems.
- `FreeForAt` and `AgenticForAt :: ftime ⇒ fsys ⇒ fform ⇒ bool`.

It defines `ObserverRelativeLunchAt`, where the observer is a system at a time, and `ObserverRelativeLunchPersons`, where the observer is also a person. The all-at-once side reuses the base file's `FreeFor Whole`. Theorem `persons_case_gives_systems_case` shows the person version implies the system version.

Checks:
- The file builds (exit 0, 14 s).
- All four Nitpick checks are genuine:
  - MT1: the timed H3 is consistent with the axioms, Islands and LocalSearch.
  - MT2: the axioms do not force it.
  - MT3: the system version does not give the person version.
  - MT4: the timed version can hold without the untimed one.
- Broken copy BT1 (∃ → ∀ in the persons definition) fails the theorem in 7 s.
- The joint load, rerun with this file added, exits 0.

Neither `Fields_Anthropic_FEP_Time.thy` nor `Fields_Anthropic_FEP.thy` is in `ROOT`. The scratch copy in `Fields_checks/cft/` imports `Cf.Fields_Anthropic_FEP`, its session name for the base file; otherwise it is the same as the repo file. No order on `ftime` was added, because H3 needs only a time index. B21 (below) later bridged Loughran's version to the person case.

## B21: Loughran to Fields (Tom, 2026-12-14: "build B21")

A new file, `C2A2_Integration_Fields.thy`, imports `Loughran` and `Fields_Anthropic_FEP_Time`. Neither source file was changed. The bridge is **one-way (Loughran → Fields) and covers persons only**. It adds three maps: `pf :: person ⇒ fsys`, `tf :: time ⇒ ftime` and `lf :: lform ⇒ fform`.

The bridge axioms:
- B21a: `FPerson (pf p)`.
- B21b: if a form is not free for p at t, the same holds for p's system at the matching time and form.
- B21c: if a form is agentic work for p at t, the same holds for p's system at the matching time and form.

`lf` need not be onto, so Loughran's `free_at_once` does not carry over, and `FreeFor Whole` stays Fields's own claim. No order is put on `ftime`. Unlike MacIntyre's B7, there is nothing to match Loughran's `le` against.

Theorem `loughran_lunch_gives_fields_persons_lunch`: Loughran's H3, together with Fields's `∀f. FreeFor Whole f`, gives `ObserverRelativeLunchPersons`. A corollary gives the systems case.

Checks:
- The file builds (exit 0, 13 s). The scratch copy in `Fields_checks/cfi/` imports by session name; otherwise it is the same as the repo file.
- All four Nitpick checks are genuine:
  - **J1, the point of B21:** Loughran's H3, Fields's axioms, H1, H2, the person-case H3 and B21 hold together. This is M7 carried across the bridge.
  - J2: Loughran's free lunch all at once does not give Fields's `FreeFor Whole`.
  - J3: nothing runs back from Fields to Loughran.
  - J4: without Fields's own `FreeFor Whole`, Loughran's H3 does not give Fields's.
- Broken copies: B21b → `True` and B21c → `True` each fail the theorem (11 s and 16 s). B21a was not broken on its own.
- The joint load, rerun with B21 and with each map name pinned to its type, exits 0 (21 s). The names `pf`, `tf` and `lf` were unused before.

Not in `ROOT`, because the Fields files are not in `ROOT`. Bridges now: B1-B9 and B11-B21 (B10 withdrawn). Next free: B22. RULINGS_LEDGER.md was not updated.

## Same-FEP postulate (Tom, 2026-12-14)

A new file, `C2A2_Integration_SameFEP.thy`, imports `C2A2_Integration_Friston` (Levin, Friston, B4-B8) and `Fields_Anthropic_FEP`. **No axiom was added.** The postulate is a set of named hypotheses, stated as definitions, and every result names the parts it needs. There are two bare maps, `ff :: fsys ⇒ sys` and `la :: ag ⇒ fsys`.

- **SF1, same principle:** a Fields system minimizes VFE (variational free energy) in some environment ⟷ its Friston counterpart conforms.
- **SF2, same scope:** a Fields system is weakly coupled in some environment and has many degrees of freedom (DOF) ⟷ its Friston counterpart persists.
- **SF3, one system:** `ff (la a) = fs a`, so the Levin → Fields → Friston route agrees with B4-B6.
- `SameFEP` = SF1 ∧ SF2 ∧ SF3.

Levin has no FEP axiom of his own. His take enters through B4-B5: goal-pursuers persist, so they conform. Fields's FD1, the FEP read as an anthropic principle, is a different statement from FD4, and the postulate does not touch it.

**What follows (all proved):**
- SF2: whatever persists is weakly coupled and has many DOF.
- **SF2 + SF3: every Levin goal-pursuer has many DOF.** This recovers Levin's "sufficiently complex" prose as a theorem.
- SF2 + SF3 + LV1 (not assumed): every agent has many DOF.
- SF1 + SF3: goal-pursuit is VFE-minimizing.
- SF1: Friston's FR5 reaches Fields: a minimizer that can act and expects c acts toward c.
- SF1 + SF2: FR1 and FD4 agree on every Fields system.

**What does not follow (Nitpick, all genuine):**
- N1: the postulate is consistent with Levin, Friston, B4-B8 and Fields, with a goal-pursuer present.
- N2: it does not force LV1.
- N3: observable does not give minimizing, so the anthropic FD1 stays apart from FD4.
- N4: SF1 + SF3 without SF2 gives no complexity, so the complexity results rest on the shared scope alone.
- N5: complex minimizers need not be goal-pursuers.

**Other checks:**
- The file builds (exit 0, 11 s). The scratch copy in `Fields_checks/csf/` imports by session name.
- Broken copy BSF2 (SF2 made one-way, dropping "persists ⟹ complex") fails exactly the two complexity theorems (10 s).
- The joint load, rerun with this file, exits 0 (18 s).
- Not in `ROOT`.

## One FEP asserted: B22-B25 (Tom, 2026-12-14)

Tom: "Assert it as fact. Fields's 'anthropic FEP' is precisely everyone else's FEP." A new file, `C2A2_Integration_FEP.thy`, imports `C2A2_Integration_SameFEP`. The hypothesis file stays unchanged as the record of what each part gives without the axioms; its N3 describes the state before the ruling.

The bridges:
- B22 asserts SF1, B23 asserts SF2, and B24 asserts SF3.
- **B25a:** `(∃e. Observable s e) ⟷ persists (ff s)`.
- **B25b:** `(∃e. Sustainable s e) ⟷ conforms (ff s)`.
- Together, B25 makes Fields's FD1 the same principle as Friston's FR1, which Levin's FEP already runs through (B4-B5).

**What follows (proved):**
- Every Levin goal-pursuer is observable and sustainable in some environment.
- **Every goal-pursuer sits in Fields's interaction window** (T1 reaches Levin).
- With LV1 (not assumed), every agent does.
- **Whatever is observable has many degrees of freedom** and is weakly coupled somewhere.
- Whatever is observable minimizes VFE somewhere (FD1 and FD4 meet).
- Being sustainable somewhere and minimizing somewhere coincide.
- Whatever persists in Friston's sense is in the window.

**What still does not follow (Nitpick, 7 checks, all genuine):**
- K1: everything is jointly consistent with a goal-pursuer present.
- K2: LV1 is still not forced.
- K3: observable in e gives minimizing somewhere, not necessarily in e. This needs card fenv = 2.
- K4: observable agents need not pursue goals.
- K5 and K6: Fields's triviality answer (M3 and M4) survives.
- K7: M8 survives.

**Proof methods:** the first build used `metis` and `blast` on wide fact sets. In broken copies these **hung until the 120 s timeout**, the same problem as in Rohr. Four theorems were rewritten as short stepwise proofs (`simp` and `blast` on two or three facts each). After that, both broken copies fail fast:
- **B25a → True** fails 4 theorems in 10 s.
- **B25b → True** fails 2 theorems in 11 s.

The real file builds in 11 s, and the joint load exits 0 (23 s). Not in `ROOT`. Bridges are now B1-B9 and B11-B25 (B10 withdrawn); the next free number is B26.

## Nested observation: a hypothesis file (Tom, 2026-12-14)

A new file, `C2A2_Nested_Observation.thy`, imports `C2A2_Integration_FEP`. **No axiom was added.** Every hypothesis is a definition labelled with its source; the CRm ones are Tom's, not any thinker's. Hoffman's agents carry no valence in the record, so valence is labelled CRm.

There is one type of observer, `nob`. Contents, `ncon`, are observations-of; icons are contents. Time, `ntime`, is an index only.

**The hypotheses**
- **NO1:** a minimal observer has one content.
- **NO2:** the floor is plural: a minimal observer is never alone.
- **NO3:** valence arises only through interaction.
- **NO4:** above the floor, coupling answers to valence.
- **NO5:** union needs mutual coupling.
- **NO6:** observing changes every observer except the top one.
- **NO7:** the top observer observes all, has every other observer as a part, and is plural.
- **NO8 (open, switchable):** the bond is a third observer.

**The links**
- **NL_Friston:** every Friston thing is an observer; parthood is nesting of blankets; coupling is tracking.
- **NL_Levin:** united partners join the whole's network.
- **NL_Fields:** the Fields and Friston views of an observer agree.

**Proved:**
- Binding needs parts (NO1).
- Lone observers have no valence (NO3).
- The floor has partners (NO2).
- **H3 derived, not added (NO6 and NO7):** free lunch for the top observer, agentic work for every nested observer that observes.
- Union is mutual (NO5).
- **With Friston's FR8:** two lasting observers that couple each way are parts of a lasting observer.
- **With Levin's LV4:** a united whole pursues a goal beyond every part.
- **With B25 and T1:** a lasting observer is observable and in the window.

**Nitpick, all as predicted:**
- C1: NO1–NO8 are consistent, with a union present.
- **C2:** NO1–NO7, the three links, and every axiom of Levin, Friston, Fields and bridges B4–B8 and B22–B25 are consistent together.
- X1: observers can decline.
- X2: within CRm alone, mutual coupling forces no union; the lasting whole comes from FR8.
- X3: H3 needs NO6.
- X4: NO8 is not forced, so it stays open.
- X5: not all observed content has valence.

**Problems found on the way**
1. **The first NL_Levin was wrong**, and Nitpick caught it. It joined each partner into the other's network. Levin's parthood is irreflexive and transitive, so each partner became a part of itself, and C2 had no model. The fix joins the partners into the network of the whole they make, which matches "union transforms" better.
2. **A Nitpick scope limit.** C1 reported "no model" because Nitpick searches an internal type `nob × nob` only up to size 10 by default; with 4 observers it needs 16. C1 now gives that size explicitly. An earlier guess that single-element time was to blame was wrong.
3. **`build_log` came back blank** for a scratch session, as in the Rohr check, so `expect = genuine` was used to read outcomes from the build itself.
4. **Proof methods.** One `blast` hung in a broken copy and was rewritten as a stepwise proof.

**Checks**
- The file builds (exit 0, 15 s).
- Broken copy BNO6 (NO6 loses the top observer's exemption) fails only the H3 theorem, in 15 s.
- Broken copy BNLF (NL_Friston loses "every Friston thing is an observer") fails only the FR8 theorem, in 18 s.
- The joint load, rerun with this file, exits 0 (33 s).
- Not in `ROOT`.

**Not formalized:** valence as graded or with sign; probability; branching time; sustained coupling as a Markov blanket, except through FR8; forces as distinct interaction kinds; the Kastrup fork.

## Not done / left open

- `Fields_Anthropic_FEP.thy` is not in `ROOT`.
- RULINGS_LEDGER.md, the PRS-Formal links map and the accounting doc were not touched.
- The notes' open items remain: Friston scope, Levin free lunch, and integration bridges.

## Into ROOT, and B21 against MacIntyre (2026-12-14, resume session)

**ROOT.** McGilchrist, Fredrickson, Hawkins, Rohr, Wright and the six Fields-day files (`Fields_Anthropic_FEP`, `_Time`, `C2A2_Integration_Fields`, `_SameFEP`, `_FEP`, `C2A2_Nested_Observation`) added at the end of the theory list, on Tom's resume cue. Backup of the old ROOT: `_backup_2026-12-14_resume/`. No `timeout` option was added: the main session has none, so the 300 s the scratch sessions needed is not a cap here. `isabelle build -c -D .` exit 0, 2 min 5 s, 33 theories (log `Fields_checks/build_C2A2_Formal_ROOT11.log`). `build_log` came back blank, as before; instead, all 62 Nitpick calls in the 11 added files carry `expect =`, so exit 0 means each came out as predicted. Fredrickson has no Nitpick calls (proved models plus the ML axiom guard).

**B21 against MacIntyre.** Scratch session `Fields_checks/b21m/` (`B21_MacIntyre_Joint.thy`, imports `C2A2_Integration_MacIntyre` and `C2A2_Integration_Fields`; no axiom). Exit 0, 10 s. All genuine:
- **J-M1:** B2, B3, B7 and B21 hold together with Loughran's H3, Fields's `FreeFor Whole`, and the one-way-superiority instance `C2A2_Integration_MacIntyre` already uses.
- J-M2: the joint does not force Loughran's H3.
- J-M3: B7's order on Loughran time does not reach Fields time (`le t u` does not give `tf t = tf u`). B21 has no order to collide with; it simply does not meet B7.
- Negative control `broken/B21M_neg/` (J-M1 with `\<and> \<not> observer_relative_lunch` added) fails at the Nitpick line, as it should.

## Hoffman Q1 made formal (Tom, 2026-12-14 resume: "Yes, per your recs")

New file `C2A2_Hoffman_Informative.thy`, importing `Hoffman` and `Fields_Anthropic_FEP`. **No axiom.** One new constant, `iform :: hob => fform` (the form of an agent's interface, its fitness strategy). Two definitions:
- **HF1** (link hypothesis): a selection-shaped interface was yielded by some historical process, and its form persists.
- **RulesOut h**: no shaped interface has form h.

**Proved:**
- `shaped_interfaces_are_stable_forms`: LocalSearch (Fields H2) + HF1 give that every shaped interface is a stable form.
- `informative_but_not_veridical`: Islands + LocalSearch + HF1 and two shaped agents with distinct interfaces give: neither agent is veridical (HO5), **and** between their two forms lies a form that no shaped interface has. This is Tom's "only so many fish in the pond": the set of viable interfaces excludes a form, and the exclusion is a fact about the world's stability landscape, while no single interface shows the world as it is.

**Nitpick (all genuine, asserted with `expect`):**
- Q1-M1: everything above is consistent with Hoffman and Fields, with two shaped agents present.
- Q1-M2: without Islands, shaped interfaces can fill every form. The exclusion rests on Islands.
- Q1-M3: HF1 is not forced by either theory. It is the link, named.
- Q1-M4: the excluded form says nothing about agents not shaped by selection.

**Checks:** scratch session `Fields_checks/hfi/` exit 0 (3 s). Broken copies BHF1a (Persists dropped) and BHF1b (historical process dropped) each fail `shaped_interfaces_are_stable_forms`, in 24 s and 10 s. No hang. The names `iform`, `HF1` and `RulesOut` appear in no other theory. **Not in ROOT.**

**Not formalized:** probability (Fitness-Beats-Truth stays yes-or-no, HO5), how much an exclusion tells, and any map from Hoffman's agents to Fields's systems. Whether the probability under FBT rises enough to matter remains open, as recorded in the notes.
