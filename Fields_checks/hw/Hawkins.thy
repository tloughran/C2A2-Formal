theory Hawkins
  imports Main
begin

text \<open>C2A2 -- Jeff Hawkins: the Thousand Brains theory.  DRAFT, 12th of the 15
  thinkers.  First drafted in a cloud session without Isabelle
  (Hawkins_draft.thy, kept unchanged beside this file); names matched to the
  house vocabulary and checked by Isabelle on the Mini on 2026-12-13.
  LogiKEy style: plain HOL, axioms stated openly, nitpick for consistency and
  for countermodels.  Sources: his C2A2 wiki page and prs_triplets.md (PRS
  ids in the comments are the draft's; the PRS-Formal links map has NOT been
  updated for this file).  Every axiom is a reading of him, not his wording.

  Not formalized: the thalamus as reference-frame transformer (PRS-19; its
  rival is Friston's precision-weighting, and stating either would build the
  dispute into the joint theory); numbers (150,000 columns, majority vs
  unanimous voting, sparse distributed representations); his agnosticism
  about consciousness.  No time index.

  Optional hypothesis, stated as a definition and never assumed: HWH1
  text_no_frame.  (The draft called it H1; renamed because H1-H4 are
  Hoffman's named assumptions.)

  Changes from the draft beyond renaming: the draft used o as a variable,
  which HOL reads as function composition, so the draft does not parse;
  it is x here.  Axioms and theorems use --> instead of ==>.\<close>

typedecl hwsys     \<comment> \<open>a brain, or an artificial system\<close>
typedecl hwcol     \<comment> \<open>a cortical column, or its artificial counterpart\<close>
typedecl hwob      \<comment> \<open>an object or concept that can be modelled\<close>
typedecl hwframe   \<comment> \<open>a reference frame\<close>

consts
  hwpart        :: "hwcol \<Rightarrow> hwsys \<Rightarrow> bool"   \<comment> \<open>c is a column of s (Levin has part)\<close>
  hwactive      :: "hwcol \<Rightarrow> bool"            \<comment> \<open>(Friston has active)\<close>
  models        :: "hwcol \<Rightarrow> hwob \<Rightarrow> bool"    \<comment> \<open>c holds a complete model of x\<close>
  anchored      :: "hwcol \<Rightarrow> hwob \<Rightarrow> hwframe \<Rightarrow> bool"   \<comment> \<open>c's model of x is anchored to frame r\<close>
  hwcandidate   :: "hwcol \<Rightarrow> hwob \<Rightarrow> bool"    \<comment> \<open>c votes that x may be what is sensed (Arkani-Hamed has candidate)\<close>
  mismatch      :: "hwcol \<Rightarrow> hwob \<Rightarrow> bool"    \<comment> \<open>c's prediction about x failed\<close>
  learns        :: "hwcol \<Rightarrow> hwob \<Rightarrow> bool"
  component     :: "hwob \<Rightarrow> hwob \<Rightarrow> bool"     \<comment> \<open>component p x: p's model enters x's as a feature\<close>
  hwunderstands :: "hwsys \<Rightarrow> hwob \<Rightarrow> bool"    \<comment> \<open>(McGilchrist has understands)\<close>
  predicts_own_action :: "hwsys \<Rightarrow> hwob \<Rightarrow> bool"   \<comment> \<open>s can predict what its own actions on x will reveal\<close>
  text_trained  :: "hwsys \<Rightarrow> bool"

definition percept :: "hwsys \<Rightarrow> hwob \<Rightarrow> bool" where
  \<comment> \<open>Thousand Brains voting: x is the percept of s when some column of s is
     active and every active column of s has x among its candidates.  No
     column is privileged.\<close>
  "percept s x \<equiv> (\<exists>c. hwpart c s \<and> hwactive c) \<and> (\<forall>c. hwpart c s \<and> hwactive c \<longrightarrow> hwcandidate c x)"

axiomatization where
  HW1: "models c x \<longrightarrow> (\<exists>r. anchored c x r)" and
       \<comment> \<open>Every model is anchored to a reference frame.\<close>
  HW2: "hwcandidate c x \<longrightarrow> models c x" and
       \<comment> \<open>A column votes only for what it models in full.\<close>
  HW3: "mismatch c x \<longrightarrow> learns c x" and
       \<comment> \<open>Prediction error drives learning.\<close>
  HW4: "hwunderstands s x \<longrightarrow> predicts_own_action s x" and
       \<comment> \<open>The criterion for understanding.  PRS-21\<close>
  HW5: "predicts_own_action s x \<longrightarrow> (\<exists>c. hwpart c s \<and> models c x)" and
       \<comment> \<open>Predicting one's own sensorimotor future needs a model.\<close>
  HW6: "component p x \<and> models c x \<longrightarrow> (\<exists>c'. models c' p)" and
       \<comment> \<open>Hierarchy is composition: a component is itself modelled.  PRS-20\<close>
  HW7: "\<not> component x x"

section \<open>Optional hypothesis (premise, not axiom)\<close>

definition text_no_frame :: bool where   \<comment> \<open>HWH1.  PRS-21; kept optional (wiki question 10), as LV1 was\<close>
  "text_no_frame \<equiv> \<forall>s c x r. text_trained s \<and> hwpart c s \<longrightarrow> \<not> anchored c x r"

section \<open>Consistency (nitpick must find a model, or the build fails)\<close>

lemma True   \<comment> \<open>M1\<close>
  nitpick[satisfy, user_axioms, card hwsys = 1, card hwcol = 2, card hwob = 2, card hwframe = 1, expect = genuine] oops

section \<open>What follows\<close>

theorem percept_anchored: "percept s x \<longrightarrow> (\<exists>c r. hwpart c s \<and> anchored c x r)"   \<comment> \<open>draft T1\<close>
  unfolding percept_def by (metis HW1 HW2)

theorem thousand_models: "percept s x \<and> hwpart c s \<and> hwactive c \<longrightarrow> models c x"   \<comment> \<open>draft T2\<close>
  unfolding percept_def by (metis HW2)

theorem unresolved_ambiguity:   \<comment> \<open>draft T3: two percepts at once means every active column still holds both\<close>
  "percept s x \<and> percept s p \<and> hwpart c s \<and> hwactive c \<longrightarrow> hwcandidate c x \<and> hwcandidate c p"
  unfolding percept_def by blast

theorem understanding_needs_frame: "hwunderstands s x \<longrightarrow> (\<exists>c r. hwpart c s \<and> anchored c x r)"   \<comment> \<open>draft T4\<close>
  by (metis HW1 HW4 HW5)

theorem text_trained_understands_nothing_given_HWH1:   \<comment> \<open>draft T5\<close>
  "text_no_frame \<and> text_trained s \<longrightarrow> \<not> hwunderstands s x"
  unfolding text_no_frame_def by (metis understanding_needs_frame)

theorem components_anchored: "component p x \<and> models c x \<longrightarrow> (\<exists>c' r. anchored c' p r)"   \<comment> \<open>draft T6\<close>
  using HW1 HW6 by blast   \<comment> \<open>draft had metis, which hangs instead of failing if HW1 is weakened\<close>

section \<open>What does NOT follow (nitpick must find a countermodel)\<close>

lemma "models c x \<and> hwpart c s \<longrightarrow> hwunderstands s x"   \<comment> \<open>M2: modelling is not understanding\<close>
  nitpick[user_axioms, card hwsys = 1, card hwcol = 1, card hwob = 1, card hwframe = 1, expect = genuine] oops
lemma "text_no_frame"   \<comment> \<open>M3: the axioms do not force HWH1\<close>
  nitpick[user_axioms, card hwsys = 1, card hwcol = 1, card hwob = 1, card hwframe = 1, expect = genuine] oops
lemma "percept s x \<longrightarrow> (\<exists>c. hwpart c s \<and> (\<forall>c'. hwpart c' s \<and> hwactive c' \<longrightarrow> c' = c))"   \<comment> \<open>M4: no homunculus; a percept needs no single deciding column\<close>
  nitpick[user_axioms, card hwsys = 1, card hwcol = 2, card hwob = 1, card hwframe = 1, expect = genuine] oops
lemma "predicts_own_action s x \<longrightarrow> hwunderstands s x"   \<comment> \<open>M5: the criterion is necessary, not sufficient\<close>
  nitpick[user_axioms, card hwsys = 1, card hwcol = 1, card hwob = 1, card hwframe = 1, expect = genuine] oops
lemma "learns c x \<longrightarrow> mismatch c x"   \<comment> \<open>M6: learning can happen without a failed prediction\<close>
  nitpick[user_axioms, card hwsys = 1, card hwcol = 1, card hwob = 1, card hwframe = 1, expect = genuine] oops

end
