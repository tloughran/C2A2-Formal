# Wright: second-pass triage (2026-12-15)

Inputs read: `Wright.thy`, `Wright_notes.md`, `Wright_check_results.md`, the `@wright` map section, `RULINGS_LEDGER.md`, and every listed triplet in full from `wiki/traditions/wright/prs_triplets.md`. Nothing else was edited.

**Rows: 84 in `wright_triage.tsv` = 84 listed.** `merge_triage.py wright` (check only, no `--apply`) reports 0 errors, 14 C/Q links.

## Counts

| Class | n |
|---|---|
| C | 1 |
| Q | 13 |
| T | 0 |
| A | 9 rows (2 candidates) |
| X | 16 |
| O | 45 |

Most O rows are description-only episode triplets (Speculative, or no Solution retrieved), applications (political, pastoral, AI, ethics), or the program describing what it needs.

## T candidates

None. The only claims the current axioms prove are the six theorems already in the file. Two triplets come close but restate existing theorems or non-entailments. PRS-27 restates `the_resurrection_inaugurates`. PRS-33 restates M6, which is a countermodel, not a theorem.

## A candidates

### A1. Renewal, not escape (CALL)

**Supporting triplets:** PRS-11, 12, 30, 68, 79, 91, 98. PRS-05 and PRS-47 bear on it but are classed X and O.

**Plain words.** If the consummation comes, what belongs to the present created order is renewed, not discarded. This covers bodies, matter, time and culture. Evil is the exception (PRS-81). Christian hope is God arriving to dwell in creation, not souls leaving it. This is the most-repeated principle in Wright's triplets, and the theory does not state it. WR7 covers only faithful *work*, not creation itself.

**Rough HOL:**
```
WR8: "consummated ∧ of_creation c ∧ ¬ wrevil c ⟶ preserved c"
```

**New constants:**
- `of_creation :: wrclaim ⇒ bool` (c is a feature of the present created order)
- `wrevil :: wrclaim ⇒ bool`

**CALL.** Should a thinker whose theory is now about knowing, reading and work also be given a cosmology? This changes the theory's scope. It also bears on mind-monist bridges (Kastrup, Hoffman). PRS-12 and PRS-30 offer exactly that pairing, so the axiom would be read as taking a side on what "matter" is.

**Check to run in step 4.** WR7 should then follow for faithful work that is of creation and not evil. That is a sanity theorem, not a new claim.

### A2. Active telos (CALL)

**Supporting triplets:** PRS-97 (High), PRS-87.

**Plain words.** The final state is an active condition. Human agents remain distinct and acting, restored to their delegated role, not absorbed into contemplation or fusion. PRS-97 states this as a constraint: "any model of final union must preserve real, distinct, acting persons."

**Rough HOL:**
```
WR9: "consummated ⟶ (∀a. wracts a)"
```
A weaker form restricts it to agents who improvise faithfully:
```
"consummated ∧ faithful_improv a c ⟶ wracts a"
```
In HOL, distinctness is automatic, because elements of `wrag` cannot merge. So the content is activity.

**New constant:** `wracts :: wrag ⇒ bool`. The `wr` prefix is there because `active` is already taken elsewhere in the joint load.

**CALL.** This puts the agents' end state into a theory that has none. It also collides with "loving unity as telos" readings (Rohr; Kastrup's dissociation; the program's own central theme) if those are read as fusion. You would need to rule whether this is Wright's principle to assert, or a bridge constraint.

**Considered and not raised as A:**
- **Vocation before moral valence** (PRS-20, 62): theological anthropology. It needs several constants, so O.
- **New creation cannot fall again** (PRS-81): it needs the time index the header leaves out, so X.
- **Narrative-first doctrine of God** (PRS-48, 56): already the WR4/WRH1 shape, so Q.

## C/Q links I was unsure of

- **PRS-07 → WR1 (C).** The no-partition claim is carried by the theory having one truth predicate over one claim type. That is type-level, not an axiom. Q would also be defensible.
- **PRS-27 → WR5 (Q).** It could be C. I chose Q because "resurrection *is* the first instance of new creation" is stronger than "implies inaugurated". It is also Speculative.
- **PRS-33 → WR7 (Q).** Its real target is M6 (work does not bring the consummation). M6 has no map id, so I linked WR7.
- **PRS-90 → WR7 (Q).** This is the eucharist as present taking-up. It is a reasonable Q, but it could be O (sacramental theology).
- **PRS-92 → faithful_improv (Q).** The link is to the `novel` clause. It is indirect.
- **PRS-72 → narrative_adjudicates (Q).** This links to the optional WRH1, not to an axiom.
- **PRS-99 → WR4 (Q).** It is Speculative and description-only.

## Possible mis-statements in the theory

1. **The `in_context` gloss says "second-temple".** PRS-53 (Speculative) widens the hearer's furnished world to the Hellenistic and Homeric setting. The constant is fine, but the comment may be narrower than Wright's method.
2. **`fits` looks only backward** ("the trajectory of the earlier acts"). Several triplets make the *end* or *climax* decisive for meaning or faithfulness:
   - PRS-61: the church as a sign of the end;
   - PRS-73: meaning fixed by where the story arrives;
   - PRS-99: a reading must lead back to Jesus's story.

   A forward-looking clause may be missing. This touches open ruling Wright 4 (the five acts), so it is flagged, not re-raised.
3. **WR4 against PRS-52 (escalation).** This is open ruling Wright 3. It is not re-raised here. It is noted only because PRS-52 lands in this list as a Q on WR4.
4. **WR7 is conditional on `consummated`.** PRS-90 and PRS-69 describe present, proleptic taking-up, as in the sacraments. With no time index this is not a contradiction, but the gloss "taken up into new creation" reads as future-only.
