# C2A2 Formal Accounting: handoff (2026-12-09)

## Goal
Give each of C2A2's 15 thinkers a machine-checkable account of first principles
(Isabelle/HOL, LogiKEy style), plus integration theories whose bridge hypotheses
are explicit axioms. Tom reviews the plain-language accounting, not the code.

## Where things are
- Accounting doc (review surface): https://claude.ai/artifact/AcJozfPGD61sLoDoLA6kjG
- Theory files: `~/C2A2-Formal/` on the Project Mini (physmini02)
  - `Levin.thy`, `Loughran.thy`, `C2A2_Integration.thy` (Levin + Loughran)
  - `MacIntyre.thy`, `C2A2_Integration_MacIntyre.thy` (loads all three)
  - `ROOT` (session `C2A2_Formal`)
- Isabelle2026 at `/Applications/Isabelle2026.app` (Tom approved it past Gatekeeper)
- Check everything: `/Applications/Isabelle2026.app/bin/isabelle build -D ~/C2A2-Formal`
  (about 30 s; exit 0 as of this handoff)
- Read model-finder output after a build:
  `isabelle build_log -v -U -T C2A2_Formal.<Theory> C2A2_Formal`

## Verified
- Levin, Loughran, Levin+Loughran: all proofs pass; every Nitpick check returns
  the expected genuine model or countermodel. A deliberately broken copy failed.
- MacIntyre alone: proofs and Nitpick checks pass.
- MacIntyre integration: the three theorems prove.

## NOT verified (the open problem)
In `C2A2_Integration_MacIntyre.thy`, two Nitpick checks are marked UNRESOLVED and
have no `expect`: joint consistency of all three thinkers with bridges B1-B3, and
the countermodel to "better implies superior". So results in that file hold only
if the joint axioms are consistent.

What is known about the failure:
- With MacIntyre AND Levin+Loughran loaded, Nitpick warns "trivially
  unsatisfiable for the given scopes or outside the supported fragment" and
  returns only "potentially spurious" results, even for `EX p A B. dual p A B`,
  which is genuine when MacIntyre is not imported.
- With default cardinalities the same checks hang; Nitpick's `timeout` did not
  stop them, and hung builds had to be killed (only our own `poly` processes).
- Not yet tested: whether `card = 2` alone (without MacIntyre) causes it; which
  MacIntyre axiom, if any, triggers it; whether the cause is the number of types
  (8) and Nitpick's monotonicity handling.

Suggested next moves, cheapest first:
1. In a scratch copy, import only `C2A2_Integration` and run the dual check with
   `card = 2`; then add MacIntyre axioms one at a time.
2. Try per-type cardinalities, or Nitpick options `mono`, `box = false`.
3. If Nitpick stays unusable at this size, prove consistency by exhibiting a
   model (locale interpretation), which scales to 15 thinkers better anyway.
4. Ask sledgehammer for `False` from the joint axioms as a sanity check.

## Decisions and conventions so far
- One standalone theory per thinker (`imports Main`, own types); integration
  theories add bridge functions and bridge axioms (B1, B2, B3).
- Every Nitpick check carries `expect = genuine`, so a build fails if an
  expected model or countermodel is not found.
- Plain classical HOL only; no modal, deontic or defeasible logic yet.
- Order was Claude's default (MacIntyre third); Tom has not set the roster order.

## Waiting on Tom
- Corrections to the Loughran axioms; the five questions at the end of the doc.
- Review of bridges B2 and B3 (B3 is the strong one).
- The list of 15 thinkers and the order to take them in.

## Housekeeping
- Scratch diagnostics on the Mini: `/tmp/c2a2_diag_scratch_*` (safe to delete).
- Download archive still at `~/Applications/_isabelle_dl/` (1.4 GB, safe to delete).

## UPDATE 2026-12-09, later the same day: open problem RESOLVED
- Cause: Nitpick's scope handling. Uniform or oversized scopes (e.g. `card = 2`
  for every type) give only "potentially spurious" results even for the
  two-thinker theories; the genuine models are at minimal, non-uniform scopes
  (e.g. person = 1, doctrine = 1). With 8 types, Nitpick's own scope search does
  not reach such a scope in useful time, hence the hangs.
- Fix: per-type cardinalities in `C2A2_Integration_MacIntyre.thy`
  (`card person = 1, card trad = 2, card doctrine = 1, card ag = 2, card goal = 2,
  card mtrad = 2, card mperson = 1, card problem = 1`), `expect = genuine`
  restored. Build exit 0; genuine model and genuine counterexample confirmed in
  `build_log`. The "NOT verified" section above no longer applies.
- Still not understood: WHY oversized scopes are reported as potentially
  spurious. Convention from here on: work out the minimal model by hand and
  give Nitpick explicit per-type cards in every integration theory.
