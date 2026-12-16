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
