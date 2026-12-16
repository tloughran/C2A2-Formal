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


## UPDATE 2026-12-09 19:10: v0.2 built, the wager and ordered time (same session)
Tom's rulings at 18:59: design "per your rec" (branching time; strong "would";
"some member" kept, Claude's reading of "per your rec"; MacIntyre ordered with
`tt` order-preserving). Friston: leave FR8 and bite the earth-and-moon bullet;
FR2 correct; B4-B6 as intended. Nothing in the Friston files changed.
v0.1 files are in `_backup_v0.1_2026-12-09/`.
- `Loughran.thy` (v0.2): `le :: time => time => bool` with TI1-TI4 (reflexive,
  transitive, antisymmetric, past is a single line; future may branch).
  `mature`, `hist`, `dual` take a time; LO5, LO6 keep maturity and historical
  awareness forward. New `informed G t A B` (some member dually mature) and
  `judges G t A B` (= the OLD better_us: current judgment at t).
  `better_us G t A B` is now the wager: some u with le t u is informed, and
  every informed u with le t u has judges G u A B. 20 named results, 14 checks.
- `MacIntyre.thy`: `mle` on `mtime` (MT1, MT2); `fluent` now takes a stage
  (forced by B2 once maturity is dated).
- `C2A2_Integration.thy`: B1 is `mature t p A --> joined (pa p) (ta A)` (Levin
  has no time; flagged to Tom).
- `C2A2_Integration_MacIntyre.thy`: B2 is `mature t p A <-> fluent (tt t) (pm p)
  (tm A)`; new B7 `le t u --> mle (tt t) (tt u)`; `superiority_settles` now
  concludes `judges`; new theorem `lasting_superiority_wins_the_wager`.
- Verified: clean build `isabelle build -c -D .` exit 0 (24 s). Whole-session
  log: 45 Nitpick calls, 24 genuine models + 21 genuine counterexamples, equal
  to the source counts. Three calls print "potentially spurious" first and then
  the genuine model in the same call; `expect = genuine` passed.
- Gotcha: `isabelle build_log` printed nothing (and "Unknown theories") right
  after an incremental build this session; after `build -c` it worked. To read
  Nitpick output reliably, do a clean build first, then
  `isabelle build_log -v -U C2A2_Formal > /tmp/log.txt` and grep that.
- Accounting doc: the design section is retitled "The wager and ordered time
  (version 0.2, built 2026-12-09)" with rulings, a terms table, a results
  table, and five consequences Tom has not ruled on. Friston section updated
  with his rulings.

Waiting on Tom (in the doc, "Consequences Tom has not ruled on"):
1. fluency indexed by stage in MacIntyre; 2. the wager fails on one contrary
open course (cost of strong "would"); 3. Levin has no time, so B1 is undated;
4. preference/doctrine/tenability do not persist, only maturity does;
5. confirm "some member" (not "all") makes a time fully informed.

RESUME CUE (replaces the earlier one):
"Resume C2A2 Formal: next thinker (Stump)."
Next increment: `Stump.thy` standalone (vault `wiki/traditions/stump/`), then an
integration with Loughran and MacIntyre. Roster done: Levin, Loughran,
MacIntyre, Friston (4 of 15). Proposed after Stump: Carroll.
Parked: rewrite the doc's v0/v0.1 tables to v0.2; time in Levin; three-way
Levin + Friston + Loughran integration (does mature membership give mutual
tracking, so FR8's whole is the tradition?); compatibilism; dignity; why
oversized Nitpick scopes read as "potentially spurious".


## UPDATE 2026-12-09 22:50: Stump built; one ruling in conflict (session 017aNtf5nfoQZd1DFCiEJwuw)
This session was opened at 19:00 from the RC Karpathy Wiki Project with the OLD
cue ("rulings on branching time and Friston, then build the wager, then
Stump"), while session 017aNtf5H938TiBckiHdEPnN was still building v0.2. It
read the pre-19:10 handoff, asked Tom the seven rulings again by multiple
choice, and got answers about 22:30. It changed NO existing theory file.
- Tom's second answers match v0.2 on six of seven: branching time; every open
  course; "some member dually mature" (now chosen explicitly, so item 5 of
  "Waiting on Tom" above is SETTLED); MacIntyre stages ordered; earth-and-moon
  accepted; FR2 kept.
- CONFLICT, NOT BUILT: on B4-B6 Tom chose "Literal reading belongs in" (the
  bridge should assert that whatever pursues a goal literally infers). At 18:59
  he had ruled B4-B6 as intended, literal reading separate. Ask him which
  stands before touching `C2A2_Integration_Friston.thy`. If the later answer
  stands, proposed build: leave B4-B6 and the two Q15 checks where they are,
  then add a later `axiomatization` (next free bridge number is B8; B7 is the
  time-order bridge) `pursues a g --> infers (fs a)`, with a consistency check
  and theorems after it. Lemmas placed before that axiom do not see it, so the
  "as if" result stays on record.
- NEW `Stump.thy` (standalone; types `sp`, `ill`; constant `God`; definitions
  `loves`, `united`, `flourishes`; axioms ST1-ST6; 5 theorems; 10 Nitpick
  checks, cards sp = 1 or 2, ill = 1). Added to `ROOT`. Scope: love, union,
  suffering only. Hylomorphism, final causality, tradition vitality not done.
- Verified: `isabelle build -D .` exit 0 (19 s, Stump freshly checked).
  `build_log -T C2A2_Formal.Stump`: 4 models + 6 counterexamples = 10 = the
  source count; zero "spurious". No negative control run for Stump.
- Accounting doc: two new sections at the end, "Rulings confirmed late on
  2026-12-09, and one conflict" and "Stump (added 2026-12-09)", the latter
  with three questions for Tom.
- No Stump integration theory yet: the bridges are not obvious and are put to
  Tom as candidates rather than guessed.

Waiting on Tom:
- Which B4-B6 ruling stands (literal reading in the bridge, or separate).
- Stump: direction of ST2; ST5 as axiom or optional hypothesis; which bridge
  to Loughran/MacIntyre (maturity as closeness needing second-personal
  knowledge; or dual preference needing wholeheartedness).
- Still open from 19:10: items 1-4 of "Consequences Tom has not ruled on".

RESUME CUE (replaces the earlier one):
"Resume C2A2 Formal: settle the literal-reading conflict, Stump rulings and bridges, then Carroll."
Roster done: Levin, Loughran, MacIntyre, Friston, Stump (5 of 15).
Lesson: do not open a second session on this thread while one is building; the
repo pointer `handoffs/c2a2-formal.md` carried a stale cue for that reason.

## NOTE 2026-12-09 23:30: Tom's rationale for accepting earth-and-moon
No principled number of bodies above two divides the world; Levin (and, Tom
suspects, Friston) thinks in spectra, not dichotomies; "sufficiently complex"
is an empiricist's caution about what can be measured, not a theoretical
threshold; "2 fits on the spectrum". Recorded in the doc under the Friston
rulings. Consequence for the build: do NOT add a complexity condition to FR8.
Open design point raised by this: the theory's predicates are yes-or-no, so a
spectrum is represented only by the absence of thresholds. If degree itself
should be expressed (more or less agency, wider or narrower light cone), that
needs an ordered measure, most naturally in Levin.thy. Not ruled on.

## UPDATE 2026-12-10 11:30: B8 and Levin's spectrum built (same session, 017aNtf5nfoQZd1DFCiEJwuw)
Tom ruled 2026-12-10: (1) the spectrum argument settles the conflict, the
literal reading goes IN the bridge; (2) Levin gets an ordered measure of agency.
Pre-edit copies are in `_backup_v0.2_2026-12-10/`.
- `C2A2_Integration_Friston.thy`: new last section with a second
  `axiomatization`, B8 `pursues a g --> infers (fs a)`. It comes AFTER the Q15
  checks, so those were checked without it. 2 theorems
  (`collectives_literally_infer`, `lv1_gives_universal_inference`), 3 checks.
- `Levin.thy`: new last section, NO new axiom. Definitions `reach_le` (cone
  inclusion, from `within`), `reach_lt`, `at_zero` (empty cone). 6 theorems,
  4 checks. Named `at_zero`, not `zero`, to avoid HOL's own `zero`.
- Verified: `isabelle build -D .` exit 0 (21 s). build_log: Levin 4 models +
  6 counterexamples = 10 source calls; Friston integration 3 + 5 = 8; zero
  "spurious". No negative control run.
- Doc: conflict row marked settled; new subsection "Built on 2026-12-10".

Waiting on Tom:
- Spectrum is a PARTIAL order (cones can be incomparable). Is that right, or
  should agents be linearly ranked?
- Earth-and-moon whole conforms but is not shown to infer (not known to pursue
  a goal). Leave, or assume LV1 plus "every Friston thing is a Levin agent"?
- Stump: ST2 direction; ST5 axiom or hypothesis; bridge (a) maturity as
  closeness, (b) dual preference needs wholeheartedness. Tom asked for these
  to be re-explained (done in chat 2026-12-10); no answers yet.
- Items 1-4 of "Consequences Tom has not ruled on" (19:10 update).

RESUME CUE (replaces the earlier one):
"Resume C2A2 Formal: Stump rulings and bridges, then Carroll."

## UPDATE 2026-12-10 11:55: Stump rulings built; Stump joined to Loughran (same session)
Tom's rulings 2026-12-10 11:33: (1) ST2 sharper form, "I don't know, but let's
proceed with the sharper"; integration is "necessary and possible in response
to an invitation to receive love" (C. S. Lewis, The Great Divorce, came to his
mind). (2) The premise is that universal redemptive suffering is POSSIBLE.
(3) Bridges (a) and (b) both true; read his "Christian Theological and
Humanitarian Foundations of BOSCO-Uganda" (PDF at
`~/Documents/Claude/Projects/Papers from RC_Wiki/`; read in full this session).
- `Stump.thy`: ST2 is now `close a b --> integrated b`. ST5 REMOVED from the
  axioms; new section shows it possible and not derivable;
  `defeat_leaves_mourning` is conditional on it. New theorems
  `union_needs_both_whole`, `not_even_God_is_close_to_the_divided`.
  5 axioms (ST1-ST4, ST6), 7 theorems, 12 checks.
- NEW `C2A2_Integration_Stump.thy` (imports Stump, Loughran; in ROOT). Bridge
  functions `ps :: person => sp`, `ts :: trad => sp`. B9 `mature t p A -->
  close (ps p) (ts A)`. B10 `dual t p A B & prefers t p A B --> integrated
  (ps p)`. 5 theorems, 4 checks. MacIntyre not yet joined to Stump.
- Verified: `isabelle build -c -D .` exit 0 (24 s). Whole session: 68 Nitpick
  calls in source, 32 models + 36 counterexamples in the log (32 satisfy calls).
  The word "spurious" appears twice in the log; these are the known calls that
  print it and then find the genuine model.
- Unplanned negative control: the first build FAILED with `Unexpected outcome:
  "none"` on "mature --> flourishes (ps p)" at card sp = 1, because with one
  Stump person everything is God and the claim holds. Fixed with sp = 2. So
  `expect = genuine` is enforced in this file.
- Doc: Stump tables corrected in place; new last section "Stump joined to
  Loughran (built 2026-12-10)".

