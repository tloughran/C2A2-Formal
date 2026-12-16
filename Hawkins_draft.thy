theory Hawkins_draft
  imports Main
begin

(* ==================================================================
   Hawkins, first draft: 12th of the 15 C2A2 thinkers.
   NOT YET CHECKED BY ISABELLE. Written 2026-12-14 in a cloud session
   that has no Isabelle. Names are local to this file and must be
   matched to the shared vocabulary in ~/C2A2-Formal before it joins
   the joint theory. Proof methods are first guesses; if one fails,
   try sledgehammer.
   PRS ids point to wiki/traditions/hawkins/prs_triplets.md.
   ================================================================== *)

typedecl system   (* a brain, or an artificial system *)
typedecl column   (* a cortical column, or its artificial counterpart *)
typedecl obj      (* an object or concept that can be modelled *)
typedecl frame    (* a reference frame *)

consts
  Part        :: "column \<Rightarrow> system \<Rightarrow> bool"
  Active      :: "column \<Rightarrow> bool"
  Models      :: "column \<Rightarrow> obj \<Rightarrow> bool"            (* c holds a complete model of o *)
  Anchored    :: "column \<Rightarrow> obj \<Rightarrow> frame \<Rightarrow> bool"   (* c's model of o is anchored to frame r *)
  Candidate   :: "column \<Rightarrow> obj \<Rightarrow> bool"            (* c votes that o may be what is sensed *)
  Mismatch    :: "column \<Rightarrow> obj \<Rightarrow> bool"            (* c's prediction about o failed *)
  Learns      :: "column \<Rightarrow> obj \<Rightarrow> bool"
  Component   :: "obj \<Rightarrow> obj \<Rightarrow> bool"               (* Component p o: p's model enters o's as a feature *)
  Understands :: "system \<Rightarrow> obj \<Rightarrow> bool"
  PredictsOwnAction :: "system \<Rightarrow> obj \<Rightarrow> bool"   (* s can predict what its own actions on o will reveal *)
  TextTrained :: "system \<Rightarrow> bool"

(* Thousand Brains voting: o is the percept of s when some column of s
   is active and every active column of s has o among its candidates.
   No column is privileged. *)
definition Percept :: "system \<Rightarrow> obj \<Rightarrow> bool" where
  "Percept s o \<equiv> (\<exists>c. Part c s \<and> Active c) \<and> (\<forall>c. Part c s \<and> Active c \<longrightarrow> Candidate c o)"

axiomatization where
  (* Every model is anchored to a reference frame. *)
  HW1: "Models c o \<Longrightarrow> \<exists>r. Anchored c o r" and
  (* A column votes only for what it models in full. *)
  HW2: "Candidate c o \<Longrightarrow> Models c o" and
  (* Prediction error drives learning. *)
  HW3: "Mismatch c o \<Longrightarrow> Learns c o" and
  (* The criterion for understanding (PRS-21). *)
  HW4: "Understands s o \<Longrightarrow> PredictsOwnAction s o" and
  (* Predicting one's own sensorimotor future needs a model. *)
  HW5: "PredictsOwnAction s o \<Longrightarrow> \<exists>c. Part c s \<and> Models c o" and
  (* Hierarchy is composition (PRS-20): a component is itself modelled. *)
  HW6: "Component p o \<Longrightarrow> Models c o \<Longrightarrow> \<exists>c'. Models c' p" and
  HW7: "\<not> Component o o"

(* Optional hypothesis, kept out of the axioms (pattern of LV1).
   H1: a text-trained system has no reference-frame-anchored models.
   Hawkins asserts this (PRS-21), but wiki question 10 asks whether it
   is a definition rather than a prediction. *)
definition TextNoFrame :: bool where
  "TextNoFrame \<equiv> \<forall>s c o r. TextTrained s \<and> Part c s \<longrightarrow> \<not> Anchored c o r"

(* ---------------- Theorems ---------------- *)

(* T1: every percept rests on a model anchored to a reference frame. *)
theorem T1_percept_anchored:
  "Percept s o \<Longrightarrow> \<exists>c r. Part c s \<and> Anchored c o r"
  unfolding Percept_def by (metis HW1 HW2)

(* T2: every active voting column holds a complete model of the percept. *)
theorem T2_thousand_models:
  "Percept s o \<Longrightarrow> Part c s \<Longrightarrow> Active c \<Longrightarrow> Models c o"
  unfolding Percept_def by (metis HW2)

(* T3: two percepts at once means the vote has not resolved the ambiguity:
   every active column still holds both candidates. *)
theorem T3_unresolved_ambiguity:
  "Percept s o \<Longrightarrow> Percept s p \<Longrightarrow> Part c s \<Longrightarrow> Active c \<Longrightarrow> Candidate c o \<and> Candidate c p"
  unfolding Percept_def by blast

(* T4: understanding requires a reference-frame-anchored model. *)
theorem T4_understanding_needs_frame:
  "Understands s o \<Longrightarrow> \<exists>c r. Part c s \<and> Anchored c o r"
  by (metis HW1 HW4 HW5)

(* T5: under H1, a text-trained system understands nothing. *)
theorem T5_text_only_limit:
  "TextNoFrame \<Longrightarrow> TextTrained s \<Longrightarrow> \<not> Understands s o"
  unfolding TextNoFrame_def by (metis T4_understanding_needs_frame)

(* T6: a component of a modelled whole is itself anchored somewhere. *)
theorem T6_components_anchored:
  "Component p o \<Longrightarrow> Models c o \<Longrightarrow> \<exists>c' r. Anchored c' p r"
  by (metis HW1 HW6)

(* ---------------- Model checks ---------------- *)

(* M1: the axioms are consistent. *)
lemma M1_consistent: "False"
  nitpick [user_axioms, card system = 1, card column = 2, card obj = 2, card frame = 1, expect = genuine]
  oops

(* M2: modelling is not understanding (action-prediction is also needed). *)
lemma M2_model_not_understanding: "Models c o \<Longrightarrow> Part c s \<Longrightarrow> Understands s o"
  nitpick [user_axioms, card system = 1, card column = 1, card obj = 1, card frame = 1, expect = genuine]
  oops

(* M3: H1 is not forced, so the LLM question stays open. *)
lemma M3_text_limit_not_forced: "TextNoFrame"
  nitpick [user_axioms, card system = 1, card column = 1, card obj = 1, card frame = 1, expect = genuine]
  oops

(* M4: no homunculus. A percept does not need a single deciding column. *)
lemma M4_no_homunculus:
  "Percept s o \<Longrightarrow> \<exists>c. Part c s \<and> (\<forall>c'. Part c' s \<and> Active c' \<longrightarrow> c' = c)"
  nitpick [user_axioms, card system = 1, card column = 2, card obj = 1, card frame = 1, expect = genuine]
  oops

(* M5: the criterion is necessary, not sufficient (converse of HW4). *)
lemma M5_criterion_not_sufficient: "PredictsOwnAction s o \<Longrightarrow> Understands s o"
  nitpick [user_axioms, card system = 1, card column = 1, card obj = 1, card frame = 1, expect = genuine]
  oops

(* M6: learning can occur without a failed prediction (converse of HW3). *)
lemma M6_learning_without_error: "Learns c o \<Longrightarrow> Mismatch c o"
  nitpick [user_axioms, card system = 1, card column = 1, card obj = 1, card frame = 1, expect = genuine]
  oops

end
