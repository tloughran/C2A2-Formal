# Arkani-Hamed: second-pass triage (2026-12-15)

20 triplets listed, 20 rows in `arkanihamed_triage.tsv`. `merge_triage.py arkanihamed` (check mode): ERRORS 0.
Each triplet was read in full from `wiki/traditions/arkanihamed/prs_triplets.md` (the first pass used Label
and Solution lines only), against `Arkani_Hamed.thy`, `C2A2_Integration_Arkani_Hamed.thy`, the `@arkanihamed`
and `@bridges` map sections, `ArkaniHamed_checks/ArkaniHamed_compare.md`, the ledger and `HANDOFF.md`.

## Counts

| C | Q | T | A | X | O |
|---|---|---|---|---|---|
| 1 | 2 | 0 | 0 | 12 | 5 |

The header's "NOT formalized" list does most of the work: any of the mathematics (08, 14, 29, 31, 32, 33),
QM as approximation (24), the flavour work (18, 25, 26) and AI as conjecturer (16, 30). The O rows are
workshop/conference monitoring (10, 20), others' results (15) and the program describing itself (17, 19).

## T and A candidates

None. The listed triplets are mathematical results, phenomenology or self-description; none states a
first principle the file lacks.

## C/Q links I was unsure of

- **PRS-28 C AH3.** The hydrotope is an instance of "amplitudes are read off geometries" for a classical,
  non-quantum system. It is evidence for AH3's generality, and the header's Limitation already cites PRS-28;
  only the map lacked the link. Could be argued Q (an instance, not the general claim).
- **PRS-11 and PRS-12 Q AH3.** Both treat a geometric origin as something to be checked per amplitude
  (admissibility criteria; the planar N=4 criticism). Could be O (method).
- **PRS-31** was left X (mathematics), though its reading, "the worldsheet is a special case", partly answers
  PRS-12's scope worry.

## Possible mis-statements in the theory

- **AH3 is unrestricted; the program is not.** PRS-11 and PRS-12 show the program itself treats a
  positive-geometry origin as open, amplitude by amplitude. The header's Limitation says this of AH2 ("the
  thesis, not its track record") but not of AH3, which reads as asserted for every observable. Either extend
  the Limitation to AH3, or restrict it to observables in scope as the 12-14 cloud draft does (its AH1 has
  `InScope`). This sits with the open AH2 ruling ("carry the thesis as an axiom?"), not a new question.
- **Header citations.** The header cites PRS-16 under "AI as conjecturer". Read in full, PRS-16 is mainly about
  the weakness of the inevitability criterion and proposes LLM conjecturing as its complement; it bears on
  AH8/AH9 as much as on AI. The exclusion is still right (its new content is the AI workflow), but the AH9
  ruling's reading list (PRS-04, 27) could add 16.
- **Vault housekeeping (already in ledger s.6):** PRS-10 appears twice with identical text; PRS-20 is out of
  order and sits above a stale "Total PRS triplets: 23" footer.
