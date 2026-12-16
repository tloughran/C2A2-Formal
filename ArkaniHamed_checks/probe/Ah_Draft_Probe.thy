theory Ah_Draft_Probe
  imports Ah_Draft.ArkaniHamed_draft
begin

(* P1: H1 together with three distinct features, a complete spacetime
   description beside the geometric one, and an in-scope process. *)
lemma P1: "GeomComplete \<and> Locality \<noteq> Unitarity \<and> Unitarity \<noteq> Spacetime
           \<and> Locality \<noteq> Spacetime \<and> (\<exists>d. SpacetimeDesc d \<and> Complete d)
           \<and> (\<exists>p. InScope p)"
  nitpick [satisfy, user_axioms, card feature = 3, card desc = 2, card geom = 1, card process = 1, expect = genuine]
  oops

(* P2: H1 with something fundamental after all. *)
lemma P2: "GeomComplete \<and> (\<exists>f. Fundamental f)"
  nitpick [satisfy, user_axioms, card feature = 3, card desc = 2, card geom = 1, card process = 1, expect = genuine]
  oops

(* P3: the draft never says the three features differ. *)
lemma P3: "Locality \<noteq> Unitarity"
  nitpick [user_axioms, card feature = 3, card desc = 1, card geom = 1, card process = 1, expect = genuine]
  oops

end
