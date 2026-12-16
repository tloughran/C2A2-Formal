theory McGilchrist_draft
  imports Main
begin

(* ==================================================================
   McGilchrist, first draft: 10th of the 15 C2A2 thinkers.
   NOT YET CHECKED BY ISABELLE. Written 2026-12-13 in a cloud session
   that has no Isabelle. The type and constant names are local to this
   file and must be matched to the shared vocabulary in ~/C2A2-Formal
   before it joins the joint theory. Proof methods are first guesses;
   if one fails, try sledgehammer.
   PRS ids point to wiki/traditions/mcgilchrist/prs_triplets.md.
   ================================================================== *)

typedecl agent
typedecl item            (* anything that can be attended to or disclosed *)

datatype mode = RH | LH  (* the predominant hemispheric mode of an act of
                            attention; both hemispheres take part in
                            everything, so this records which one leads *)

consts
  Attends       :: "agent \<Rightarrow> mode \<Rightarrow> item \<Rightarrow> bool"
  Disclosed     :: "agent \<Rightarrow> mode \<Rightarrow> item \<Rightarrow> bool"  (* x shows up for a under mode m *)
  Represents    :: "agent \<Rightarrow> item \<Rightarrow> item \<Rightarrow> bool"  (* a's re-presentation r is of x *)
  Value         :: "item \<Rightarrow> bool"   (* the good, the beautiful, the true *)
  Real          :: "item \<Rightarrow> bool"
  Living        :: "item \<Rightarrow> bool"   (* a living whole *)
  Novel         :: "agent \<Rightarrow> item \<Rightarrow> bool"  (* x is new to a *)
  SelfReferring :: "agent \<Rightarrow> bool"
  Embodied      :: "agent \<Rightarrow> bool"
  Participates  :: "agent \<Rightarrow> item \<Rightarrow> bool"
  Understands   :: "agent \<Rightarrow> item \<Rightarrow> bool"
  CanAttend     :: "agent \<Rightarrow> item \<Rightarrow> bool"
  Thinkable     :: "agent \<Rightarrow> item \<Rightarrow> bool"
  AISystem      :: "agent \<Rightarrow> bool"
  Material      :: "item \<Rightarrow> bool"
  Consciousness :: "item \<Rightarrow> bool"
  PhaseOf       :: "item \<Rightarrow> item \<Rightarrow> bool"

axiomatization where
  (* MG1 Disclosure comes only through attention.  PRS-05, PRS-44 *)
  MG1: "Disclosed a m x \<Longrightarrow> Attends a m x" and

  (* MG2 Primacy: every re-presentation is of something that the right
     hemisphere first disclosed to someone.  PRS-01, PRS-02, PRS-53 *)
  MG2: "Represents a r x \<Longrightarrow> \<exists>b. Disclosed b RH x" and

  (* MG3 Living wholes show up only under right-hemisphere attention.
     PRS-01, PRS-07 *)
  MG3: "Living w \<Longrightarrow> Disclosed a m w \<Longrightarrow> m = RH" and

  (* MG4 Value realism: value is part of the world, not derived from it.
     PRS-42, PRS-58, PRS-93 *)
  MG4a: "Value x \<Longrightarrow> Real x" and
  MG4b: "\<exists>x. Value x" and

  (* MG5 Value is disclosed only under right-hemisphere attention;
     explicit rendering abstracts it out of context and loses it.
     PRS-42, PRS-43, PRS-93 *)
  MG5: "Value x \<Longrightarrow> Disclosed a m x \<Longrightarrow> m = RH" and

  (* MG6 What is genuinely new is disclosed only under right-hemisphere
     attention: method is bookkeeping, not the engine of discovery.
     PRS-53, PRS-91 *)
  MG6: "Novel a x \<Longrightarrow> Disclosed a m x \<Longrightarrow> m = RH" and

  (* MG7 A self-referring system attends only in the left-hemisphere
     mode, to its own re-presentations.  PRS-55 *)
  MG7: "SelfReferring a \<Longrightarrow> Disclosed a m x \<Longrightarrow> m = LH" and

  (* MG8 Understanding needs embodied participation.  PRS-61, PRS-62 *)
  MG8: "Understands a x \<Longrightarrow> Embodied a \<and> Participates a x" and

  (* MG9 Freedom is what one is able to attend to: what cannot be
     attended to cannot be thought.  PRS-64, PRS-65 *)
  MG9a: "Thinkable a x \<Longrightarrow> CanAttend a x" and
  MG9b: "Attends a m x \<Longrightarrow> CanAttend a x"

(* ---------- Optional hypotheses (premises, not axioms) ---------- *)

(* H1 AI systems are not embodied. McGilchrist states the AI limit as
   structural (PRS-52, PRS-55), but C2A2's own working hypothesis is that
   agents may become members (FLAG-026), so it is kept optional, as LV1 was. *)
definition AIDisembodied :: bool where
  "AIDisembodied \<equiv> \<forall>a. AISystem a \<longrightarrow> \<not> Embodied a"

(* H2 Matter is a phase of consciousness, consciousness the primitive.
   PRS-51, PRS-54, PRS-94. Optional because of open question 9 in his
   wiki (he calls himself a panpsychist and also rejects panpsychism). *)
definition MatterPhase :: bool where
  "MatterPhase \<equiv> \<forall>x. Material x \<longrightarrow> (\<exists>c. Consciousness c \<and> PhaseOf x c)"

(* ---------------------------- Theorems ---------------------------- *)

(* T1 A self-referring system never has value disclosed to it. *)
theorem T1_no_value_for_self_referring:
  assumes "SelfReferring a" "Value x"
  shows "\<not> Disclosed a m x"
  using assms MG5 MG7 by (metis mode.distinct(1))

(* T2 Nothing new is disclosed to a self-referring system. *)
theorem T2_nothing_new_for_self_referring:
  assumes "SelfReferring a" "Novel a x"
  shows "\<not> Disclosed a m x"
  using assms MG6 MG7 by (metis mode.distinct(1))

(* T3 A self-referring system re-presents only what someone else
   disclosed: it is parasitic on others' attention.  PRS-34, PRS-81 *)
theorem T3_parasitic_on_others:
  assumes "SelfReferring a" "Represents a r x"
  shows "\<exists>b. b \<noteq> a \<and> Disclosed b RH x"
  using assms MG2 MG7 by (metis mode.distinct(1))

(* T4 Under H1, no AI system understands anything. *)
theorem T4_ai_does_not_understand:
  assumes "AIDisembodied" "AISystem a"
  shows "\<not> Understands a x"
  using assms MG8 unfolding AIDisembodied_def by blast

(* T5 What cannot be attended to is not thinkable. *)
theorem T5_unattendable_unthinkable:
  assumes "\<not> CanAttend a x"
  shows "\<not> Thinkable a x"
  using assms MG9a by blast

(* T6 Living wholes are hidden from a self-referring system. *)
theorem T6_no_living_whole_for_self_referring:
  assumes "SelfReferring a" "Living w"
  shows "\<not> Disclosed a m w"
  using assms MG3 MG7 by (metis mode.distinct(1))

(* --------------------------- Model checks --------------------------
   Set domain sizes by hand, as with the earlier thinkers.             *)

(* M1 The axioms are consistent: expect a genuine model. *)
lemma M1_consistent: "False"
  nitpick [user_axioms, card agent = 2, card item = 3, expect = genuine]
  oops

(* M2 Without H1 the AI limit does not follow: expect a countermodel. *)
lemma M2_ai_limit_needs_H1: "AISystem a \<Longrightarrow> \<not> Understands a x"
  nitpick [user_axioms, card agent = 2, card item = 2, expect = genuine]
  oops

(* M3 Embodied participation is necessary, not sufficient, for
   understanding: expect a countermodel. *)
lemma M3_converse_of_MG8: "Embodied a \<Longrightarrow> Participates a x \<Longrightarrow> Understands a x"
  nitpick [user_axioms, card agent = 2, card item = 2, expect = genuine]
  oops

(* M4 The axioms do not force H2: expect a countermodel. *)
lemma M4_matter_phase_not_forced: "MatterPhase"
  nitpick [user_axioms, card agent = 1, card item = 3, expect = genuine]
  oops

(* M5 The left-hemisphere mode is not empty by force of the axioms:
   expect a countermodel (a world where nobody attends in LH mode).
   If it finds none, MG1-MG9 say more than McGilchrist does. *)
lemma M5_lh_not_forced: "\<exists>a x. Disclosed a LH x"
  nitpick [user_axioms, card agent = 1, card item = 2, expect = genuine]
  oops

end
