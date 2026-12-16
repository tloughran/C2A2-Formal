# McGilchrist: second-pass triage (2026-12-15)

Theory: `McGilchrist.thy`. Notes: `McGilchrist_draft_notes.md`, `McGilchrist_check_results.md`.
Reading list: 78 unlinked triplets. TSV rows: 78 (same order as the list; checked by diff).
Nothing edited outside `second_pass/`. Isabelle not run.

## Counts by class

| class | n |
|---|---|
| C | 7 (PRS-09, 10, 17, 32, 56, 90, 99) |
| Q | 7 (PRS-18, 22, 25, 41, 48, 83, 88) |
| T | 1 (PRS-67) |
| A | 1 (PRS-13) |
| X | 6 (PRS-08, 14, 59, 63, 84, 95) |
| O | 56 |
| total | 78 |

The O share is high because about half of his triplets describe reception, events, metadata,
C2A2 design patterns, or announced-but-unheard recordings (PRS-19, 23, 26-33, 37, 39, 68-80, 100).

## T candidates

**T1: Something real is never disclosed in the left-hemisphere mode.** (PRS-67; also bears on PRS-83, 99)

- Plain words: there is at least one real thing (a value) that no one ever receives with the left
  hemisphere leading. Read with "computation is the left-hemisphere mode", this is PRS-67's
  "reality exceeds computation": the computational mode does not exhaust the real.
- Rough HOL: `∃x. mgreal x ∧ (∀a. ¬ disclosed a LH x)`
- Expected proof: MG4b gives a value x; MG4a makes it real; MG5 says any disclosure of it is RH;
  `mgmode.distinct` rules out LH. Should go by `metis MG4a MG4b MG5 mgmode.distinct(1)`.
- Caveat: the link "computation = LH re-presentation" is a bridge assumption (the Wolfram bridge in
  the notes), not in this theory. The theorem itself needs no new constant.

## A candidates

**A1: To perceive (with the right hemisphere leading) is to participate.** (PRS-13; also PRS-09, 56, 22) **CALL**

- Plain words: whatever shows up for someone with the right hemisphere leading, they take part in;
  RH disclosure is an encounter, not reading a dial. This is his stated line against Kastrup's
  dashboard (PRS-13, "to perceive is to participate in reality") and Hoffman's padded cell (PRS-56).
- Rough HOL: `disclosed a RH x ⟶ participates a x`
- New constants: none (`participates` already exists, used only in MG8).
- CALL: the constant `participates` is glossed "a takes part in x, bodily"; if that gloss holds,
  A1 plus MGH1 means no AI system ever receives an RH disclosure, which settles the AI limit by a
  route other than the pending "AI as self-referring" ruling and so bears on FLAG-026, and it also
  forces a reading onto the McGilchrist-Hoffman bridge (Hoffman's non-icon access would become
  bodily participation). Tom should decide whether "participates" is bodily, and whether A1 is
  wanted at all given that MG8 already carries the participation idea for understanding.

## C/Q links I was unsure of

- **PRS-09 (C MG4a MG5):** the value part is covered, but "in every genuine encounter both
  participants are changed" is not; it is support for A1 more than for MG4a. Could be Q.
- **PRS-10 (C MG8 ai_disembodied):** the triplet is about membership in a tradition, read here as
  understanding. It asserts MGH1 unconditionally; the theory keeps MGH1 optional (ledger, MGH1 ruling).
- **PRS-32 (C MG4a):** the Solution is a citation choice; only the Resource makes the claim.
- **PRS-48 (Q MG3):** depends on persons counting as `living_whole`; the theory never says so.
  Speculative attribution in the vault.
- **PRS-88 (Q the_self_referring_live_on_others_attention):** follows the map's own placement of
  PRS-34 and 81 on that theorem; like them, it reaches AI only through the open
  "AI as self-referring" ruling.
- **PRS-90, 99 (C):** both are retellings with Speculative/Medium confidence; the Resource line is
  what is compressed.
- **PRS-18, 22 (Q):** both bear on rulings already in the ledger ("AI as self-referring", MGH1).
  Not re-raised.
- **PRS-14 (X):** the header lists "No time index" as not formalized but gives no reason. Treated as X;
  if that is too generous it is O (scope), not A.
- **PRS-82 (O):** the resistance principle ("nothing creative comes into being without resistance")
  is a principle of his, but it is the stated ground of MGH2 (PRS-54, 94) and would need two new
  constants; declined as A under the strictness rule.

## Possible mis-statements in the theory

1. **MG5 / `mgvalue` is undifferentiated.** PRS-58 records his distinction between *value* and
   *values*, and PRS-83 gives Scheler's hierarchy, where the lowest tier (pleasure, utility) is
   self-centred and only the higher tiers are relational. If utility counts as an `mgvalue`, MG5
   ("value is disclosed only under RH") says more than he does: utility values look LH-accessible on
   his own account. Suggest glossing `mgvalue` as value in the higher, relational sense
   (the good, the beautiful, the true, the holy), which matches MG4a's comment.
2. **MG7's comment is stronger than its formula.** The comment says a self-referring system
   "attends only in LH, to its own re-presentations"; the formula restricts `disclosed`, not
   `attends`, and nothing formal says "to its own re-presentations". PRS-55 ("can only produce
   repeats of what it already knows") and PRS-18 lean on the stronger reading. (The check results
   already noted the attends/disclosed gap for M5.)
3. **`participates` gloss.** The comment "bodily" is not enforced: nothing says
   `participates a x ⟶ embodied a`. MG8 states both conjuncts separately, so the theory is fine as is,
   but A1 would make the gloss matter (see the CALL).
