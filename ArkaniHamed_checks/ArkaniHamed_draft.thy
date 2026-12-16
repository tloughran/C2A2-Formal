theory ArkaniHamed_draft
  imports Main
begin

(* ==================================================================
   Arkani-Hamed, first draft: 13th of the 15 C2A2 thinkers.
   NOT YET CHECKED BY ISABELLE. Written 2026-12-14 in a cloud session
   that has no Isabelle. Names are local to this file and must be
   matched to the shared vocabulary in ~/C2A2-Formal before it joins
   the joint theory. Proof methods are first guesses; if one fails,
   try sledgehammer.
   PRS ids point to wiki/traditions/arkanihamed/prs_triplets.md.
   The physics is drastically abstracted: this records the shape of
   the "emergence" claim, not the amplituhedron itself.
   ================================================================== *)

typedecl feature   (* a structural feature of physics: locality, unitarity, spacetime *)
typedecl desc      (* a formulation of physics *)
typedecl geom      (* a geometric object *)
typedecl process   (* a scattering process, or a cosmological correlator *)

consts
  Locality      :: feature
  Unitarity     :: feature
  Spacetime     :: feature
  Fundamental   :: "feature \<Rightarrow> bool"
  Presupposes   :: "desc \<Rightarrow> feature \<Rightarrow> bool"   (* d takes f as an input *)
  Entails       :: "desc \<Rightarrow> feature \<Rightarrow> bool"   (* f comes out of d as a consequence *)
  Complete      :: "desc \<Rightarrow> bool"
  GeomDesc      :: "desc \<Rightarrow> bool"                 (* a positive-geometry formulation *)
  SpacetimeDesc :: "desc \<Rightarrow> bool"                 (* a standard spacetime/QFT formulation *)
  PositiveGeom  :: "geom \<Rightarrow> bool"
  Computes      :: "geom \<Rightarrow> process \<Rightarrow> bool"
  InScope       :: "process \<Rightarrow> bool"              (* where the geometric method is established *)
  FromAgents    :: "geom \<Rightarrow> bool"                 (* derivable from conscious-agent dynamics *)
  Inevitable    :: "desc \<Rightarrow> bool"
  Credible      :: "desc \<Rightarrow> bool"

(* A feature is emergent when a complete description yields it as a
   consequence and it is not fundamental. *)
definition Emergent :: "feature \<Rightarrow> bool" where
  "Emergent f \<equiv> (\<exists>d. Complete d \<and> Entails d f) \<and> \<not> Fundamental f"

axiomatization where
  (* Within its established scope, amplitudes are computed by positive geometry. *)
  AH1: "InScope p \<Longrightarrow> \<exists>g. PositiveGeom g \<and> Computes g p" and
  (* What is fundamental must be taken as input by every complete description. *)
  AH2: "Fundamental f \<Longrightarrow> Complete d \<Longrightarrow> Presupposes d f" and
  (* The geometric formulation takes neither locality nor unitarity as input ... *)
  AH3: "GeomDesc d \<Longrightarrow> \<not> Presupposes d Locality \<and> \<not> Presupposes d Unitarity" and
  (* ... and yields both as consequences of positivity. *)
  AH4: "GeomDesc d \<Longrightarrow> Entails d Locality \<and> Entails d Unitarity" and
  (* Taking spacetime as input carries locality with it. *)
  AH5: "Presupposes d Spacetime \<Longrightarrow> Presupposes d Locality" and
  AH6: "SpacetimeDesc d \<Longrightarrow> Presupposes d Spacetime"

(* Optional hypotheses, kept out of the axioms (pattern of LV1). *)

(* H1: some positive-geometry formulation is complete. This is the
   program's aim; it is established only in limited settings. *)
definition GeomComplete :: bool where
  "GeomComplete \<equiv> \<exists>d. GeomDesc d \<and> Complete d"

(* H2: the Hoffman conjecture: positive geometry comes from conscious agents. *)
definition AgentDerived :: bool where
  "AgentDerived \<equiv> \<forall>g. PositiveGeom g \<longrightarrow> FromAgents g"

(* H3: inevitability ("beauty") is itself evidence (wiki question 5). *)
definition BeautyEvidence :: bool where
  "BeautyEvidence \<equiv> \<forall>d. Inevitable d \<longrightarrow> Credible d"

(* ---------------- Theorems ---------------- *)

(* T1: under H1, locality is not fundamental. *)
theorem T1_locality_not_fundamental:
  "GeomComplete \<Longrightarrow> \<not> Fundamental Locality"
  unfolding GeomComplete_def by (metis AH2 AH3)

(* T2: under H1, unitarity is not fundamental. *)
theorem T2_unitarity_not_fundamental:
  "GeomComplete \<Longrightarrow> \<not> Fundamental Unitarity"
  unfolding GeomComplete_def by (metis AH2 AH3)

(* T3: under H1, spacetime is not fundamental. Derived, not assumed. *)
theorem T3_spacetime_not_fundamental:
  "GeomComplete \<Longrightarrow> \<not> Fundamental Spacetime"
  unfolding GeomComplete_def by (metis AH2 AH3 AH5)

(* T4: under H1, locality and unitarity are emergent. *)
theorem T4_emergent:
  "GeomComplete \<Longrightarrow> Emergent Locality \<and> Emergent Unitarity"
proof -
  assume H: GeomComplete
  then obtain d where d: "GeomDesc d" "Complete d" unfolding GeomComplete_def by blast
  show ?thesis
    using d H T1_locality_not_fundamental T2_unitarity_not_fundamental AH4
    unfolding Emergent_def by blast
qed

(* T5: under H2, every in-scope amplitude is computed by a geometry
   that comes from conscious agents. *)
theorem T5_hoffman_route:
  "AgentDerived \<Longrightarrow> InScope p \<Longrightarrow> \<exists>g. Computes g p \<and> FromAgents g"
  unfolding AgentDerived_def by (metis AH1)

(* ---------------- Model checks ---------------- *)

(* M1: the axioms are consistent. *)
lemma M1_consistent: "False"
  nitpick [user_axioms, card feature = 3, card desc = 2, card geom = 1, card process = 1, expect = genuine]
  oops

(* M2: H1 is not forced; the emergence claim rests on it. *)
lemma M2_geom_complete_not_forced: "GeomComplete"
  nitpick [user_axioms, card feature = 3, card desc = 1, card geom = 1, card process = 1, expect = genuine]
  oops

(* M3: H2 is not forced. *)
lemma M3_agent_route_not_forced: "AgentDerived"
  nitpick [user_axioms, card feature = 3, card desc = 1, card geom = 1, card process = 1, expect = genuine]
  oops

(* M4: H3 is not forced. *)
lemma M4_beauty_not_forced: "BeautyEvidence"
  nitpick [user_axioms, card feature = 3, card desc = 1, card geom = 1, card process = 1, expect = genuine]
  oops

(* M5: a complete spacetime formulation is not ruled out, even under H1.
   The two can stand as dual descriptions. *)
lemma M5_duality_allowed:
  "GeomComplete \<Longrightarrow> \<not> (\<exists>d. SpacetimeDesc d \<and> Complete d)"
  nitpick [user_axioms, card feature = 3, card desc = 2, card geom = 1, card process = 1, expect = genuine]
  oops

(* M6: nothing here says the geometry itself is fundamental, or that
   anything at all is. *)
lemma M6_something_fundamental: "\<exists>f. Fundamental f"
  nitpick [user_axioms, card feature = 3, card desc = 1, card geom = 1, card process = 1, expect = genuine]
  oops

end