- Tom answered the five questions; answers and the resulting changes are in the
  last section of the accounting doc. Pending edits, none made yet:
  1. Make `better` group-relative (better for p / better for us).
  2. Add a time index to `prefers`, `holds`, `tenable` (LO4 is temporal).
  3. Demote LV1 from axiom to optional hypothesis (no proof uses it).
  4. Next Loughran thesis: provisional judgment; dignity (Full Theory of
     Self-Esteem papers) added to the list after compatibilism.

## UPDATE 2026-12-09 17:21: Tom's ruling on the bridges
- B2 and B3 are both correct as bridges.
- B3 admits the same temporal distinction that modifies LO4, "or roughly the
  same" (Tom's words). So pending edit 2 (time index on `prefers`, `holds`,
  `tenable`) extends to B3: its `prefers` conclusion is time-indexed. The exact
  form is not yet worked out and should be shown to Tom in the accounting doc.
- "Review of bridges B2 and B3" is no longer waiting on Tom.
- Build rechecked 17:20: exit 0 (2 s, so served from Isabelle's cache of the
  unchanged files, not a fresh proof run).

## UPDATE 2026-12-09 evening: v0.1 built (session 017aNtf7CDB8QYQ3YKqnZUwD)
All pending edits are made. v0 files are kept in `_backup_v0_2026-12-09/`.
- `Loughran.thy`: new type `time` (no ordering). `prefers`, `holds`, `tenable`
  take a time. Absolute `better` is gone; `better_us G t A B` is the verdict of
  a named group G at t; `split` and `converge` take G and t. New sections on
  perceiver-relativity and on provisional judgment (no new axiom: no link
  between times, shown by Nitpick countermodels).
- `Levin.thy`: LV1 removed from the axioms; shown consistent and not derivable.
- `MacIntyre.thy`: new type `mtime`; `faces`, `solves`, `explains`,
  `acknowledges`, `crisis`, `superior` take a stage. Claude's choice, not yet
  ruled on by Tom; needed so B3 can be temporal.
- `C2A2_Integration_MacIntyre.thy`: new bridge function `tt :: time => mtime`;
  B3 is as of a time.
- EVERY Nitpick call in Loughran, MacIntyre and both integration theories now
  has explicit per-type cards. With automatic scopes the first v0.1 build hung
  (killed after about 3 minutes). With explicit cards the build takes 9 s.
- Verified: `isabelle build -D ~/C2A2-Formal` exit 0. Negative control: a
  scratch copy with one countermodel check turned into a tautology failed with
  `Unexpected outcome: "none"`, so `expect = genuine` is enforced.
- Accounting doc: a new last section, "Version 0.1", states the changes, the
  results, and four choices Tom has not ruled on (MacIntyre time index; mature
  not time-indexed; time unordered; provisional judgment adds no axiom). The
  older tables in the doc still describe v0 and were not rewritten.
- Roster (from `wiki/whos_who.json`): Levin, Friston, Hoffman, Hawkins,
  McGilchrist, Fredrickson, Stump, Carroll, Arkani-Hamed, Wolfram, Kastrup,
  MacIntyre, Rohr, Wright, Loughran. Order is Claude's to choose (Tom,
  2026-12-09). Proposed next: Friston, Stump, Carroll.
- Note: Isabelle's GUI was open on the Mini during this session (its own
  `poly` processes, PIDs 11152 and 11166 at the time, were left alone).

RESUME CUE: "Resume C2A2 Formal: next thinker (Friston)."
Next increment: `Friston.thy` standalone, then an integration theory with
bridges to Levin (shared free energy principle; LV1 as hypothesis). Work out
each minimal model by hand and give Nitpick explicit cards.
Parked: rewrite the doc's v0 tables to v0.1; ordered time for provisional
judgment; compatibilism; dignity; why oversized Nitpick scopes read as
"potentially spurious".

## UPDATE 2026-12-09 18:15: Tom's rulings on v0.1
- Wording of `better_us`: "the verdict of a named group at a hypothetical
  fully-informed time: when some members are dually mature, and every dually
  mature member prefers A." Comment in `Loughran.thy` and the doc row updated.
  The definition itself is unchanged: it already gives no verdict unless some
  member is dually mature. It does NOT say what members would prefer if they
  became dually mature (that needs a counterfactual, which plain HOL lacks).
- MacIntyre time index: stands ("absolutely").
- `mature` not time-indexed: agreed.
- Provisional judgment adds no axiom: agreed, tentatively ("I think").
- Time unordered: Tom did not follow the point; explained in chat. OPEN
  question to Tom: does provisional judgment include direction (a later,
  better-informed judgment supersedes an earlier one)? If yes, add an
  earlier-than relation on `time`.

## UPDATE 2026-12-09 18:20: two rulings to implement FIRST next session
Tom ruled both, then moved to a new session. Neither is implemented yet.
The build is green at v0.1 (exit 0, 18:16) with none of this in it.

