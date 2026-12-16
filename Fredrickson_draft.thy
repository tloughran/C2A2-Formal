theory Fredrickson_draft
  imports Main
begin

(* ==================================================================
   Fredrickson, first draft: 11th of the 15 C2A2 thinkers.
   NOT YET CHECKED BY ISABELLE. Written 2026-12-14 in a cloud session
   that has no Isabelle. Names are local to this file and must be
   matched to the shared vocabulary in ~/C2A2-Formal before it joins
   the joint theory. Proof methods are first guesses; if one fails,
   try sledgehammer.
   PRS ids point to wiki/traditions/fredrickson/prs_triplets.md.
   The retracted Losada "positivity ratio" is deliberately absent.
   ================================================================== *)

typedecl agent
type_synonym time = nat

consts
  Positive     :: "agent \<Rightarrow> time \<Rightarrow> bool"   (* a is in a positive emotional state at t *)
  Negative     :: "agent \<Rightarrow> time \<Rightarrow> bool"
  Broad        :: "agent \<Rightarrow> time \<Rightarrow> bool"   (* a's attentional scope is broadened at t *)
  Narrow       :: "agent \<Rightarrow> time \<Rightarrow> bool"
  level        :: "agent \<Rightarrow> time \<Rightarrow> nat"    (* a's stock of durable personal resources *)
  SharedPos    :: "agent \<Rightarrow> agent \<Rightarrow> time \<Rightarrow> bool"  (* channel 1: shared positive affect *)
  Synchrony    :: "agent \<Rightarrow> agent \<Rightarrow> time \<Rightarrow> bool"  (* channel 2: behavioural/biological synchrony *)
  MutualCare   :: "agent \<Rightarrow> agent \<Rightarrow> time \<Rightarrow> bool"  (* channel 3: mutual care *)
  Practice     :: "agent \<Rightarrow> time \<Rightarrow> bool"   (* e.g. loving-kindness meditation *)
  Capacity     :: "agent \<Rightarrow> time \<Rightarrow> bool"   (* capacity to attune to another *)
  HighVagal    :: "agent \<Rightarrow> time \<Rightarrow> bool"   (* high cardiac vagal tone *)

(* Positivity resonance, the micro-moment of love: all three channels
   at once (Love 2.0; one latent construct, PRS-23/PRS-39). *)
definition Resonance :: "agent \<Rightarrow> agent \<Rightarrow> time \<Rightarrow> bool" where
  "Resonance a b t \<equiv> a \<noteq> b \<and> SharedPos a b t \<and> Synchrony a b t \<and> MutualCare a b t"

axiomatization where
  (* Broaden: positive states broaden, negative states narrow, and the
     two attentional states exclude each other. *)
  FR1a: "Positive a t \<Longrightarrow> Broad a t" and
  FR1b: "Negative a t \<Longrightarrow> Narrow a t" and
  FR1c: "\<not> (Broad a t \<and> Narrow a t)" and
  (* Build: resources are durable, and a broadened moment adds to them
     (PRS-01). *)
  FR2a: "level a t \<le> level a (Suc t)" and
  FR2b: "Broad a t \<Longrightarrow> level a t < level a (Suc t)" and
  (* Shared positive affect is positive affect in each party. *)
  FR3:  "SharedPos a b t \<Longrightarrow> Positive a t \<and> Positive b t" and
  (* The three channels are symmetric. *)
  FR4a: "SharedPos a b t \<Longrightarrow> SharedPos b a t" and
  FR4b: "Synchrony a b t \<Longrightarrow> Synchrony b a t" and
  FR4c: "MutualCare a b t \<Longrightarrow> MutualCare b a t" and
  (* Love is learnable: practice raises the capacity to attune, and
     resonance needs that capacity in both parties. *)
  FR5:  "Practice a t \<Longrightarrow> Capacity a (Suc t)" and
  FR6:  "SharedPos a b t \<Longrightarrow> Capacity a t \<and> Capacity b t"

(* Optional hypotheses, kept out of the axioms (pattern of LV1). *)

(* H1: vagal tone is the biomarker of the capacity to attune
   (wiki open question 1; the evidence for the vagal link is disputed). *)
definition VagalMarker :: bool where
  "VagalMarker \<equiv> \<forall>a t. Capacity a t \<longleftrightarrow> HighVagal a t"

(* H2: upward spiral: resonance in one moment brings capacity in the next. *)
definition UpwardSpiral :: bool where
  "UpwardSpiral \<equiv> \<forall>a b t. Resonance a b t \<longrightarrow> Capacity a (Suc t)"

(* ---------------- Theorems ---------------- *)

(* T1: in a moment of resonance both people are broadened. *)
theorem T1_resonance_broadens:
  "Resonance a b t \<Longrightarrow> Broad a t \<and> Broad b t"
  unfolding Resonance_def by (metis FR1a FR3)

(* T2: resonance is mutual. *)
theorem T2_resonance_symmetric:
  "Resonance a b t \<Longrightarrow> Resonance b a t"
  unfolding Resonance_def by (metis FR4a FR4b FR4c)

(* T3: resources never fall. *)
theorem T3_resources_durable:
  "t \<le> t' \<Longrightarrow> level a t \<le> level a t'"
  by (metis FR2a lift_Suc_mono_le)

(* T4: each moment of resonance adds to both people's resources. *)
theorem T4_resonance_builds:
  "Resonance a b t \<Longrightarrow> level a t < level a (Suc t) \<and> level b t < level b (Suc t)"
  using T1_resonance_broadens FR2b by blast

(* T5: no one is positive and negative at once. *)
theorem T5_valence_exclusive:
  "\<not> (Positive a t \<and> Negative a t)"
  by (metis FR1a FR1b FR1c)

(* T6: the boundary-test stake. As defined, a person in a negative
   state cannot be in resonance, so co-experienced grief with mutual
   care and synchrony is excluded (Rohr's witnessed grief, PRS-36..38). *)
theorem T6_grief_excluded:
  "Negative a t \<Longrightarrow> \<not> Resonance a b t"
  unfolding Resonance_def by (metis FR3 T5_valence_exclusive)

(* T7: resonance needs the attuning capacity in both. *)
theorem T7_resonance_needs_capacity:
  "Resonance a b t \<Longrightarrow> Capacity a t \<and> Capacity b t"
  unfolding Resonance_def by (metis FR6)

(* T8: under H1, both parties to resonance have high vagal tone. *)
theorem T8_vagal:
  "VagalMarker \<Longrightarrow> Resonance a b t \<Longrightarrow> HighVagal a t \<and> HighVagal b t"
  unfolding VagalMarker_def by (metis T7_resonance_needs_capacity)

(* ---------------- Model checks ---------------- *)

(* M1: the axioms are consistent. *)
lemma M1_consistent: "False"
  nitpick [user_axioms, card agent = 2, expect = genuine]
  oops

(* M2: broadening does not require positive emotion (converse of FR1a). *)
lemma M2_broad_not_only_positive: "Broad a t \<Longrightarrow> Positive a t"
  nitpick [user_axioms, card agent = 1, expect = genuine]
  oops

(* M3: resources can grow without resonance. *)
lemma M3_growth_without_resonance:
  "level a t < level a (Suc t) \<Longrightarrow> \<exists>b. Resonance a b t"
  nitpick [user_axioms, card agent = 2, expect = genuine]
  oops

(* M4: solitary positive emotion exists; it need not be resonance. *)
lemma M4_solitary_positive: "Positive a t \<Longrightarrow> \<exists>b. Resonance a b t"
  nitpick [user_axioms, card agent = 2, expect = genuine]
  oops

(* M5: H1 is not forced. *)
lemma M5_vagal_not_forced: "VagalMarker"
  nitpick [user_axioms, card agent = 1, expect = genuine]
  oops

(* M6: H2 is not forced. *)
lemma M6_spiral_not_forced: "UpwardSpiral"
  nitpick [user_axioms, card agent = 2, expect = genuine]
  oops

(* M7: practice does not by itself produce resonance. *)
lemma M7_practice_not_enough: "Practice a t \<Longrightarrow> \<exists>b. Resonance a b (Suc t)"
  nitpick [user_axioms, card agent = 2, expect = genuine]
  oops

end