Waiting on Tom (all in the doc's "Open points for Tom"):
1. A divided dually mature member BLOCKS `judges` and defeats the wager
   (theorem `one_divided_member_blocks_judgment`). Block, or skip her by
   redefining `judges` over wholehearted dual members?
2. `no_maturity_in_a_divided_tradition`: accept, or restrict the sharper ST2?
3. Dated wholeheartedness (integration in response to an invitation): build?
4. Formalize "trust is love collaborating" from the BOSCO paper?
5. From 11:30: spectrum partial or linear; earth-and-moon inference gap.
6. From 12-09 19:10: items 1-4 of "Consequences Tom has not ruled on".

RESUME CUE (replaces the earlier one):
"Resume C2A2 Formal: rulings on the Stump-Loughran open points, then Carroll."
Roster done: Levin, Loughran, MacIntyre, Friston, Stump (5 of 15); bridges B1-B10.

## UPDATE 2026-12-10 12:10: LO7, wholeheartedness as a mark of maturity (same session)
Tom, 11:57: "wholeheartedness is a mark of maturity; without it, a person cannot
perceive what it is like to be close to a tradition ... except in part.
Augustine pre-garden did not have 2nd-1st-language competency in the Christian
tradition, but only something near to it ... because of his divided heart."
Pre-edit copies: `_backup_2026-12-10_1155/`.
- `Loughran.thy`: new const `whole :: time => person => bool`; new axiom LO7
  `mature t p A --> whole t p`; new last section, 5 theorems, 3 checks
  (incl. the Augustine model: divided and not mature at t, mature at u later).
- `C2A2_Integration_MacIntyre.thy`: theorem `fluency_needs_wholeheartedness`.
- `C2A2_Integration_Stump.thy`: B10 WITHDRAWN (Claude's call, flagged to Tom in
  chat and doc): redundant given LO7, and with Stump's undated `integrated` it
  would make Augustine wholehearted before the garden. Its three theorems are
  gone, including `one_divided_member_blocks_judgment` (the block-or-skip
  question is settled: the divided are simply not dual). B9 stays. New
  countermodel: `whole t p --> integrated (ps p)` does not follow (the missing
  link). NEXT FREE BRIDGE NUMBER IS B10 again; say "B10 (second use)" or skip
  to B11 to avoid confusion with the withdrawn one.
- Verified: `isabelle build -c -D .` exit 0 (25 s); 71 Nitpick calls in source
  = 33 models + 38 counterexamples in the log.
- Doc: two rows marked superseded; new last section "Wholeheartedness as a
  mark of maturity (built 2026-12-10)".

Waiting on Tom:
1. Date Stump's theory (close, integrated, united as of a time) to restore the
   Loughran-Stump link on wholeheartedness and state "integration in response
   to an invitation to receive love"?
2. Can a mature member become divided again? As built, no (LO5 + LO7).
3. Near-maturity as a degree ("something near to it", "except in part")?
4. `no_maturity_in_a_divided_tradition`: accept, or restrict sharper ST2?
5. Trust thesis from the BOSCO paper: formalize?
6. Levin spectrum partial or linear; earth-and-moon inference gap.
7. 12-09 19:10 "Consequences Tom has not ruled on", items 1-4.

RESUME CUE (unchanged):
"Resume C2A2 Formal: rulings on the Stump-Loughran open points, then Carroll."

## NOTE 2026-12-10 12:15: Tom corollary
Tom: no divided "and thus fearful" person can be a mature member of any tradition (already `divided_is_not_mature`); some traditions may have no mature members. Added to Loughran.thy: theorem `tradition_of_the_divided_has_no_mature_members` and a satisfy check (a tradition with no mature member at any time, beside one that has one). Build -c exit 0; 72 checks. "Fearful" is NOT in the theory; asked Tom whether fear is a consequence of division worth stating.

## UPDATE 2026-12-10 12:35: v0.3 built (same session, 017aNtf5nfoQZd1DFCiEJwuw)
Tom's rulings 12:09: fear yes and it does further work; some traditions divide
their own adherents (MacIntyre's liberalism transformed into a tradition);
date Stump; MATURITY CAN BE LOST (catastrophic brain injury; moral injury
cannot be ruled out; conversion of mature members is possible). Aquinas:
confirmation in the good only after full grasp of the image of God. Also:
some traditions may have no mature members, "just most-advanced-thus-far
members". Pre-edit copies: `_backup_2026-12-10_1215/`.
- `Loughran.thy` (v0.3): LO5 and LO6 REMOVED (this reverses the 12-09
  "information aggregates" axioms). New definition `steady t` (maturity kept
  on every course from t), a condition, not an axiom; `maturity_accumulates`,
  `informed_stays_informed`, `the_mature_stay_wholehearted` now assume it.
  New consts `fearful`, `adheres`; axioms LO8 `~ whole t p --> fearful t p`,
  LO9 `mature t p A --> adheres t p A`; definition `dividing A`; theorems
  `dividing_tradition_has_no_mature_members`,
  `adherents_of_a_dividing_tradition_are_fearful`. Checks for loss of
  maturity, conversion, the steady case, a dividing tradition. Axioms now:
  TI1-TI4, LO1-LO4, LO7-LO9. 25 theorems.
- `Stump.thy` (v0.3): DATED. New type `stime`, order `sle` (SO1, SO2).
  `wills_good`, `desires_union`, `close`, `knows2`, `integrated`, and the
  definitions `loves`, `united`, `flourishes` take a time. Sufferings undated.
  New checks: divided-and-loved then whole-and-united (the invitation);
  wholeheartedness can be lost. Every nitpick call carries `card stime`.
- `C2A2_Integration_Stump.thy` (v0.3): `st :: time => stime`. B9 dated; B11
  `whole t p <-> integrated (st t) (ps p)`; B12 `fearful t p --> ~ close (st t)
  (ps p) b` (direction is Claude's reading); B13 order-preserving. 5 theorems
  incl. `the_divided_are_isolated` (flagged strong). B10 stays withdrawn.
- Verified: `isabelle build -c -D .` exit 0 (29 s); 79 Nitpick calls in source
  = 39 models + 40 counterexamples in the log. No negative control this round.
- Doc: two rows marked superseded; new last section "Version 0.3".
- NOT updated: the doc's older tables (v0-v0.2) and the Levin-Loughran and
  MacIntyre integration prose; they still describe earlier versions.

Waiting on Tom (doc, "Open points for Tom" under Version 0.3, plus older):
1. `the_divided_are_isolated`: accept, or narrow B12?
2. Wager without stability: fine as a condition?
3. "Most-advanced-thus-far members": build a comparison of members?
4. Restore persistence of historical awareness (old LO6) on its own?
5. `no_maturity_in_a_divided_tradition` (a tradition as a divided person).
6. Trust thesis from the BOSCO paper; near-maturity as degree.
7. Levin spectrum partial or linear; earth-and-moon inference gap.
8. 12-09 19:10 "Consequences Tom has not ruled on", items 1-4.

RESUME CUE (replaces the earlier one):
"Resume C2A2 Formal: rulings on the v0.3 open points, then Carroll."
Roster done: Levin, Loughran, MacIntyre, Friston, Stump (5 of 15).
Bridges: B1-B9, B11-B13 (B10 withdrawn; do not reuse the number).

## UPDATE 2026-12-10 12:50: advancement and enduring history (same session)
Tom's rulings 12:34: (1) `the_divided_are_isolated` is RIGHT; (2) the wager
depending on steadiness is ACCEPTABLE; (3) build the comparison of members
("scores on tests from 40-step algorithm are one indicator; MMs might set
scales of advancement (belts in martial arts, degrees in academia)"); (4)
history persists with a qualification: "a view of history is connected to an
accepted whole; if that changes, so may the view of history. Some degree, up
to a full grasp of history endures even loss of maturity, including through
conversion". Pre-edit copies: `_backup_2026-12-10_1235/`.
- `Loughran.thy`: new consts `adv_le :: time => trad => person => person =>
  bool`, `hist_some`. Axioms LO10a/b (adv_le reflexive, transitive), LO10
  (a mature member is at least as advanced as any adherent), LO11a (`hist`
  implies `hist_some`), LO11 (`hist_some` persists along `le`). Definition
  `foremost t p A`. Theorems `the_mature_are_foremost`,
  `history_outlasts_maturity`; 5 checks. Axioms now: TI1-TI4, LO1-LO4,
  LO7-LO11. 27 theorems.
- Verified: `isabelle build -c -D .` exit 0 (31 s); 84 Nitpick calls in source
  = 41 models + 43 counterexamples in the log.
- Doc: new last section "Advancement, and what endures (built 2026-12-10)".

Waiting on Tom:
1. Advancement partial order, or one ladder per tradition?
2. LO11 vs catastrophic brain injury: add "barring bodily injury"?
3. Connect 40-step scores to `adv_le`? (Only a comment now.)
4. `no_maturity_in_a_divided_tradition`; trust thesis (BOSCO paper).
5. Levin spectrum partial or linear; earth-and-moon inference gap.
6. 12-09 19:10 "Consequences Tom has not ruled on", items 1-4.
Housekeeping owed: rewrite the doc's v0-v0.2 tables to the current state.

RESUME CUE (replaces the earlier one):
"Resume C2A2 Formal: Carroll."

## UPDATE 2026-12-10 13:05: dialogue capability; 40-step algorithm read (same session)
Tom, 12:48: single ladders "not necessary, but possible"; add to the history
axiom "as long as member remains capable of dialogue. Once outside that
capability, they no longer have a role with evidentiary implications"; "Grok
40-step algorithm from Inter-tradition Dialogue section of C2A2explorer; these
are expansions of my view available for reference."
Pre-edit copies: `_backup_2026-12-10_1250/`.
- `Loughran.thy`: new const `dialogic :: time => person => bool`. LO11 now
  requires dialogic at every time from t to u. New LO12 `mature t p A -->
  dialogic t p` (Claude's rendering of "no evidentiary role"; flagged).
  `history_outlasts_maturity` carries the same condition. New theorem
  `outside_dialogue_not_counted`; checks: partial grasp can be lost; a single
  ladder is possible. Axioms: TI1-TI4, LO1-LO4, LO7-LO12. 28 theorems.
- Verified: `isabelle build -c -D .` exit 0 (34 s); 86 Nitpick calls in source
  = 42 models + 44 counterexamples.
- 40-STEP ALGORITHM: source is `wiki/intertradition-matrix.html` in the RC
  Karpathy Wiki Project (the "DET 40-Step Structure Matrix"; steps are in the
  JS array `S`). Read in full. Mapping table is in the doc's last section.
  Key points for later builds: step 1b MMA (mutual recognition constitutes
  maturity for evidentiary purposes); step 4 tests calibrated so all and only
  mature members pass; step 12 dual certification of the 2FL candidate; steps
  13-16 reconcile to thus-far-stable outcomes needing BOTH MMAs; step 17 five
  outcome types (intractable / conversion / complementary / transformative /
  incomplete). Mature-member actions: model, collaborate, certify; AI can join
  only "collaborate". NOTHING from the algorithm is built yet.

Proposed next builds, not yet approved by Tom:
a. `passes t p A` with "all and only mature members pass" (step 4).
b. The five outcome types as definitions over split / judges / informed
   (step 17); complementary and transformative need new vocabulary.
c. Two-group judgment: step 16 needs both traditions' mature members.
d. Mutual recognition (step 1b) in place of bare `mature`.

Waiting on Tom: which of a-d to build; is LO12 the right reading; plus the
older items (divided tradition; trust thesis; Levin spectrum; earth-and-moon
gap; 12-09 "Consequences" items 1-4). Housekeeping owed: rewrite the doc's
v0-v0.2 tables.

RESUME CUE (unchanged): "Resume C2A2 Formal: Carroll."

## UPDATE 2026-12-10 13:15: Carroll built (same session, 017aNtf5nfoQZd1DFCiEJwuw)
Tom, 12:56: builds a-d from the 40-step mapping "leave these for now"; LO12
("a mature member is capable of dialogue") is the RIGHT reading; older open
items "leave these for now"; "on to Carroll."
- NEW `Carroll.thy` (standalone; types `ent`, `voc`, `ptheory`; constant
  `core`; axioms CA1-CA7; 5 theorems; 9 Nitpick checks). In ROOT. Scope:
  poetic naturalism, emergence, causal closure, consciousness emergent,
  theory-acceptance standard. NOT done: Many-Worlds, Bayesian arithmetic,
  observer-centric quantum gravity. No Carroll integration yet.
- Gotcha: `theory` is an Isabelle keyword; the type is `ptheory`.
- Verified: `isabelle build -D .` exit 0 (36 s). build_log after a clean
  build: 95 Nitpick calls in source = 45 models + 50 counterexamples.
- FLAKE, once: one clean build this round FAILED with `exception
  Interrupt_Breakdown raised ... At command "nitpick" (line 266 of
  Loughran.thy)`. The Mini's load average was 19 at the time. The same
  sources passed before and after with no edit, so this was an interrupt under
  load, not a wrong expectation. If it recurs: rebuild when the machine is
  quiet; do not change the check. Also: `build_log` printed nothing twice
  right after a clean build this round; a second clean build fixed it.
- Doc: new last section "Carroll (added 2026-12-10)" with three questions.

Waiting on Tom:
- Carroll: is CA5 the right statement of no downward causation; does Carroll
  deny realities no useful vocabulary speaks of; first integration, Carroll
  against Levin or against Loughran?
- Parked at Tom's word ("leave these for now"): 40-step builds a-d; divided
  tradition; trust thesis; Levin spectrum partial or linear; earth-and-moon
  inference gap; advancement/brain-injury/score points; 12-09 "Consequences"
  items 1-4. Housekeeping owed: rewrite the doc's v0-v0.2 tables.

RESUME CUE (replaces the earlier one):
"Resume C2A2 Formal: Carroll rulings and first Carroll integration, then the next thinker."
Roster done: Levin, Loughran, MacIntyre, Friston, Stump, Carroll (6 of 15).
Remaining: Hoffman, Hawkins, McGilchrist, Fredrickson, Arkani-Hamed, Wolfram,
Kastrup, Rohr, Wright. Bridges: B1-B9, B11-B13 (B10 withdrawn).

## UPDATE 2026-12-10 13:35: Carroll rulings; CA8 (session close)
Tom, 13:25: (1) CA5 is right; (2) Carroll denies realities no useful
vocabulary speaks of ("I think so"); (3) first integration "per your rec" =
Carroll against Levin; (4) will use the resume cue.
- `Carroll.thy`: new axiom CA8 `real x --> (EX v. useful v & speaks_of v x)`;
  new theorem `real_iff_usefully_spoken_of`; the "Left open" check removed
  (it is now refuted by CA8); three checks moved from card voc = 1 to 2
  (a real non-fundamental thing now needs a second useful vocabulary).
  8 axioms, 6 theorems, 8 checks. Pre-edit copy:
  `_backup_2026-12-10_1250/Carroll_pre_CA8.thy`.
- Verified: `isabelle build -D .` exit 0 (42 s, load average 21). Log counts
  NOT re-read this time; `expect = genuine` on every call is what the pass
  rests on. Source now has 94 Nitpick calls.
- Doc: "Tom's rulings on Carroll" added at the end.

NEXT INCREMENT (approved): `C2A2_Integration_Carroll.thy`, Carroll against
Levin. Sketch: bridge functions `ae :: ag => ent`, `ge :: goal => ent`; bridges
"every Levin agent is a real thing", "pursuit and service are causal: if b
serves g then (ae b) causes (ge g)" or similar; then show what CA5 forces
about a joined part serving a goal beyond its light cone (the service must
run through the part's fundamental base), and test whether Levin's LV4/LV5
plus CA5 are jointly consistent (expected: yes) and whether "the whole's goal
makes a difference to the part" is derivable, refutable or open. State the
bridges to Tom in plain language in the doc BEFORE treating them as settled.
Then the next thinker (Claude's pick; Hoffman is the natural contrast to
Carroll).

RESUME CUE (replaces the earlier one):
"Resume C2A2 Formal: Carroll against Levin, then the next thinker."
Roster done: 6 of 15. Bridges: B1-B9, B11-B13 (B10 withdrawn). Next free: B14.


## UPDATE 2026-12-10 15:15: Carroll against Levin; Hoffman; Hoffman against Carroll (session 017aNtf7i6mQWA7nayLV6q2j)
Tom resumed with "Carroll rulings and first Carroll integration, then the next
thinker". The Carroll rulings (CA8) were already built at 13:35; nothing in
`Carroll.thy` changed this session. No existing theory file was edited; only
`ROOT` gained three lines. No backup folder was made for that reason.
- NEW `C2A2_Integration_Carroll.thy` (imports Levin, Carroll). Bridge function
  `ae :: ag => ent`. B14 `real (ae a)`; B15 `part b a --> ~ fundamental (ae a)`;
  B16 `joined b a --> causes (ae a) (ae b)`. 6 theorems, 6 checks. Goals and
  light cones are NOT mapped (no `ge`; dropped from the 13:35 sketch as
  unnecessary). Main finding: CA5 restricts only effects on FUNDAMENTAL things,
  so whole-to-cell harnessing is untouched by it (countermodel). Definition
  `closed_everywhere` (stronger closure, NOT an axiom): consistent with
  harnessing, not derivable, and under it every harnessing has a base story.
- NEW `Hoffman.thy` (standalone; one type `hob`; axioms HO1-HO8 with HO8a/b;
  7 theorems; 8 checks, cards hob = 1 or 2). Names are prefixed to avoid
  clashes with Carroll: `basic` (not `fundamental`), `hconscious`, `hcauses`.
- NEW `C2A2_Integration_Hoffman.thy` (imports Carroll, Hoffman). Bridge
  function `he :: hob => ent`. NO BRIDGE AXIOM: rivals. Candidate bridges are
  definitions H1 `same_fundamental`, H2 `core_in_spacetime`, H3
  `same_conscious`, H4 `shared_ground`. Theorems `collision_over_spacetime`
  (H1+H2+H4 --> False), `collision_over_consciousness` (H1+H3+H4 --> False),
  two "how each reads the other" theorems; 6 satisfy checks (each pair of a
  collision's three assumptions is jointly satisfiable). Convention proposed
  for rival pairs from here on; Tom has not ruled on it.
- Verified: `isabelle build -c -D .` exit 0 (40 s, load about 7). Log read after
  the clean build: 114 Nitpick calls in source = 56 models + 58
  counterexamples, matching per theory (Carroll integration 3+3, Hoffman 3+5,
  Hoffman integration 6+0). "spurious" appears 12 times in the log (Loughran 5,
  MacIntyre 1, Stump integration 2, Hoffman 3, Hoffman integration 1); the one
  inspected is the known print-then-genuine pattern, and counts match, but the
  other 11 were not read individually.
- Negative control RUN: scratch copy at `/tmp/c2a2_negctl_20261210` (session
  renamed `C2A2_NegCtl` so the real build log is not overwritten), one
  countermodel check in the Carroll integration turned into `True`; build
  failed with `Unexpected outcome: "none"` at that line. Safe to delete.
- Doc: three new sections at the end: "Carroll against Levin", "Hoffman",
  "Hoffman against Carroll", each with open points.

Waiting on Tom (in the doc):
- Carroll-Levin: are B14-B16 right (B16 is the strong one); should
  `closed_everywhere` replace CA5 in `Carroll.thy`; does Carroll deny
  goal-pursuit at the fundamental level?
- Hoffman: HO3 makes agents at every scale equally fundamental (bottom
  level?); HO4 says a brain is not conscious; is no-bridge-axiom the right
  design for rival pairs?
- Still parked at Tom's word: 40-step builds a-d; divided tradition; trust
  thesis; Levin spectrum partial or linear; earth-and-moon inference gap;
  advancement points; 12-09 "Consequences" items 1-4. Housekeeping owed:
  rewrite the doc's v0-v0.2 tables.

Not done, natural next integrations: Hoffman with Friston ("trace blankets
subsume Markov blankets", PRS-10, vault CROSS-032); Hoffman with Levin
(agents at every scale; interfaces add vs subtract, wiki Question 23);
Hoffman with Loughran (does a missing join in the trace order formalize
incommensurability? wiki Question 14 calls this unshown).

RESUME CUE (replaces the earlier one):
"Resume C2A2 Formal: rulings on Carroll-Levin and Hoffman, then Kastrup."
Roster done: Levin, Loughran, MacIntyre, Friston, Stump, Carroll, Hoffman
(7 of 15). Remaining: Hawkins, McGilchrist, Fredrickson, Arkani-Hamed,
Wolfram, Kastrup, Rohr, Wright. Proposed next: Kastrup (the other idealist;
its contrast with Hoffman is the vault's Question 15).
Bridges: B1-B9, B11-B16 (B10 withdrawn). Next free: B17. H1-H4 are named
assumptions, not bridges.


## UPDATE 2026-12-10 15:35: rulings on Carroll-Levin; mirroring built (same session)
Tom, 15:19: (1) B14-B16 ACCEPTED. (2) Compatibilism "need not accept that the
physics story is complete; only that if it were complete (fully
deterministic), free choice could remain" (doc prose corrected; the theorem
was already conditional). (3) The stronger closure rule "could apply in CRm:
physics as an activity could correlate with agentic goal achievement as an
activity; no causation would be implied; ... two different perspectives, both
of which endure in stable histories". (4) On goals in Carroll's world:
"wouldn't Carroll require an explanation for the otherwise unreasonable
effectiveness of Levin(-like) research program(s)?" Agentic explanation's
effectiveness beyond the mechanistic "would be doing work that Carroll denies
emergent (meaningful, real) states can do."
- `C2A2_Integration_Carroll.thy`: header notes the acceptance. New section
  "mirrored, not caused": const `accompanies :: ent => ent => bool` (regular
  succession, no causal claim), definition `mirrored_everywhere`, 1 satisfy
  check (mirrored and NOT closed, with a collective), theorem
  `causal_closure_is_one_way_of_being_mirrored`. No new axiom. 7 theorems,
  7 checks in the file. No backup made (file is new today).
- Verified: `isabelle build -D .` exit 0 (40 s). Source now has 115 Nitpick
  calls. Log counts NOT re-read; the pass rests on `expect = genuine`.
- Doc: compatibilism sentence corrected, bridges heading marked accepted, new
  last section with the mirroring results.
- Point (4) is NOT built. Claude's reply in chat: Carroll as formalized does
  not deny that emergent things do causal work (the main finding); what the
  theory lacks is any account of WHY a vocabulary is useful. Proposed build,
  put to Tom: map goals (`ge`), a vocabulary constant for Levin's agential
  talk, and a relation "v's success is accounted for from w"; Carroll's
  commitment (every useful vocabulary's success is accounted for from the
  Core Theory, in principle) and Tom's challenge (the agential vocabulary's
  gains are not so accounted for, in practice) as NAMED ASSUMPTIONS in the
  H1-H4 style, to show exactly when they collide. Await his word.

Waiting on Tom: point (4) build, yes or no; does "fixed by" survive on the
two-perspectives view; closed_everywhere as Carroll's own axiom; fundamental
goal-pursuit; the three Hoffman points (HO3 bottom level, HO4 brain, rival
design).

RESUME CUE (replaces the earlier one):
"Resume C2A2 Formal: the effectiveness build and Hoffman rulings, then Kastrup."
Bridges: B1-B9, B11-B16 (B10 withdrawn), B14-B16 accepted. Next free: B17.


## UPDATE 2026-12-10 15:55: effectiveness built; Hoffman rulings (same session, 017aNtf7i6mQWA7nayLV6q2j)
Tom, 15:34: (1) effectiveness build YES. (2) On "fixed by": "non-serial-causal
(if perhaps common causal) mirroring is possible. One could explore CRm down
further assertions of its actuality, or not." (3) Said the Carroll-Levin
points 1-3 "are addressed above, if I'm following your meaning": Claude reads
B14-B16 as settled, and the other two (closed_everywhere as Carroll's own
axiom; fundamental goal-pursuit) as NOT ruled, left as built. Told him so.
(4) HO3 stands, "all equally fundamental, I think". (5) HO4 yes. (6) "that it
is possible that there be no neutral ground is asserted; whether any two Ts
have any is an empirical question."
- `C2A2_Integration_Carroll.thy`: new last section. Consts `ge :: goal => ent`,
  `agential :: voc`, `reduction :: ptheory`, `accounted_from`, `delivered_from`
  (both voc => voc => bool). Second `axiomatization`: B17 `useful agential`,
  B18 `speaks_of agential (ae a)`, B19 `pursues a g --> speaks_of agential
  (ge g)` (approved in outline; wording not reviewed). Everything earlier in
  the file is checked without them. Definitions E1 `in_principle`, E2
  `gains_not_delivered`, E3 `principle_is_enough`, E4
  `standard_applies_to_itself` (assumptions, not axioms). Theorems
  `pursued_goals_are_real`, `agential_talk_is_not_core_talk`,
  `collision_over_effectiveness` (E1+E2+E3 --> False),
  `by_his_own_standard_the_reduction_is_not_yet_warranted` (E4+E2 --> not
  warranted reduction). 5 new checks. File totals: 11 theorems, 12 checks.
- `C2A2_Integration_Hoffman.thy`: header text only, recording rulings 4-6.
- Verified: `isabelle build -c -D .` exit 0 (55 s). Log: 120 Nitpick calls in
  source = 61 models + 59 counterexamples. No new negative control.
- Doc: two new last sections (effectiveness; rulings of 15:34).
- NOT built: symmetric / common-cause mirroring without `fixed_by`. In the
  Carroll file CA4 forces `fixed_by` anyway; the right home is a Loughran CRm
  theory (conscious realist monism), which does not exist yet. Parked.

Waiting on Tom: wording of B17-B19; closed_everywhere as Carroll's axiom;
fundamental goal-pursuit. Parked as before, plus: a CRm theory (mirroring
without fixing; "truth and good" definitions may belong there).

RESUME CUE (replaces the earlier one):
"Resume C2A2 Formal: next thinker (Kastrup)."
Next increment: `Kastrup.thy` from `wiki/traditions/kastrup/`, then Kastrup
against Hoffman in the named-assumption style (vault Hoffman Question 15:
interface-retuning vs dissociative-boundary readings).
Roster done: 7 of 15. Bridges: B1-B9, B11-B19 (B10 withdrawn; B14-B16
accepted). Next free: B20. Named assumptions: H1-H4, E1-E4.


## UPDATE 2026-12-10 17:45: B17-B19 agreed (same session)
Tom, 17:42: "B17-19 agreed upon as worded". Comment in
`C2A2_Integration_Carroll.thy` and the doc heading updated; no logical change.
Build rechecked after the comment edit (see exit code in chat; expected 0).
Bridges: B1-B9, B11-B19 (B10 withdrawn); B14-B19 all accepted. Next free: B20.
Still waiting on Tom: closed_everywhere as Carroll own axiom; fundamental
goal-pursuit. RESUME CUE (unchanged): "Resume C2A2 Formal: next thinker (Kastrup)."



## UPDATE 2026-12-10 18:00: Kastrup; Kastrup against Hoffman (session 017aNtf7amzQGyKEQMDPbB52)
Tom resumed with "next thinker (Kastrup)". No existing theory file was edited;
`ROOT` gained two lines. No backup folder was made for that reason.
- NEW `Kastrup.thy` (standalone; one type `kob`; constant `mal` = Mind-at-Large;
  consts `kbasic`, `kconscious`, `dissoc`, `physical`, `appearance_of`,
  `living`; definition `alter x = dissoc x mal`; axioms KA1-KA6; 7 theorems;
  9 checks, cards kob = 1 to 3). Scope: monism, alters, no nesting (KA3, from
  PRS-42), the physical as extrinsic appearance, life as what an alter looks
  like (KA6, from PRS-46). No time, no causation.
- NEW `C2A2_Integration_Kastrup.thy` (imports Hoffman, Kastrup). Bridge
  function `hk :: hob => kob`. NO BRIDGE AXIOM (named-assumption style).
  K1 `hk_same_fundamental`, K2 `two_agents_apart`, K3 `hk_same_conscious`,
  K4 `dissociation_is_trace`, K5 `deep_trace`, K6
  `alters_are_traces_of_the_one`. Theorems `collision_over_the_one_and_the_many`
  (K1+K2 --> False), `collision_over_nesting` (K4+K5 --> False), three "how
  each reads the other" theorems under K3. 5 satisfy checks (incl. K6+K5+K3+K2
  jointly consistent at hob = 3, kob = 2) and 1 countermodel (K3 does not give
  K1). 5 theorems, 6 checks.
- Gotcha: `blast` does not do the equality steps KA1-KA3 need (first build
  FAILED at `one_fundamental_thing`: "Failed to apply initial proof method").
  Use `metis` for anything that turns on `x = mal`.
- Verified: `isabelle build -c -D .` exit 0 (about 45 s; load average hit 60
  during the build, no flake). Log read after the clean build: 135 Nitpick
  calls in source = 70 models + 65 counterexamples; per theory Kastrup 4 + 5,
  Kastrup integration 5 + 1. "spurious" 9 times in the whole log, 2 of them in
  the Kastrup integration, 0 in Kastrup; counts match, lines not read one by
  one (known print-then-genuine pattern). No Nitpick negative control this
  session (the 15:15 one stands).
- NOT built: Hoffman question 15 (interface retuning vs loosened dissociative
  boundary under DMT). Needs time, access to contents, and a boundary that
  can loosen, on both sides. Said so in the file header and the doc.
- Doc: two new last sections, "Kastrup (added 2026-12-10, evening)" and
  "Kastrup against Hoffman (built 2026-12-10, evening)", each with open points.
  Written directly, not as suggestions.

Waiting on Tom (in the doc):
- Kastrup: is flat dissociation (KA3) his settled view; is "every living body
  shows an alter" too strong (KA6, cells); dissociation by degree?
- Kastrup-Hoffman: no-bridge design for this pair too; promote K6 to a bridge
  (would be B20) or keep as assumption; build the question-15 vocabulary or
  park it.
- Still open from 15:55: wording of B17-B19; closed_everywhere as Carroll's
  axiom; fundamental goal-pursuit. Parked as before (40-step builds a-d;
  divided tradition; trust thesis; Levin spectrum partial or linear;
  earth-and-moon gap; advancement points; 12-09 "Consequences" items 1-4; a
  CRm theory; rewrite of the doc's v0-v0.2 tables).

Not done, natural next integrations: Kastrup with Levin (flat alters against
continuous nesting, PRS-14/PRS-42, wiki question 18: is Levin's bioelectric
decoupling a dissociation?); Kastrup with Carroll (the vault's "deepest
tension"); Kastrup with Friston (PRS-63: a dissociative boundary is not a
Markov blanket; does it require one?).

RESUME CUE (replaces the earlier one):
"Resume C2A2 Formal: rulings on Kastrup, then the next thinker (Wolfram)."
Roster done: Levin, Loughran, MacIntyre, Friston, Stump, Carroll, Hoffman,
Kastrup (8 of 15). Remaining: Hawkins, McGilchrist, Fredrickson,
Arkani-Hamed, Wolfram, Rohr, Wright. Proposed next: Wolfram (Claude's pick;
Tom may name another).
Bridges: B1-B9, B11-B19 (B10 withdrawn). Next free: B20. Named assumptions:
H1-H4, E1-E4, K1-K6.


## UPDATE 2026-12-10 18:35: Kastrup rulings; B20 built (same session, 017aNtf7amzQGyKEQMDPbB52)
Tom, 18:24: (1) KA3 flat dissociation "No way to tell. Leave it for now";
(2) KA6 "Not too strong, and required for harmony with Levin-Friston-Hoffman,
it seems"; (3) K6 promoted: "Yes: B20"; (4) asked for question 15 to be
restated (done in chat; NO ruling yet on build-or-park).
- `C2A2_Integration_Kastrup.thy`: header records the rulings. New last
  section with a second `axiomatization`, B20 `alters_are_traces_of_the_one`
  (the K6 definition, asserted). Everything earlier in the file is checked
  without it. 3 theorems: `proper_traces_of_the_one_are_conscious_and_not_
  fundamental_for_kastrup`, `shared_fundamental_leaves_no_alters` (K1 -->
  no Hoffman thing is an alter), `the_trace_order_gets_a_top` (K3 + `inj hk`
  --> one agent of which every conscious agent is a trace). 3 checks (2
  satisfy, 1 countermodel: the top does not follow without `inj hk`).
  File totals: 8 theorems, 9 checks. `Kastrup.thy` unchanged. No backup made
  (file is new today).
- Verified: `isabelle build -D .` exit 0 (50 s). Source now has 138 Nitpick
  calls. Log counts NOT re-read; the pass rests on `expect = genuine`.
- Doc: new last section "Tom's rulings on Kastrup, and bridge B20", with two
  open points.

Waiting on Tom:
- B20: is a top agent in Hoffman's trace order welcome, or a reason to weaken
  B20; B20 + shared "fundamental" leaves no alters, so which sense of
  "fundamental" does the joint reading keep?
- Question 15: build dated access and a loosening boundary on both sides, or
  park until a transcript of the Hoffman-Gallimore conversation is in the vault.
- Not asked again, still open from the 18:00 update: dissociation by degree;
  no-bridge design for this pair (moot in part now that B20 exists).
- Older items as listed at 18:00.

RESUME CUE (replaces the earlier one):
"Resume C2A2 Formal: next thinker (Wolfram)."
Roster done: 8 of 15. Bridges: B1-B9, B11-B20 (B10 withdrawn; B14-B16 and B20
accepted by Tom). Next free: B21. Named assumptions: H1-H4, E1-E4, K1-K6
(K6 is now also B20).


## UPDATE 2026-12-10 19:00: B20 rulings; question 15 built as before-and-after (same session, 017aNtf7amzQGyKEQMDPbB52)
Tom, 18:33: (1) top agent in the trace order "welcome"; (2) "keep the 2
apart; any common meaning would be analogical predication, neither univocal
nor equivocal, but toward a focal meaning (pros hen)", so K1 is NEVER to be
asserted; (3) question 15: "these are not so far apart ... I don't read either
of them as fully settled. So do build a language of time for both: both need
to explain before and after DMT ... a fair-minded reading of what they must
admit in some way (even if S-T is not fundamental, there are logical
priorities and limited perspectives common to both K and H (and, of course,
W))". W = Wolfram.
- No existing theory file edited; `ROOT` gained three lines. Dated vocabulary
  is in NEW files on purpose: adding a type to `Hoffman.thy` or `Kastrup.thy`
  would force a `card` for it onto every existing Nitpick call there and in
  the files that import them.
- NEW `Hoffman_Time.thy` (imports Hoffman): type `htime`, order `hle` (HT1,
  HT2); consts `presents`, `stands_for`; HO9 (presents --> cagent and icon_of),
  HO10 (stands_for --> cagent b and x is someone's icon); definitions `hreach`,
  `retuned`. 3 theorems, 4 checks.
- NEW `Kastrup_Time.thy` (imports Kastrup): type `ktime`, order `kle` (KT1,
  KT2); consts `perceives`, `shares`; KA7 (perceives --> alter and physical),
  KA8 (shares --> alter a, kconscious y, y ~= a); definitions `kreach`,
  `loosened`. 4 theorems, 5 checks. Dissociation (KA3) stays undated.
- NEW `C2A2_Integration_Kastrup_Time.thy` (imports C2A2_Integration_Kastrup,
  Hoffman_Time, Kastrup_Time; so B20 is in force). Function `tk :: htime =>
  ktime`. NO new bridge axiom. Named assumptions T1 `same_reach`, T2
  `unmediated_sharing`, T3 `icons_are_appearances`. Theorems
  `collision_over_unmediated_access` (T1+T2 --> False),
  `every_loosening_is_a_retuning`, `every_reach_is_a_sharing_or_a_perceiving`,
  `an_agent_met_with_no_living_body_in_view` (the discriminating case),
  `the_one_has_no_interface` (under T3). 5 theorems, 4 checks; the joint
  episode model is at hob = 3, kob = 3, htime = 2, ktime = 2.
- Verified: `isabelle build -c -D .` exit 0 (about 50 s). Log read after the
  clean build: 151 Nitpick calls in source = 80 models + 71 counterexamples;
  per theory Hoffman_Time 2 + 2, Kastrup_Time 3 + 2, time integration 3 + 1.
  "spurious" 17 times in the whole log (Kastrup_Time 3, time integration 2);
  counts match, lines not read one by one. No negative control this round.
- Doc: new last section "Before and after: retuned interface or loosened
  boundary", with four open points. Written directly, not as suggestions.

Waiting on Tom (in the doc):
- Is "shares" a fair name for what Kastrup must admit; does Hoffman allow any
  access not by icon (HO9); is a top agent with no interface (T3) welcome;
  should Wolfram's file carry a before-and-after from the start?
- Still open: dissociation by degree; older items as listed at 18:00.
- Possible later build, not asked for: "fundamental" as analogical (pros hen)
  across thinkers, i.e. a focal sense and derived senses, in place of the
  same/not-same assumptions H1 and K1.

RESUME CUE (replaces the earlier one):
"Resume C2A2 Formal: next thinker (Wolfram)."
Next increment: `Wolfram.thy` from `wiki/traditions/wolfram/`. Tom expects
Wolfram to share "logical priorities and limited perspectives" with Hoffman
and Kastrup, so plan an observer with a limited perspective, and a
`Wolfram_Time` or built-in order, then compare reach across all three.
Roster done: 8 of 15. Bridges: B1-B9, B11-B20 (B10 withdrawn). Next free: B21.
Named assumptions: H1-H4, E1-E4, K1-K6 (K6 = B20; K1 never to be asserted),
T1-T3.


## UPDATE 2026-12-10 19:15: before-and-after revised on Tom's rulings (same session, 017aNtf7amzQGyKEQMDPbB52)
Tom, 18:50: (1) "Shares may be fair; direct access is a claim K need not
make, but rather a possible account of the difference between awoke vision
and DMT realization." (2) Hoffman read too strictly: "Only Evo GT produces the
non-homologous interface; he's never ... ruled on how far up the chain of
complex interactions and incorporations of agency that approach describes."
(3) T3: "why accept the antecedent? That equivalence is possible, but why
necessary? So, too strong at this stage." (4) Wolfram "describes agents like
us with identity through time and limited computational resources, as giving
rise to S-T, characterized by QM and R. So it's his observer theory that
brings him close to a temporally-equipped K and H."
- `Hoffman_Time.thy`: new const `meets` (access not by icon; neither asserted
  nor excluded), axiom HO11 (meets --> both cagent). `hreach` is now "by a
  presented icon that stands for b, OR meets". Theorems replaced:
  `reach_by_icon_runs_through_what_is_not_fundamental`,
  `only_agents_reach_and_are_reached`, `new_reach_is_a_retuning_or_a_new_
  meeting`. New countermodel: reach need not be by icon. 3 theorems, 5 checks.
- `Kastrup_Time.thy`: header records ruling (1); new countermodel (no alter
  need ever share). 4 theorems, 6 checks.
- `C2A2_Integration_Kastrup_Time.thy`: T2 reworded (shares, and no presented
  icon stands for b); new T4 `icons_only`; `collision_over_unmediated_access`
  now needs T1+T2+T4; new `sharing_without_an_icon_is_a_meeting`;
  `every_loosening_is_a_retuning` replaced by `every_loosening_is_a_retuning_
  or_a_meeting`; new satisfy check T1+T2. T3 kept as a named assumption,
  flagged too strong. 6 theorems, 5 checks.
- Verified: `isabelle build -D .` exit 0 (49 s). Source now has 154 Nitpick
  calls. Log counts NOT re-read after this revision; the pass rests on
  `expect = genuine`. (Counts were read at 19:00: 151 = 80 + 71.)
- Doc: lead of the 19:00 section corrected in place; new last section "Before
  and after, revised" names the four superseded rows.

Nothing is waiting on Tom from this thread's last two builds. Still open from
earlier: dissociation by degree; items listed at 18:00.

WOLFRAM DESIGN NOTE (from ruling 4): build `Wolfram.thy` around the observer:
observers with identity through time and bounded computation; spacetime, QM
and relativity as what such observers perceive of the underlying computation
(vault `wiki/traditions/wolfram/`; check the "Wolfram JS shells" retrieval
trap noted in project memory before trusting any fetched source). Give the
observer a before-and-after from the start, then compare reach across Hoffman,
Kastrup and Wolfram in the named-assumption style.

RESUME CUE (unchanged):
"Resume C2A2 Formal: next thinker (Wolfram)."
Named assumptions: H1-H4, E1-E4, K1-K6 (K6 = B20; K1 never asserted), T1-T4.


## UPDATE 2026-12-10 19:45: Wolfram built; first loop closed; PRS-id convention (session 017aNtf6bVNL12xt42Ch7L2Q)
This session ran in the RC Karpathy Wiki Project chat, after a diversion on
how to visualize the relations among thinkers.

Tom, 19:14: (1) agrees that propositions here are a further compression of the
PRS narratives in the Narrative Connectome ("it does"); (2) "yes pls" to
recording PRS ids on axioms as they are written; (3) resume, Wolfram.

NEW CONVENTION: every axiom comment ends "Sources: PRS-nn, ..." (ids from the
thinker's `prs_triplets.md` in the vault). Greppable: `grep -n "Sources:"
Wolfram.thy`. Not yet back-filled on the eight earlier thinkers; their headers
and some axiom comments cite PRS ids in looser form.

- No existing theory file edited. `ROOT` gained two lines.
- NEW `Wolfram.thy` (imports Main): types `wob`, `wtime`; order `wle` (WT1,
  WT2); const `ruliad`; predicates `wbasic`, `observer`, `bounded`,
  `single_thread`, `wspatiotemporal`, `construct_of`, `irreducible`,
  `shortcuts`, `feels_time_pass`, `samples`, `near`, `objective_for`;
  definition `like_us` (observer, bounded, single thread); axioms WO1-WO12;
  definitions `wreach` (= near), `moved`. 9 theorems, 10 checks (4 models, 6
  countermodels). Sources used: vault wiki overview and PRS-04, 05, 06, 50,
  51, 59, 60, 61, 62. No fetched web source (so the "Wolfram JS shells" trap
  did not arise).
- NEW `C2A2_Integration_Wolfram.thy` (imports C2A2_Integration_Kastrup_Time,
  Wolfram; B20 in force). Functions `hw :: hob => wob`, `tw :: htime =>
  wtime`. NO new bridge axiom. Named assumptions W1 `hw_same_reach`, W2
  `agents_are_observers`, W3 `hw_same_fundamental`, W4 `hw_same_spacetime`,
  W5 `icons_are_constructs`, W6 `ruliad_is_mind_at_large`, W7
  `one_way_reach`, W8 `tw_keeps_order`. Theorems:
  `collision_over_what_is_fundamental` (W2+W3+an agent --> False),
  `collision_over_the_whole` (W6+K3+W2 --> False),
  `wolfram_makes_reach_mutual`, `collision_over_one_way_reach` (W1+W7 -->
  False), `every_loosening_is_a_move` (T1+W1+W8), `every_new_reach_is_a_move`,
  `spacetime_needs_an_observer_like_us` (W4). 7 theorems, 7 checks (5 models,
  2 countermodels); the three-way episode model is at hob = kob = wob = 3,
  htime = ktime = wtime = 2.
- Verified: first `isabelle build -D .` exit 0 (51 s), all proofs passing
  unchanged; then `isabelle build -c -D .` exit 0 (55 s) and log read:
  171 Nitpick calls in source = 90 models + 81 counterexamples; Wolfram 4 + 6,
  Wolfram integration 5 + 2. "spurious" appears 4 and 2 times in those two
  per-theory logs (the usual spurious-then-genuine pattern; lines not read one
  by one). `build_log` again printed "Unknown theories" after the incremental
  build and worked after `-c`. No negative control this round.
- Doc: new last section "Wolfram (built 2026-12-10, 19:40)" with axiom table
  (with Sources column), W1-W8 table, three collisions, three agreements, four
  questions. Written directly.
- Whiteboard of the thinker diagram (made this session):
  https://claude.ai/artifact/WpoNjVNiQPjAQMevVZV8nb

Waiting on Tom (in the doc):
- WO2: is "the ruliad is not an observer" Wolfram's, or leave open?
- WO11: should Wolfram's reach be mutual (collision 3 rests on it)?
- WO8: should the felt passage of time require the single thread too?
- Promote W5 (icons are constructs) to bridge B21?
- Still open from earlier: dissociation by degree; items listed at 18:00.

Possible later builds, not asked for: back-fill "Sources:" on the earlier
eight thinkers; a generated diagram page (ring + pair ledger) parsed from the
.thy files and `thm_deps`; "fundamental" as analogical (pros hen), now with
three senses in play (Hoffman, Kastrup, Wolfram).

RESUME CUE (replaces the earlier one):
"Resume C2A2 Formal: Wolfram rulings, then the next thinker."
Roster done: 9 of 15 (Levin, Loughran, MacIntyre, Friston, Stump, Carroll,
Hoffman, Kastrup, Wolfram). Remaining: McGilchrist, Hawkins, Arkani-Hamed,
Fredrickson, Rohr, Wright. Suggested next: Arkani-Hamed (the vault records a
homology question with Wolfram's observer restriction, PRS-50) or Hawkins.
Bridges: B1-B9, B11-B20 (B10 withdrawn). Next free: B21.
Named assumptions: H1-H4, E1-E4, K1-K6 (K6 = B20; K1 never to be asserted),
T1-T4, W1-W8.



## UPDATE 2026-12-10 19:50: PRS-Formal links back-filled and peeled out (session 017aNtf5WKJY1CTNbYKMFP7H)
Tom, 19:35: "Backfill work: matching all PRS triplets (linked) to all formal
propositions in all thinkers before wolfram. Let's peel all those out,
including W, into a separate PRS-Formal Links Doc."

- NO theory file was edited. The build was not re-run (nothing it reads changed).
  The "Sources:" notes in `Wolfram.thy` were LEFT IN PLACE; Claude's reading of
  "peel out" is that the links now live in their own doc and the earlier eight
  .thy files do not get "Sources:" comments. Not confirmed by Tom.
- NEW doc (review surface): https://claude.ai/artifact/8p94DHzLEfRNNtfERHw95b
  "C2A2 Formal: PRS-Formal links". It is an IMPORT of a generated file and does
  not update itself.
- NEW folder `~/C2A2-Formal/prs-formal-links/` (read its README first):
  `prs_formal_links_map.txt` (the only hand-written data: one row per
  proposition, with the PRS ids it compresses and the PRS ids that qualify or
  contest it), `findings.md` (hand-written section), `parse.py`, `gen.py`,
  `build.py`, and the generated `PRS_FORMAL_LINKS.md`, `prs_formal_links.json`,
  `trip.json`. Regenerated on the Mini and compared byte for byte with the
  copy the doc was made from: identical.
- Scope: 9 thinkers, 785 triplets, vault commit bfdbd14 (origin/main at the
  time). 124 thinker propositions + 50 bridges and named assumptions listed;
  152 of 174 have a PRS source. All 142 theorems are listed with what each
  rests on, read from the proof text by script (NOT Isabelle's `thm_deps`).
  Triplets: 201 compressed, 29 qualify or contest only, 555 no counterpart.
- Links are GitHub permalinks pinned to the commit, to the triplet's own line
  (`...prs_triplets.md?plain=1#L<n>`). Raw content at that commit was fetched
  and two line numbers checked; the blob page itself returned 403 to the cloud
  sandbox, so the rendered link was NOT opened in a browser.
- Checked by script: every PRS id exists in the vault; line numbers match the
  files at the commit; every id already cited in `Wolfram.thy` is kept; every
  axiom and definition in every .thy file has a row (three Loughran
  definitions, WT1/WT2 and K6 were missing on the first pass and were added).
- NOT checked: the matches themselves. They are Claude's reading; about 150
  triplets were read in full, the rest from Label/Problem/Solution excerpts.

Findings put to Tom in the doc ("What the matching shows"), none ruled on:
1. Levin PRS-129 contests LV4 and LV6 (coupling necessary, not sufficient; a
   well-coupled tumour with the wrong setpoint). PRS-166, PRS-55 qualify LV4, LV5.
2. Carroll PRS-14, 62, 90 (Hilbert space fundamental, spacetime derived) bear
   against assumption H2, on which `collision_over_spacetime` rests.
3. Carroll PRS-41 (List: supervenience without reducibility) bears against E1.
4. Kastrup PRS-37, 70, 76 against flat dissociation (KA3); PRS-97 against KA6.
5. Friston PRS-34 (planning marks true agents): the theory has no planning.
6. Hoffman PRS-13, 21, 22 against HO4; Wolfram PRS-12, 41 for adding the
   single thread to WO8.
7. Six Loughran propositions and bridges B7, B12, B13 have no triplet: the
   Loughran PRS file does not record the wager, wholeheartedness, advancement
   or dignity. Suggested: write the 9-10 December rulings up as triplets.
8. Largest uncovered doctrines (candidates for next axioms) are listed there;
   Levin's Platonic space is the biggest.

Convention from here on (proposed): when a thinker is added, add its rows to
`prs_formal_links_map.txt` and regenerate, in place of "Sources:" comments.
Rohr, Wright and the other remaining thinkers are not in the map yet.

RESUME CUE (unchanged):
"Resume C2A2 Formal: Wolfram rulings, then the next thinker."



## UPDATE 2026-12-11 14:05: Wolfram rulings applied; Arkani-Hamed built, v0.4 (session 017aNtf8GKWPWy1B6SrXn6Ej)
Tom, 13:33: "per your rec, x 4. A-H next". The four recommendations were:
keep WO2; keep WO11; add the single thread to WO8; W5 stays a named
assumption (no B21).

- Backup first: `_backup_2026-12-11_1335/` (all .thy, ROOT, HANDOFF.md).
- `Wolfram.thy` EDITED: WO8 is now `feels_time_pass a <-> like_us a` (Sources
  now PRS-12, 41, 59, 62). New theorem `felt_time_needs_the_single_thread`.
  The countermodel "feels_time_pass --> like_us" (now a theorem's content) was
  replaced by "observer and bounded --> feels_time_pass" (does not follow).
  Incremental build exit 0 before anything else was touched.
- NEW `Arkani_Hamed.thy` (imports Main): types `aob`, `atheory`; predicates
  `geom`, `abasic`, `aspatiotemporal`, `observable`, `standard_input`,
  `derived_from`, `observer_indexed`, `inevitable`, `candidate`, `fits_data`,
  `awarranted`; axioms AH1-AH9. NO time index (time order is a derived thing
  for him). 7 theorems, 10 checks (4 models, 6 countermodels). Sources: vault
  wiki overview, active question 11 / FINDING-061, and PRS-01..07, 09, 13,
  21, 22, 23, 27, 34, 35 read from Label and Solution lines ONLY (Problem and
  Resource lines not read). No "Sources:" comments in the file; the links
  live in the map.
- NEW `C2A2_Integration_Arkani_Hamed.thy` (imports C2A2_Integration_Wolfram,
  Arkani_Hamed). Functions `wa :: wob => aob`, `ha :: hob => aob` (note: `wa`
  maps from Wolfram's things directly, not through Hoffman's index). NO new
  bridge. Named assumptions A1 `wa_same_spacetime`, A2
  `constructs_vary_with_the_observer`, A3 `wa_same_fundamental`, A4
  `ruliad_is_a_geometry`, A5 `ha_same_spacetime`, A6
  `icons_vary_with_the_agent`, A7 `ha_same_fundamental`, A8
  `geometries_are_agents`. Theorems: `collision_over_the_onlooker_wolfram`
  (A1+A2+something in spacetime --> False),
  `collision_over_the_onlooker_hoffman` (A5+A6), 
  `spacetime_is_derived_on_both_readings` (A1),
  `the_ruliad_would_answer_what_is_fundamental` (A3+A4),
  `physics_from_consciousness` (A7+A8). 5 theorems, 8 checks (5 models, 3
  countermodels).
- `ROOT` gained two lines.
- Verified: `isabelle build -c -D .` exit 0 (71 s). Source counts: 155
  theorems, 189 nitpick calls = 99 satisfy + 90 countermodel. build_log read
  for three theories only: Wolfram 4 models + 6 counterexamples;
  Arkani_Hamed 4 + 6; C2A2_Integration_Arkani_Hamed 5 + 3; these match the
  source. "spurious" appears 5, 0, 2 times (lines not read one by one). All
  proofs passed on the first build. No negative control this round.
- Doc: two new last sections, "Wolfram rulings applied (2026-12-11, 13:33)"
  and "Arkani-Hamed (built 2026-12-11, 13:55)". Written directly. The older
  Wolfram section's own WO8 row was NOT edited.
- PRS-Formal links: `prs_formal_links_map.txt` gained `@arkanihamed` (AH1-AH9
  and one theorem) and A1-A8 under bridges; WO8 row updated. `parse.py`,
  `gen.py`, `build.py` now list ten thinkers. Regenerated without errors
  against vault origin/main 1ca531e (821 triplets, 134 thinker propositions,
  127 sourced). Backup in `prs-formal-links/_backup_2026-12-11/`.
  NOT DONE: the Claude doc (8p94DHzLEfRNNtfERHw95b) was not re-imported, so
  it still shows nine thinkers at bfdbd14. `findings.md` still says
  Wolfram.thy cites nine triplets (it now cites eleven). The vault's
  Arkani-Hamed file has PRS-10 twice and PRS-20 out of order; the parser
  counted 36 blocks and raised no error, not looked into further.

Waiting on Tom (in the doc, "Questions for Tom" under Arkani-Hamed):
- AH7: is "nothing read off a geometry varies with who is looking" fair to
  him? Both collisions rest on it; it comes from FINDING-061, not from him.
- A2/A6: does "what an observer makes of its sample" mean "varies with the
  observer"? The crux of both collisions.
- AH9: fit to data required (PRS-27), or can inevitability alone warrant
  (PRS-04)?
- AH2: carry the program's thesis as an axiom?
- A8: keep named, or promote to B21? (Claude: keep named.)
- Still open from earlier: "peel out" reading unconfirmed; the eight matching
  findings of 12-10; dissociation by degree; items listed 12-10 18:00.

Possible later builds, not asked for: Arkani-Hamed against Carroll (the
vault's paired epistemology entry PRS-27 sits beside Carroll's CA7, and
Carroll PRS-14, 62, 90 on derived spacetime); re-import of the links doc.

RESUME CUE (replaces the earlier one):
"Resume C2A2 Formal: Arkani-Hamed rulings, then the next thinker."
Roster done: 10 of 15 (Levin, Loughran, MacIntyre, Friston, Stump, Carroll,
Hoffman, Kastrup, Wolfram, Arkani-Hamed). Remaining: McGilchrist, Hawkins,
Fredrickson, Rohr, Wright. Suggested next: Hawkins.
Bridges: B1-B9, B11-B20 (B10 withdrawn). Next free: B21.
Named assumptions: H1-H4, E1-E4, K1-K6 (K6 = B20; K1 never to be asserted),
T1-T4, W1-W8, A1-A8.
- 2026-12-13 Fredrickson (11/15) checked, see Fredrickson_check_results.md: draft T1-T8 prove as written, but all 7 nitpick checks give "none" (nat time is outside Nitpick's fragment, no card setting helps), so Fredrickson.thy (renamed: frag, frtime [time clashed silently with Loughran], snake_case, FRH1/FRH2, descriptive theorem names) replaces them with 7 Isabelle-proved models via fr_model; builds exit 0, M1-M7 as predicted; broken copies B1-B4, B6 fail as they should (B2 hangs on T4 until the 120 s timeout), B5 (added contradiction) is NOT caught, so new axioms must also go into fr_model; joint load with all 22 ROOT theories + McGilchrist clean, no clashes; not in ROOT, rulings 1-5 open for Tom.
- 2026-12-13 (later) Fredrickson revised after Tom chose to keep nat time: axioms now stated once as fr_model (single axiom FR; FR1a-FR6 derived lemmas, same names), ML check at end of file fails the build on any other axiom; builds exit 0; 8 broken copies all fail (contradiction inside fr_model breaks M1-M7, separate contradictory axiom trips the check, so the B5 gap is closed); joint load clean; T1-T8 and M1-M7 unchanged; first version kept in Fredrickson_checks/; house-style departure (axioms in a definition) noted by Tom, no objection, on his current understanding (not a firm ruling).
- 2026-12-13 RULINGS_LEDGER.md: every open ruling from HANDOFF and the McGilchrist/Fredrickson notes in one place, tagged Free / Together (strict vs graded) / Before <bridge or integration>; nothing in it blocks drafting Hawkins, Rohr or Wright; the accounting doc was not read.
- 2026-12-13 Hawkins (12/15) checked, see Hawkins_check_results.md: draft does not parse (variable o is HOL composition); with o->x only, T1-T6 prove with draft methods and M1-M6 all genuine as predicted (no nat, so Nitpick works; no Fredrickson model needed); Hawkins.thy (hw prefix; hwpart/hwactive/hwcandidate/hwunderstands avoid Levin/Friston/Arkani-Hamed/McGilchrist clashes; HWH1; descriptive theorem names) builds exit 0; broken copies B1-B6 all fail as they should incl. added contradiction, but B2 hangs on components_anchored metis to timeout (blast tested as fast-failing alternative, NOT applied); joint load with 22 ROOT theories + McGilchrist + Fredrickson + Hawkins clean; not in ROOT; rulings 1-4 open for Tom.
- 2026-12-14 Hawkins: T6 components_anchored switched to `using HW1 HW6 by blast` (Tom's yes); Hawkins.thy exit 0, B2c (HW1 weakened) now fails in ~7 s with no hang, joint load still clean.
- 2026-12-14 Rohr (13/15) drafted here (no cloud draft) and checked, see Rohr_notes.md + Rohr_check_results.md: Rohr.thy (roob; RO1-RO7; mystic def; optional ROH1 descent_required) builds exit 0, 5 theorems, M1-M7 as predicted, probe finds a non-empty model; blast hung on 3 theorems in broken copies so switched to simp (fails fast); broken copies B1-B9 all fail correctly incl. added contradiction; joint load with 22 ROOT + McGilchrist + Fredrickson + Hawkins + Rohr clean (types asserted in the build); not in ROOT; rulings 1-5 open (gate vs gradient, ROH1, transcendence/God term, HOL univocity bias, exclusion).
- 2026-12-14 Wright (14/15) drafted here and checked, see Wright_notes.md + Wright_check_results.md: Wright.thy (wrag, wrclaim; WR1-WR7; faithful_improv def; optional WRH1 narrative_adjudicates) builds exit 0, 6 theorems, M1-M8 as predicted, probe finds a non-empty model; simp could not prove two theorems so meson used (fails fast); broken copy B9 exposed that nothing pinned faithful_improv, so theorem faithful_improvisation_neither_repeats_nor_departs added; B1-B10 all fail correctly; joint load with 22 ROOT + McGilchrist + Fredrickson + Hawkins + Rohr + Wright clean; not in ROOT; rulings 1-4 open. Roster: all 15 drafted (the 10 listed at 2026-12-11 plus McGilchrist, Fredrickson, Hawkins, Rohr, Wright). Ordinals in file headers disagree (McGilchrist and Arkani-Hamed are both called 10th, so Rohr "13th" and Wright "14th" are off by one); not relabelled.
RESUME CUE (2026-12-14, replaces earlier): "Resume C2A2 Formal: all 15 thinkers drafted and checked; next is rulings (RULINGS_LEDGER.md plus Hawkins/Rohr/Wright notes), adding McGilchrist..Wright to ROOT, and integration bridges (Rohr-Wright reading tension, Rohr-Stump univocity)." Ledger not yet updated with Hawkins, Rohr, Wright rulings.
- 2026-12-14 Chris Fields (16th) checked here, see Fields_check_results.md: draft arrived as tarball (sha verified), renamed Chris_Fields.thy (not Fields.thy: clashes with HOL.Fields); builds exit 0, T1-T6 prove unchanged, M1-M8 (9 checks) genuine as predicted, probe non-empty; broken FD1/FD2/FD6 fail T1-3/T1/T4; joint load (22 ROOT + McG..Wright + Chris_Fields) clean, names matched to Friston/Levin/Hoffman/Wolfram as comments only (no bridge; Friston-Fields FEP scope disagree; Levin has no free-lunch const); H3 added to Loughran.thy as observer_relative_lunch over new local types lstand/lform (backup _backup_2026-12-14_1640), C2A2_Formal rebuilt exit 0; not in ROOT; open: theory name, Loughran H3 vocabulary.
- 2026-12-14 (later, Tom): Chris_Fields.thy renamed Fields_Anthropic_FEP.thy (name beyond author; FD1 core); Loughran H3 re-indexed by time and person (free_at_once :: lform => bool; free_for/agentic_for :: time => person => lform => bool; lstand dropped; earlier version in _backup_2026-12-14_1640/Loughran_H3_lstand.thy); C2A2_Formal exit 0, joint load exit 0; open: whether Fields_Anthropic_FEP H3 should also take person/time.
- 2026-12-14 (later, Tom: "B per your rec; person as subset of system, then system"): Fields_Anthropic_FEP_Time.thy added (imports base, base untouched): ftime, FPerson :: fsys => bool, ObserverRelativeLunchAt (system at a time) and ...Persons, theorem persons_case_gives_systems_case; builds exit 0, MT1-MT4 genuine, broken BT1 fails, joint load exit 0; not in ROOT; no bridge to Loughran H3.
- 2026-12-14 (later, Tom: "build B21"): C2A2_Integration_Fields.thy, B21a-c one-way Loughran -> Fields, persons only (pf/tf/lf maps; lf not onto, so free_at_once does not carry; no order on ftime); theorem loughran_lunch_gives_fields_persons_lunch (+ Fields FreeFor Whole); J1 joint consistency (M7 across bridge) genuine, J2-J4 one-way checks genuine; broken B21b/B21c fail theorem; joint load exit 0; not in ROOT. Bridges: B1-B9, B11-B21 (B10 withdrawn). Next free: B22. Ledger not updated.
- 2026-12-14 (later, Tom): same-FEP postulate, C2A2_Integration_SameFEP.thy (imports C2A2_Integration_Friston + Fields_Anthropic_FEP; NO axioms): SF1 same principle (MinimizesVFE ~ conforms), SF2 same scope (WeaklyCoupled+ManyDOF ~ persists), SF3 commuting maps ff/la with fs; results: goal-pursuers have ManyDOF (SF2+SF3; recovers Levin "sufficiently complex"), +LV1 every agent complex, pursuit = minimizing (SF1+SF3), FR1/FD4 agree; N1 consistent, N2-N5 not forced (anthropic FD1 untouched, complexity rests on SF2 alone); broken BSF2 fails the 2 complexity theorems; joint exit 0; not in ROOT.
- 2026-12-14 (later, Tom: "Assert it as fact. Fields's anthropic FEP is precisely everyone else's FEP"): C2A2_Integration_FEP.thy, B22-B24 = SF1-SF3, B25a Observable(some e) <-> persists(ff s), B25b Sustainable(some e) <-> conforms(ff s); results: goal-pursuers observable, sustainable, in Fields window; observable => ManyDOF and minimizes somewhere; sustainable = minimizing; K1 joint consistent, K2-K7 genuine (LV1 not forced, env index matters, triviality answer survives); metis/blast hung in broken copies, rewritten stepwise, B25a/B25b broken fail fast; joint exit 0; not in ROOT. Bridges: B1-B9, B11-B25 (B10 withdrawn). Next free: B26. RULINGS_LEDGER not updated.
- 2026-12-14 (later, Tom: "Let's try it, yes"): C2A2_Nested_Observation.thy (imports C2A2_Integration_FEP; NO axioms): NO1-NO8 CRm hypotheses (one content at floor, plural floor, valence from interaction, valence-led coupling, reciprocal union, observing changes all but top, top plural-in-unity, NO8 bond-as-third open) + links NL_Friston/NL_Levin/NL_Fields; proved H3 from NO6+NO7, FR8 union, LV4 union transforms, lasting observers observable; C1/C2 consistent (C2 = everything jointly), X1-X5 non-triviality; first NL_Levin inconsistent (mutual joined => self-part), fixed to whole's network; Nitpick nob x nob scope limit traced; broken BNO6/BNLF fail fast; joint exit 0; not in ROOT.
- 2026-12-14 (later): Nested_Observation_notes.md records the conversation behind C2A2_Nested_Observation.thy (Hoffman Q1-Q3, icons as observations, content/valence answer to triviality, binding by interaction, valence-responsive coupling, reciprocity ruling, plural floor and De Trinitate, personhood as spectrum, valence = CRm not Hoffman) plus open questions.
- 2026-12-14 (later): stale Fields text fixed (comments only): Fields_Anthropic_FEP.thy Friston scope note marked superseded by B22-B25 and Loughran match notes B21; Fields_check_results.md name-match line marked superseded; Loughran.thy and Fields_Anthropic_FEP_Time.thy "no bridge" text now points to B21; Fields_draft_notes.md gets a superseded-in-part header. Rebuilt: C2A2_Formal exit 0 (87 s), joint load exit 0 (128 s).
RESUME CUE (2026-12-14, replaces earlier): "Resume C2A2 Formal: 16 thinkers checked (Fields added 2026-12-14 as Fields_Anthropic_FEP.thy, plus _Time). Read the HANDOFF.md tail, Fields_check_results.md and Nested_Observation_notes.md. Built today, none in ROOT: Fields_Anthropic_FEP(_Time), C2A2_Integration_Fields (B21), C2A2_Integration_SameFEP (hypotheses), C2A2_Integration_FEP (B22-B25 asserted), C2A2_Nested_Observation (NO1-NO8 hypotheses, no axioms). Next: (1) add McGilchrist, Fredrickson, Hawkins, Rohr, Wright and the six Fields-day files to ROOT (Fredrickson needs timeout 300; scratch session list in Fields_checks/ROOT.scratch_build); (2) RULINGS_LEDGER: add Hawkins, Rohr, Wright and today's Fields rulings; (3) B21-to-MacIntyre joint check; (4) open questions in Nested_Observation_notes.md (bond as third, Hoffman Q1/Q2 formal, Kastrup fork). Bridges: B1-B9, B11-B25 (B10 withdrawn). Next free: B26."
- 2026-12-14 (resume session): (1) ROOT now holds McGilchrist, Fredrickson, Hawkins, Rohr, Wright + the six Fields-day files (33 theories); `build -c -D .` exit 0 (2m05s); all 62 Nitpick calls in the 11 added files carry expect=, so exit 0 asserts them (build_log blank); ROOT backup `_backup_2026-12-14_resume/`. (2) RULINGS_LEDGER: Hawkins/Rohr/Wright were already in (12-14 update); new section 7 "Fields day" (settled list + 10 open items); section 5 ROOT row marked done. (3) B21-to-MacIntyre: scratch `Fields_checks/b21m/`, exit 0, J-M1 joint satisfiable, J-M2 H3 not forced, J-M3 B7 order does not reach ftime; negative control fails correctly. (4) Nested_Observation open questions: not built; recommendations put to Tom in chat, awaiting rulings.
RESUME CUE (2026-12-14 resume, replaces earlier): "Resume C2A2 Formal: 16 thinkers, all in ROOT (33 theories, exit 0). B21-MacIntyre joint check done. Waiting on Tom: Nested_Observation open questions (NO8 bond, self-similarity, Hoffman Q1/Q2 formal, Kastrup fork, assert any NO as B26) and RULINGS_LEDGER sections 0-2 and 7. Suggested next build: Rohr-Wright pilot bridge with both readings as named assumptions. Bridges: B1-B9, B11-B25 (B10 withdrawn). Next free: B26."
- 2026-12-14 (resume, later; Tom: "Yes, per your recs"): rulings recorded in RULINGS_LEDGER section 7 and Nested_Observation_notes.md (NO8 open; self-similarity unstated; Q2 parked until papers read; Kastrup fork with section 1; no NO hypothesis asserted). Q1 built: C2A2_Hoffman_Informative.thy (no axiom; iform, HF1, RulesOut; theorem informative_but_not_veridical = Islands+LocalSearch+HF1 => two distinct shaped interfaces are non-veridical yet exclude a form between them); scratch Fields_checks/hfi exit 0; Q1-M1..M4 genuine; broken BHF1a/BHF1b fail fast; not in ROOT.
RESUME CUE (2026-12-14 resume, replaces earlier): "Resume C2A2 Formal: 16 thinkers in ROOT (33 theories). B21-MacIntyre checked. Q1 built as C2A2_Hoffman_Informative.thy (not in ROOT). Nested-observation rulings recorded. Next suggested: Rohr-Wright pilot bridge with both readings as named assumptions; then ledger sections 0-2. Bridges: B1-B9, B11-B25 (B10 withdrawn). Next free: B26."
- 2026-12-15 Second pass, step 1 (Tom: "Yes, start step 1"): PRS-Formal links map extended from 10 to 16 thinkers and re-run against vault origin/main 7584211. Six new sections transcribed by new `prs-formal-links/inline_rows.py` from the PRS ids the theory files cite in comments (no new matching judgment); ids checked stable since draft commit 0fe6592c (labels identical for all five; Fields absent then, labels checked by eye). gen.py ERRORS 0. Totals: 1319 triplets, 294 compressed, 29 qualify only, 996 unlinked; 203 propositions, 178 sourced. New `reading_list.py` writes `SECOND_PASS_READING_LIST.md` (996 rows). Correction to what I told Tom on 12-15: the ~500 extra triplets are the six new thinkers' files, NOT new vault material; for the first ten only 5 triplets are new since bfdbd14 (Stump 53, Carroll 123-126). NOT DONE: Fields-day bridges (B21-B25, SF, NO, HF1) not added to @bridges; Claude doc 8p94DHzLEfRNNtfERHw95b not re-imported; findings.md still written for ten. Backup: prs-formal-links/_backup_2026-12-15/.
RESUME CUE (2026-12-15, replaces earlier): "Resume C2A2 Formal second pass: step 1 done (map at 16 thinkers, SECOND_PASS_READING_LIST.md). Next: step 2, triage the reading list per thinker under the three tests (already provable -> theorem; new first-principles -> axiom with model check and broken copy; empirical/applied -> stays out), calls into RULINGS_LEDGER new section. Start with the six never-matched thinkers. Bridges: B1-B9, B11-B25 (B10 withdrawn). Next free: B26."
- 2026-12-15 Second pass, step 2 (Tom: "Yes, start step 2"): six never-matched thinkers triaged by five subagents under `second_pass/BRIEF.md` (each unlinked triplet read in full, classes C/Q/T/A/X/O). 418 rows: C24 Q55 T3 A20 X46 O270. `second_pass/merge_triage.py` validated all (row ids/order vs reading list, known proposition ids; guard tested failing) and applied 103 C/Q links to the map (backup `prs_formal_links_map.txt.bak_2026-12-15_1550`). Regenerated: 16 thinkers, 1319 triplets, 316 compressed, 84 qualify only, 919 unlinked. Fixes: inline_rows.py had credited Fredrickson's own PRS-36..38 to Rohr (possessive-name guess, removed); map row corrected; Rohr PRS-36, 38 (hidden by that link) triaged by Claude as O. Override: Rohr PRS-126 C->Q. Incident: a test of merge_triage.py wrote to the live map through a symlink; restored from its backup within the minute, verified. Outputs: `second_pass/SECOND_PASS_CANDIDATES.md`; RULINGS_LEDGER section 8 (8 axiom candidates, ALL with a call; 12 possible mis-statements; backup second_pass/RULINGS_LEDGER.bak_2026-12-15.md). Theorem candidates MG-T1, FR-T1, RO-T1 need no ruling. NOT DONE: no .thy edited, no build; Claude doc not re-imported; first-ten thinkers not re-triaged (their 576 unlinked were read from first lines only in the first pass); Fields-day bridges still absent from the map.
RESUME CUE (2026-12-15, replaces earlier): "Resume C2A2 Formal second pass: step 2 done for the six never-matched thinkers (second_pass/SECOND_PASS_CANDIDATES.md, RULINGS_LEDGER section 8). Waiting on Tom: 8a axiom calls (8 candidates). Next without a ruling: prove MG-T1, FR-T1, RO-T1 in their theories and rebuild ROOT; then decide whether to run the same triage on the first ten thinkers (576 unlinked). Bridges: B1-B9, B11-B25 (B10 withdrawn). Next free: B26."
- 2026-12-15 Second pass, theorem candidates proved (Tom: "Yes, prove them"): McGilchrist.thy +something_real_is_never_disclosed_in_LH (MG4a MG4b MG5); Fredrickson.thy +the_positive_are_not_narrowed (FR1a FR1c), +resonance_narrows_neither (resonance_broadens_both FR1c); Rohr.thy +the_excluded_still_bear_the_pattern (RO1 RO3). No axioms, no ROOT change. Scratch builds second_pass/build/: each theory alone exit 0; broken copies fail at the new theorem's own line (BMG MG5 weakened -> line 109; BRO RO3 weakened -> line 99; BFR fr_model FR1c conjunct dropped failed earlier at lemma FR1c so not attributable, BFR2 = FR1c removed from both proofs -> lines 134, 138). Full `isabelle build -c -D .` exit 0 (1m36s). Backups _backup_2026-12-15_secondpass/. Map: three theorem rows added (PRS mcg 67, fr 55, rohr 96), regenerated. Theory headers still say "links map NOT updated" (stale; ledger 8b housekeeping, not edited).
RESUME CUE (2026-12-15, replaces earlier): "Resume C2A2 Formal second pass: six never-matched thinkers triaged; MG-T1, FR-T1, RO-T1 proved and built (33 theories, exit 0). Waiting on Tom: RULINGS_LEDGER 8a (8 axiom candidates, all calls) and 8b. Open choice: run the same full-read triage on the first ten thinkers (576 unlinked, read from first lines in the first pass). Bridges: B1-B9, B11-B25 (B10 withdrawn). Next free: B26."
- 2026-12-15 (evening) Second pass, first ten thinkers (Tom: run it with the same checks; no axioms without his ruling; candidates in the ledger; no commit or push). merge_triage.py extended to the ten + `bridges:<id>` props (credited as thinker:n in the bridge row); guards tested on a scratch map via MAP env, live map checksum unchanged. 7 agents under BRIEF.md + BRIEF_TEN.md; all 10 TSVs row-count = list, ERRORS 0. 580 rows: C12 Q39 T0 A24 X102 O403. Override: Friston PRS-79 C->Q. 66 links applied (backup prs_formal_links_map.txt.bak_2026-12-15_1832); regenerated: 1319 triplets, 331 compressed, 123 qualify, 865 unlinked. No T, so no .thy edited and no rebuild (last full build exit 0 this afternoon). RULINGS_LEDGER section 9 (8 axiom candidates, all calls; 19 mis-statements, heaviest Carroll CA1 vs Many-Worlds); backup second_pass/RULINGS_LEDGER.bak_2026-12-15_ten.md. Candidates sheet extended. Nothing committed or pushed (C2A2-Formal is outside the wiki repo).
RESUME CUE (2026-12-15 evening, replaces earlier): "Resume C2A2 Formal: second pass complete for all 16 thinkers (998 triplets read in full; second_pass/SECOND_PASS_CANDIDATES.md). Waiting on Tom: RULINGS_LEDGER 8a + 9a (16 axiom candidates, all calls) and 8b + 9b (31 possible mis-statements; Carroll CA1 heaviest). Not done: Fields-day bridges absent from the links map; Claude links doc not re-imported; findings.md still written for ten. Bridges: B1-B9, B11-B25 (B10 withdrawn). Next free: B26."
- 2026-12-16 Status check (Tom: "add the new theory to ROOT, then a comprehensive status check"). C2A2_Hoffman_Informative added to ROOT (backup _backup_2026-12-16_status/); clean build exit 0, 2m00s, 34 theories; 257/257 Nitpick calls carry expect; no sorry; bridges verified in files B1-B9, B11-B25. Report: STATUS_2026-12-16.md (inventory, timeline, open rulings by section, stale items, risks incl. no git). Memory entry added in the wiki project's memory: folder location + "HANDOFF tail beats pasted cue".
RESUME CUE (2026-12-16, replaces earlier): "Resume C2A2 Formal: read STATUS_2026-12-16.md, then the HANDOFF tail. 34 theories in ROOT, exit 0. Waiting on Tom: ledger 1 + 1b (cross-cutting), Carroll CA1 (9b), 8a/9a (16 axiom candidates), rest of 2, 8b/9b. Next without a ruling: Rohr-Wright pilot (both readings named), housekeeping (stale headers, Fields-day props in links map, links doc re-import). Bridges: B1-B9, B11-B25 (B10 withdrawn). Next free: B26."
- 2026-12-16 Version control (Tom: "Yes, the private GH repo"). Time Machine found to have NO destination, so the folder had no off-disk copy. `git init -b main`; .gitignore (__pycache__, *.pyc, prs-formal-links/state.pkl, .DS_Store); 536 files scanned for the personal address and API keys (none); commit 817286a; `gh repo create tloughran/C2A2-Formal --private`; pushed; remote verified PRIVATE, HEAD matches, 536 files. Pushes still need Tom's sign-off (no-blind-push rule); the pre-push check here is a clean `isabelle build -c -D .` exit 0. Author identity = global git config (nd.edu address).
- 2026-12-16 Backups (wiki-project session). Time Machine now backs up to encrypted `TM Backup` volume on H-Drive; nightly restic->rclone->Google Drive offsite backup (launchd `com.tomloughran.offsite-backup`, 01:30) includes this folder. STATUS_2026-12-16.md risk line marked resolved (0ec7269, pushed after clean build exit 0, 1m43s).
RESUME CUE (2026-12-16 evening, replaces earlier): "Resume C2A2 Formal: rulings walkthrough with Tom. Read STATUS_2026-12-16.md, then RULINGS_LEDGER sections 9b (start with Carroll CA1 vs Many-Worlds), 8b, 8a/9a (16 axiom candidates, each with a call), 1 + 1b, rest of 2. One ruling at a time, plain language, rec first; record each in the ledger with date. 34 theories in ROOT, exit 0; HEAD = origin/main. Bridges: B1-B9, B11-B25 (B10 withdrawn). Next free: B26."