1. COUNTERFACTUAL reading of `better_us` is REQUIRED. Tom: "We need the
   stronger reading to cover the counterfactual. Otherwise, in what sense a
   wager?" So "better for us" must say what the group's members WOULD prefer
   were they dually mature, not only what the dually mature now prefer. The
   claim is a wager about a not-yet-actual fully-informed state.
   - Plain HOL has no counterfactual. Options to weigh, then show Tom the
     choice in plain language before building on it:
     a. LogiKEy-style shallow embedding of a modal or conditional logic
        (worlds as a type; "would" as truth at the relevant accessible worlds).
     b. A lighter device: a type of scenarios/formations, with `mature` and
        `prefers` relative to a scenario, and better_us quantifying over the
        fully-informed scenarios reachable from the actual one.
   - This probably means `mature` gets an index after all (scenario and/or
     time), which revises the "mature is not time-indexed" ruling. Flag that
     to Tom rather than changing it silently.
   - Keep the word "wager" visible in the doc: the verdict is asserted now and
     tested by what happens when members do become dually mature.

2. TIME IS ORDERED. Tom: "Direction in time matters, because information
   aggregates with time. So add the order and a current judgment notion."
   - Add an earlier-than relation on `time` (at least a preorder; decide
     linear or branching and say which).
   - Encode "information aggregates": e.g. maturity and historical awareness
     persist forward in time (monotone), if `mature` becomes time-indexed.
   - Define a current judgment: the verdict at the latest time, or the verdict
     that no later time overturns. A later, better-informed judgment
     supersedes an earlier one.
   - 1 and 2 interact: a wager made at t about a fully-informed later time.
     Design them together.
   - The same question arises for `mtime` in MacIntyre.thy and the bridge
     `tt` (should it preserve order?). Not ruled on.

After those: update the accounting doc's Version 0.1 section (new rows; the
"time has no order" bullet is now decided), then Friston.

RESUME CUE (replaces the earlier one):
"Resume C2A2 Formal: counterfactual better and ordered time, then Friston."


## UPDATE 2026-12-09 18:45: Friston built (session 017aNtf5H938TiBckiHdEPnN)
Tom resumed with "next thinker (Friston)". Friston is independent of the two
18:20 rulings, so it was built first; the rulings are STILL NOT implemented.
- New: `Friston.thy` (types `sys`, `st`; axioms FR1-FR8; 5 theorems; 9 Nitpick
  checks) and `C2A2_Integration_Friston.thy` (imports Levin + Friston; bridge
  functions `fs :: ag => sys`, `gs :: goal => st`; bridges B4-B6; 3 theorems;
  5 Nitpick checks). Both added to `ROOT`.
- Verified: `isabelle build -D .` exit 0 (12 s). build_log counts match the
  source: Friston 4 models + 5 counterexamples, integration 2 + 3, zero
  "spurious". No fresh negative control was run this session (the v0.1 one
  stands).
- Gotcha: inside one `axiomatization`, a free variable name has ONE type across
  all the axioms. `c` as a state in FR4 and as a system in FR7b clashed; FR7 now
  uses x y z.
- Naming: Friston's parthood is `subsys`, so it does not collide with Levin's
  `part` when both are imported.
- Design notes: FEP is in the "as if" register (PRS-42). `conforms` (describable
  as minimising free energy) and `infers` (literally infers) are separate;
  FR3 is infers -> conforms only. Q15 result: "pursues -> infers" is both
  satisfiable and refutable in the joint theory, so the literal reading is an
  extra hypothesis ("relocated", not "weakened").
- Flagged to Tom in the doc: theorem `any_two_that_sense_each_other` (earth and
  moon become parts of one FEP-describable whole) follows from FR6 + FR8 and is
  probably too strong. Likely repair: narrow FR8.
- Accounting doc: two new sections at the end, "Friston (added 2026-12-09)" and
  "Design choice awaiting a ruling: the wager and ordered time". The second
  recommends BRANCHING TIME as one device for both 18:20 rulings (time = a state
  of information, tree-ordered; mature time-indexed and monotone; better_us =
  on every open course where some member is dually mature, all such prefer A,
  and at least one such course exists; current judgment = verdict at t,
  superseded later on the same course). Nothing built on it yet.

Waiting on Tom (all in the doc):
- Friston: earth-and-moon result / narrow FR8; FR2; bridges B4-B6.
- Design: branching time or an alternative; strong or nearest "would"; "some"
  or "all" members dually mature; same order on MacIntyre's `mtime` with `tt`
  order-preserving.

RESUME CUE (replaces the earlier one):
"Resume C2A2 Formal: rulings on branching time and Friston, then build the wager, then Stump."
Next increment: after Tom rules, implement ordered time + counterfactual
better_us in `Loughran.thy` (and `mtime`/`tt` if ruled), re-derive the minimal
models by hand, update the doc's Version 0.1 section. Then `Stump.thy`.
Parked: rewrite the doc's v0 tables to v0.1; compatibilism; dignity; why
oversized Nitpick scopes read as "potentially spurious"; a three-way
Levin + Friston + Loughran integration (does B1 mature membership give mutual
tracking, hence FR8's whole = the tradition?).
