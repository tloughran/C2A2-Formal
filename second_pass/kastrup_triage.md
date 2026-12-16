# Kastrup: second-pass triage (2026-12-15)

Inputs: `Kastrup.thy`, `Kastrup_Time.thy`, `C2A2_Integration_Kastrup.thy`, `C2A2_Integration_Kastrup_Time.thy`, the `@kastrup` and `@bridges` sections of the links map, the Kastrup passages of `HANDOFF.md` (12-10 18:00 to 19:15), `RULINGS_LEDGER.md` (sections 1, 1b, 4, 7, 8), the Kastrup part of `prs-formal-links/findings.md`, and all 91 listed triplets read in full from `wiki/traditions/kastrup/prs_triplets.md`. There is no Kastrup notes file. Nothing else was edited.

TSV rows: **91**. Triplets listed for Kastrup: **91**. Row order matches the list. `python3 merge_triage.py kastrup` (check mode): `ERRORS 0`, 19 links.

## Counts by class

| Class | Count |
|---|---|
| C | 6 |
| Q | 6 |
| T | 0 |
| A | 2 (one candidate, A1) |
| X | 15 |
| O | 62 |

Most of the O rows are from the later, members-only session write-ups (PRS-83 on). Many give chapter titles only. They are about AI (Euclyd, alignment, risk), death, free will, suffering, clinical use and method. X rows are mostly the header's own exclusions: the Daimon (08, 25, 34, 50), archetypes (28, 29, 54, 75), quantum mechanics (03, 31, 68), the ego as an action (25, 114), the Markov-blanket comparison (45, 63), and ethics and politics (113).

No bridge was named. None of the bridges in the map (B20, K1-K5, T1-T4, W6) is what any listed triplet speaks to.

## T candidates

None. The first-principles claims in these triplets that follow from the axioms are already proved theorems:
- PRS-30 ("the observer-independent reality is mental"): `the_fundamental_is_conscious` (KA1, KA2).
- PRS-104 ("the real and the imagined are not different ontological categories"): `only_alters_have_a_limited_view` in `Kastrup_Time` (anything in an alter's reach is a conscious mind). That theorem has no row in the map, so the TSV links the definition `kreach` and KA7 instead.
- PRS-16, 22, 44, 92, 123 (a datacentre is not a locus of experience): `the_inanimate_shows_only_mind_at_large`, given that the datacentre is not living.

## A candidates

### A1: Mind-at-Large is not metaconscious. Rows PRS-79, PRS-86. Echoed in PRS-41, 48, 81, 109, all classed O.

- *Plain:* the one universal consciousness has experience, but does not reflect on its own experience. It does not know that it knows, and it does not plan. Only finite minds (alters) can take their own states as objects. PRS-79 records this as Kastrup's "stated conviction". PRS-86 keeps a "non-metaconscious, non-agentic" ground and explains fine-tuning without a planner. PRS-41 and PRS-109 call purpose "instinctive, not planned" and say purpose "does not require metacognition".
- *Rough HOL:* new constant `metaconscious :: kob ⇒ bool`. Then
  - minimal: `KA9: ¬ metaconscious mal`, with `metaconscious x ⟶ kconscious x`;
  - stronger: `metaconscious x ⟶ alter x`. Read with KA2, this says only alters are metaconscious.
- *New constants:* `metaconscious` (1).
- *Uses:* KA2 (in the stronger form, with the `alter` definition).
- **CALL.** A1 settles a question the vault records as still open. PRS-109 asks whether analytic idealism *can* accommodate a metaconscious Mind-at-Large, or God. PRS-80 puts theism to him as a live case. PRS-94 and PRS-107 have him calling the framework provisional. A1 would also collide with any theist reading elsewhere in the roster: Stump's God, Rohr's transcendence (ledger section 2, Rohr 3) and Wright's renewal (WR-A1). It also bears on the open "Kastrup fork" (ledger section 7: the One first, or plurality first). Tom should decide whether A1 is Kastrup's settled principle or a stage he holds provisionally. He should decide it together with that fork. The suffering clause in PRS-79 (suffering arises only with dissociation, or only with metaconsciousness) is the agent's inference, not Kastrup's statement, so it is not part of A1.

## C/Q links I was unsure of

- **PRS-05 (C nothing_physical_is_fundamental_or_conscious), PRS-47 (C KA7):** both rest on the **Resource** field alone ("brains as correlates"; "the perceived world is a representation"). Each Solution is a program or cross-tradition move (O). If the Solution decides, both become O. This is the same caveat as Hawkins.
- **PRS-110 (C KA6 KA4):** the claim that the immune system is the extrinsic appearance of a psychological process is KA6 applied to one organ system. The clinical use is O, and the wording is the host's.
- **PRS-104 (C kreach KA7):** see T above. The link goes to the definition, because the theorem that states the claim has no row in the map.
- **PRS-09 (Q KA7):** McGilchrist's participatory perceiving is not perceiving an appearance. In this vocabulary it would be KA8 sharing, which Tom ruled is a possible account and not asserted. Held at Q. It could become a McGilchrist-Kastrup bridge question.
- **PRS-16, PRS-78 (Q KA6, and Q the_inanimate theorem for PRS-16):** the triplets say Kastrup leaves AI's status unclear, and that his vocabulary lacks a positive criterion separating acting from experiencing. The theory has such a criterion: life (KA6). So the theory is more decided than the vault. This is the same direction as the existing PRS-97 finding against KA6.
- **PRS-116 (Q KA5):** "no things, only doings" fits KA5 (an appearance is a mind's activity). It strains the theory's choice of a type of things (`kob`). That is a modelling choice, not an axiom, so it is held at Q.
- **PRS-89 (Q alter KA3):** this triplet supports one mind with many centres of experience. But the dream analogy it rests on puts those centres inside one dreamer, which is nesting.

## Possibly mis-stated in the theory

- **KA3 (flat dissociation): two further rows, PRS-88 and PRS-89.** PRS-88 uses "nested dissociation, meaning dissociation within dissociation" as the frame for NDE life reviews. PRS-89 rests the rejection of solipsism on semi-autonomous dream characters inside one mind. These add to PRS-37, 70 and 76 (ledger section 4, item 4). The ruling is already open ("dissociation by degree", section 1), so it is not raised again. PRS-07 and PRS-103 (boundary "dysregulation" and "porosity") also presume a boundary that comes in degrees.
- **KA6 (life is what an alter looks like):** PRS-16 and PRS-78 add to PRS-97. KA6 is ruled ("not too strong", 12-10 18:24), so this is recorded only as further evidence.
- **The header's scope note, nothing wrong in an axiom:** PRS-94 and PRS-107 record Kastrup calling analytic idealism provisional, "a step in the right direction", not "a full account". The theory states the axioms plainly. If Tom wants the header to say how firmly Kastrup holds them, these are the rows.
- **Not mis-stated, but worth knowing:** PRS-80 and PRS-106 (a soul that survives as an alter with no body) are already allowed by the theory. Its countermodel "left open: an alter with no body" covers them. PRS-31's "as many physical worlds as there are living beings" is a cardinality claim tied to KA6. It is classed X because it comes inside the quantum-mechanics material.
