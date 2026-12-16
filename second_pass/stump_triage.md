# Stump: second-pass triage (2026-12-15)

Inputs read: `Stump.thy`, `C2A2_Integration_Stump.thy`, the `@stump` and `@bridges` map sections, `RULINGS_LEDGER.md`, the Stump passages of `HANDOFF.md` (2026-12-09 to 12-10 updates), the Stump lines of `prs-formal-links/findings.md`, and every listed triplet in full from `wiki/traditions/stump/prs_triplets.md`. There is no separate Stump notes file; the header's "Not formalized" list (hylomorphism, final causality in biology, tradition vitality, forgiveness, eternity) and Tom's 12-10 rulings in the header are the exclusions. Nothing else was edited.

**Rows: 31 in `stump_triage.tsv` = 31 listed** (PRS-53 included). `merge_triage.py stump` (check only, no `--apply`): ERRORS 0, 4 links.

## Counts

| Class | n |
|---|---|
| C | 0 |
| Q | 4 (PRS-09, 10, 11, 24) |
| T | 0 |
| A | 1 (PRS-34, CALL) |
| X | 16 |
| O | 10 |

X is large because Stump's vault has grown mostly in exactly the areas the header leaves out: hylomorphism and anti-reductionism (PRS-42, 44-49), forgiveness (PRS-39, 40, 53), eternity (PRS-30, 31), final causality and tradition vitality (PRS-04, 06, 21, 37).

## T candidates

None. The theorems the axioms give (`what_flourishing_takes`, `divided_cannot_flourish`, `defeat_leaves_mourning`, etc.) are already in the file, and no unlinked triplet states a further consequence of ST1-ST6.

## A candidates

### A1. Love at the foundation of reality (CALL)

**Supporting triplet:** PRS-34 (High; verbatim, her own one-sentence thesis of all her books: "at the ultimate, irreducible foundation of all reality there is love in powerful, welcoming personal relationship").

**Plain words.** What is most fundamental is a person, and that person loves. ST3 says God loves every person at every time, but nothing in the theory says God is the foundation, or that anything is foundational. PRS-34 itself stresses that this is an ontological claim, not an ethical one, so it is not a restatement of ST3.

**Rough HOL:**
```
ST7: "sfund x <-> x = God"
```
With ST3 this yields "whatever is fundamental loves every person at every time". A stronger, Trinitarian reading ("in personal relationship" as love within the foundation) would add `loves s God God`, or need a second divine person; I would not assert that.

**New constant:** `sfund :: sp => bool` (x is at the irreducible foundation of reality).

**CALL.** Adding a fundamentality claim to Stump puts her into direct collision with Carroll (nothing conscious is fundamental; Core Theory fundamentals), Hoffman and Kastrup, exactly the shape of `collision_over_consciousness`, and it would also need the Rohr univocity/transcendence rulings already on the ledger (Rohr 3, Rohr 4) to be settled for every bridge with Stump. The call: should Stump's theory carry an ontology of the fundamental at all, or stay the love-union-suffering core it was scoped as?

**Considered and not raised as A:**
- **Anti-reductionism / level-specific causal power** (PRS-42, 44, 45, 48): a real principle of hers, in her own voice, but the header puts hylomorphism out on purpose, so X. If the scope is reopened it is the strongest candidate after A1, and it bears on bridges B15/B16 (Levin + Carroll) more than on Stump.thy.
- **Forgiveness separable from reconciliation** (PRS-39, 40, 53): header excludes forgiveness, so X.
- **Cooperative causality of grace and will** (PRS-09; PRS-23, 26, 29 are linked to ST4): would need a grace constant; Q to ST4 is enough.

## C/Q links I was unsure of

- **PRS-09 -> ST4 (Q).** Near-verbatim duplicate of PRS-26, which the first pass linked to ST4 as C. Neither triplet states "union needs the person's own desire"; both state that grace-enabled virtue is still the agent's own act. I think Q is right for both, so PRS-26's C link looks generous (see below).
- **PRS-10 -> flourishes (Q).** Says narrative knowledge of persons is itself part of flourishing. Medium, research-program framing; O would also be defensible.
- **PRS-11 -> ST1 (Q).** Linked for parity with PRS-08 (same doctrine, already on ST1). ST1 says closeness needs second-personal knowledge; PRS-11 says how such knowledge is had. Indirect.
- **PRS-24 -> stime (Q).** The dated theory already allows sudden change; the triplet's acquired/infused distinction is not in it. Could be O.
- **PRS-43 (O).** A fit criterion for comparing worldviews is a method; it bears on MacIntyre's `superior` and bridge B3, but the MacIntyre mapping is the agent's, so I did not link it to a bridge.

## Possible mis-statements in the theory

1. **`flourishes` is too narrow.** It is defined as union with God only. PRS-19 (already linked to `what_flourishing_takes`) says the true self is "the self in union with others and with God", and PRS-10 says knowing persons is constitutive of flourishing. The definition drops union with other persons. Either the definition widens, or the header should say it is restricted to the God relation on purpose.
2. **PRS-26 -> ST4 as C is generous** (first-pass link, not re-judged here, flagged only): cooperative causality is not "union needs own desire".
3. **PRS-53 and `loves`.** If forgiveness is ever brought in, PRS-53 says reconciliation with a grave wrongdoer may be impermissible. On the two-desire definition that means rightly withholding desire for union while still forgiving, so forgiveness could not be read as `loves`. No conflict now; a note for whoever formalizes forgiveness. Note too that ST3 has God desiring union with everyone, so the human case and the divine case would differ.
4. **CROSS-008 (Stump-Levin).** PRS-37 and PRS-42 say the bridge she licenses is form and levels, not final causality. There is no formal Stump-Levin bridge, so nothing in the theories is wrong, but any future one should follow PRS-42.
5. **PRS-33** retracts a two-desire reconstruction of the Dewey lecture. `loves` does not rest on that lecture (it is sourced from PRS-05, PRS-29), so it is unaffected.
