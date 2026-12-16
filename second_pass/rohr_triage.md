# Rohr: second-pass triage (2026-12-15)

Theory `Rohr.thy`; notes `Rohr_notes.md`, `Rohr_check_results.md`; map section `@rohr`; ledger `RULINGS_LEDGER.md`.
Triplets listed: **102**. TSV rows: **102** (same order as the reading list, checked by diff).

## Counts by class

| Class | Count |
|---|---|
| C | 4 |
| Q | 14 |
| T | 1 |
| A | 3 (2 candidates) |
| X | 17 |
| O | 63 |
| **Total** | **102** |

## Theorem candidates (T)

### T1: the excluded still bear the pattern, and the excluder does not see it in them (PRS-96)

- Plain words: being excluded does not touch the excluded one's status. Whoever excludes x still faces something that bears the pattern, and fails to see it in x. Dignity grounded in indwelling cannot be removed by any evaluation (PRS-96). PRS-46's "only sacred and desecrated things" is the same point.
- Rough HOL: `excludes a x ⟶ bears x ∧ ¬ recognizes a x`
- Expected axioms: RO1 (first conjunct), RO3 contrapositive (second conjunct).
- Note: this is a near-trivial consequence. Its value is that it states PRS-96's "indestructible by evaluation" as a theorem rather than leaving it in an axiom gloss.

## Axiom candidates (A)

### A1: recognizing the pattern requires non-dual holding (PRS-98, PRS-88; also supported by PRS-75, PRS-120, which are filed Q)

- Plain words: the dualistic mind cannot see the pattern. Someone who recognizes the pattern in anything must already hold opposites without collapsing them. PRS-98 is Rohr's own voice (High): "the calculative and dualistic mind is incapable of living inside of the participatory mystery." PRS-88 says that only a reader who has "partly reconciled" the opposed patterns inside can read Paul. PRS-75 makes the pattern itself a coincidence of opposites, so seeing it would need the matching capacity.
- Rough HOL: `RO8: recognizes a x ⟶ nondual a`
- New constants: none.
- Consequences to check in step 4: `mystic a ⟶ nondual a` (with RO1, given at least one x). M7 (`nondual a ⟶ reordered a` not forced) should survive. M5 should survive.
- Weaker alternative: the one above. A stronger alternative, `awake a ⟶ nondual a`, would be the "true self is non-dual consciousness" reading. Not proposed, because the triplets speak about seeing, not about the state.
- **CALL:** it adds a second gate on recognition next to RO2, so it bears on Rohr ruling 1 (gate or gradient). PRS-88's "partly" already suggests degrees. Tom should decide ruling 1 first, and then decide whether this gate is stated as a gate.

### A2: love requires an opening in both parties (PRS-41)

- Plain words: fullness or complete self-satisfaction cannot permit love, because there is no give-and-take. Love passes only between parties that each have an admitted emptiness ("two inflated balloons"). This is Rohr's own argument.
- Rough HOL: `RO9: transmits a b ⟶ open a ∧ open b`
- New constants: `open :: roob ⇒ bool` (a has an admitted lack, hunger, or opening).
- Interacts with RO4: together they give `transmits a b ⟶ awake a ∧ open a ∧ open b`. So the awake giver is still open. That fits PRS-27 and PRS-107 (limitation as the site of participation).
- **CALL:** Rohr applies the condition to God too (Ex 20:5, 34:14). That needs a God term (Rohr ruling 3, transcendence) and strains divine simplicity, which Stump holds (see PRS-50). The creature-only version needs no God term, but restricting it to creatures is itself a reading. Note also that PRS-41's own evidence calls the divine-need reading the weak point.

## C/Q links I was unsure of

- **PRS-21 C RO1.** The triplet's Solution is a pairing with monism (program-level). It is filed C because the Resource ("creation as first incarnation") is exactly RO1. It could be O.
- **PRS-51 Q RO7.** The match is to the `nondual` gloss ("holds opposites without collapsing"), not to RO7's formula (reordered implies nondual). `nondual` has no row of its own in the map, so RO7 is the nearest id.
- **PRS-47, 87, 120 Q RO7 (and mystic for 120).** Same issue: they give content to the `nondual` primitive, and the only map row touching `nondual` is RO7.
- **PRS-64 and PRS-118 Q the_mystic_excludes_no_one.** PRS-64 is about the "kingdom" state, not the mystic state. It shares only the shape "state implies observable traits". PRS-118's causal claim (moral failure is downstream of separateness) is stronger than the proved contrapositive.
- **PRS-126 C RO1.** Its faith-as-participation half belongs to the excluded faith strand. Only its "the individual's work is awareness" half is RO1 (the same as PRS-127, which is already linked).
- **PRS-26 Q RO4 RO1.** Election as relay role. It might be O (doctrine of election).
- **PRS-75** is filed Q RO1, but it also supports A1.

## What the triplets suggest is mis-stated in the theory

1. **RO7's gloss claims more than its formula (PRS-05, 74).** The gloss says the reorder "keeps what was true and holds the contradiction". The HOL says only `reordered a ⟶ nondual a`. Nothing states preservation, and without a time index nothing can. Either trim the gloss or record the preservation as not formalized.
2. **The falsifier assumes a stable state (PRS-71).** `mystic` and `awake` are tenseless, but Rohr explicitly denies continuous residence in the true self ("three steps forward and two steps backward"). A single observed exclusion then counts against a claim to the state only at that moment. This sharpens Rohr ruling 5 (exclusion: systematic only, or any single act). The answer should take PRS-71 into account.
3. **RO1 is binary, while PRS-121 makes the image graded across creation.** RO1 is not wrong for "bears", but the grading belongs with ruling 1 (degrees). The header's "Not formalized" item says "degrees of awakening", which does not cover degrees of bearing.
4. **PRS-119 sits against RO1.** "When we don't live according to love, we are outside of being." With RO1 making bearing unconditional, this is consistent only if "being" here means awake, not bears. If Tom reads it as bears, it contradicts RO1.
5. **RO1's "pattern" has no content (PRS-75).** The theory never says what the pattern is. PRS-75 gives it one: a coincidence of opposites, held. That is the basis for A1.
6. **Map gap, not a theory error.** The `nondual` constant's comment cites PRS-01, 47 and 120, but the map has no row for it, so 47 and 120 show up as unlinked.
7. **Possible definition, not an axiom (PRS-69, 118).** Sin as separation could be added as `sin a ≡ ¬ awake a` at no cost in axioms. It is not proposed, because no theorem would use it yet.
