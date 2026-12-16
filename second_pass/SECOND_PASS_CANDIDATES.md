# Second pass, step 2: candidates (2026-12-15)

Six thinkers triaged: every triplet the links map left unlinked, read in full. Per-thinker detail:
`<slug>_triage.md` (reasoning) and `<slug>_triage.tsv` (one row per triplet). Claude's overrides:
`review_overrides.tsv`. Calls for Tom: `RULINGS_LEDGER.md` section 8.

## Counts (rows per class)

| Thinker | Rows | C | Q | T | A | X | O |
|---|---|---|---|---|---|---|---|
| McGilchrist | 78 | 7 | 7 | 1 | 1 | 6 | 56 |
| Fredrickson | 52 | 4 | 7 | 1 | 5 | 4 | 31 |
| Hawkins | 97 | 9 | 12 | 0 | 2 | 1 | 73 |
| Rohr | 104 | 3 | 15 | 1 | 3 | 17 | 65 |
| Wright | 84 | 1 | 13 | 0 | 9 | 16 | 45 |
| Fields | 3 | 0 | 1 | 0 | 0 | 2 | 0 |
| All | 418 | 24 | 55 | 3 | 20 | 46 | 270 |

C = an existing proposition already states it; Q = qualifies or contests one; T = should already be provable;
A = new principle (axiom candidate); X = excluded on purpose already; O = out (empirical, applied,
self-descriptive). A counts rows; the 20 A rows group into 8 candidates. Rohr has 104 rows: PRS-36 and 38
were added by Claude after a map fix (see `review_overrides.tsv`).

The 79 C and Q rows were merged into `prs-formal-links/prs_formal_links_map.txt` (103 proposition links;
backup `prs_formal_links_map.txt.bak_2026-12-15_1550`).

## Theorem candidates (no ruling needed; to be proved in step 4)

| Id | Thinker | Claim | Rough HOL | Expected from | PRS |
|---|---|---|---|---|---|
| MG-T1 | McGilchrist | Something real is never disclosed in the LH mode | `EX x. mgreal x & (ALL a. ~ disclosed a LH x)` | MG4a, MG4b, MG5, mode distinctness | 67 (83, 99) |
| FR-T1 | Fredrickson | A person in a positive state is not narrowed then; in resonance neither is | `positive a t --> ~ narrow a t`; `resonance a b t --> ~ narrow a t & ~ narrow b t` | FR1a, FR1c, FR3 | 55 |
| RO-T1 | Rohr | The excluded still bear the pattern, and the one excluding them does not see it in them | `excludes a x --> bears x & ~ recognizes a x` | RO1, RO3 | 96 |

Caveats from the triage: MG-T1 is a reading of "reality exceeds computation" only if computation is the
LH mode, a Wolfram-bridge assumption; FR-T1 covers the moment, not PRS-55's "loosening habits over time";
RO-T1 is nearly trivial and earns its place only by naming what PRS-96 calls irremovable dignity.

## Axiom candidates (all eight need a call: see ledger 8a)

MG-A1, FR-A1, FR-A2, HW-A1, RO-A1, RO-A2, WR-A1, WR-A2. None came back as a clean fit. Several meet at
the two cross-cutting clusters already in the ledger: AI and understanding (MG-A1, HW-A1) and strict vs
graded (FR-A1, RO-A1).

## Possible mis-statements (ledger 8b)

Twelve items, mostly glosses or comments that say more or less than their formulas. None reported a
contradiction.

---

# First ten thinkers (added 2026-12-15, evening)

Full read of the 580 triplets the first pass left unlinked. Brief: `BRIEF.md` + `BRIEF_TEN.md`.
Calls: `RULINGS_LEDGER.md` section 9.

| Thinker | Rows | C | Q | T | A | X | O |
|---|---|---|---|---|---|---|---|
| Levin | 137 | 4 | 7 | 0 | 10 | 0 | 116 |
| Loughran | 10 | 0 | 0 | 0 | 0 | 0 | 10 |
| MacIntyre | 5 | 0 | 2 | 0 | 0 | 0 | 3 |
| Friston | 77 | 0 | 5 | 0 | 4 | 2 | 66 |
| Stump | 31 | 0 | 4 | 0 | 1 | 16 | 10 |
| Carroll | 96 | 1 | 6 | 0 | 6 | 8 | 75 |
| Hoffman | 35 | 0 | 2 | 0 | 0 | 9 | 24 |
| Kastrup | 91 | 6 | 6 | 0 | 2 | 15 | 62 |
| Wolfram | 78 | 0 | 5 | 0 | 1 | 40 | 32 |
| Arkani-Hamed | 20 | 1 | 2 | 0 | 0 | 12 | 5 |
| All ten | 580 | 12 | 39 | 0 | 24 | 102 | 403 |

The 51 C and Q rows were merged into the map (66 proposition links, bridges included;
backup `prs_formal_links_map.txt.bak_2026-12-15_1832`). Unlinked across all 16 thinkers: 916 -> 865.

- **Theorem candidates: none.** Every first-principles claim the agents found either restates an
  existing theorem or pulls against an axiom.
- **Axiom candidates: 8, all with a call** (LV-A1, LV-A2, FS-A1, ST-A1, CA-A1, CA-A2, KA-A1, WO-A1).
- **Possible mis-statements: 19.** The heaviest is Carroll CA1: on his Many-Worlds view the Core
  Theory is not fundamental, so the problem the first pass found in bridge H2 reaches CA1 itself.
- O is high for the same reason as before (lab results, methods, applications, the program describing
  itself); X is high for Wolfram (40) and Stump (16) because their headers already exclude most of
  what the first pass left unlinked.

## Whole second pass, both rounds

| | Triplets read in full | C | Q | T | A rows | Axiom candidates | X | O |
|---|---|---|---|---|---|---|---|---|
| Six (afternoon) | 418 | 24 | 55 | 3 | 20 | 8 | 46 | 270 |
| Ten (evening) | 580 | 12 | 39 | 0 | 24 | 8 | 102 | 403 |
| All 16 | 998 | 36 | 94 | 3 | 44 | 16 | 148 | 673 |

Theorems proved: 4 (MG-T1, FR-T1 x2, RO-T1). Axioms added: 0. Calls on the ledger: 16 axiom
candidates (sections 8a, 9a) and 31 possible mis-statements (8b, 9b).
