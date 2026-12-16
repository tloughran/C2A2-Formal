theory C2A2_Integration_Friston
  imports Levin Friston
begin

text \<open>C2A2 v0.1 -- an integration of Levin and Friston.  DRAFT by Claude, 2026-12-09.
  The bridges are hypotheses, stated as axioms so that everything resting on
  them is visible.  They are numbered on from B1-B3 (Levin, Loughran, MacIntyre).

  The point of this file is vault question Q15 on the Friston wiki: after
  Friston's own "as if" deflation (PRS-42), is the Friston-Levin bridge weakened
  or relocated?  The bridges below carry only the "as if" reading.  The literal
  reading is then tested as a separate, unassumed hypothesis.\<close>

consts
  fs :: "ag \<Rightarrow> sys"    \<comment> \<open>a Levin agent, seen as a Friston thing\<close>
  gs :: "goal \<Rightarrow> st"   \<comment> \<open>a Levin goal, seen as a state a thing can be in\<close>

axiomatization where
  B4: "pursues a g \<longrightarrow> expects (fs a) (gs g)" and
      \<comment> \<open>Bridge: a goal pursued is a characteristic state expected ("target morphology as prior", PRS-08).\<close>
  B5: "pursues a g \<longrightarrow> persists (fs a) \<and> active (fs a)" and
      \<comment> \<open>Bridge: whatever pursues a goal is a lasting thing that can act.\<close>
  B6: "part b a \<longrightarrow> subsys (fs b) (fs a)"
      \<comment> \<open>Bridge: Levin's parthood is nesting of blankets.\<close>

section \<open>Joint consistency\<close>

lemma "\<exists>a b. joined b a"
  nitpick[satisfy, user_axioms, card ag = 2, card goal = 1, card sys = 2, card st = 1, expect = genuine] oops

section \<open>What the integration yields\<close>

theorem pursuit_is_describable:
  \<comment> \<open>every Levin goal-pursuer falls under the free energy principle and acts toward its goal\<close>
  "pursues a g \<longrightarrow> conforms (fs a) \<and> acts_toward (fs a) (gs g)"
  using B4 B5 FR1 FR2 FR5 by blast

theorem collective_prior_beyond_parts:
  \<comment> \<open>a Levin collective expects a state that lies outside every part's cognitive light cone\<close>
  "collective a \<longrightarrow>
     (\<exists>g. expects (fs a) (gs g) \<and> conforms (fs a) \<and> (\<forall>b. part b a \<longrightarrow> \<not> within g b))"
  by (metis B4 B5 LV4 FR1 FR2)

theorem lv1_gives_universal_fep:
  \<comment> \<open>IF no agent sits at zero (Levin's LV1, not assumed), THEN every agent falls under the principle\<close>
  "(\<forall>a. \<exists>g. pursues a g) \<longrightarrow> (\<forall>a. conforms (fs a))"
  by (metis B5 FR1 FR2)

section \<open>Q15: the literal reading is an extra hypothesis (satisfiable, and refutable)\<close>

text \<open>"Whatever pursues a goal literally infers" is what Levin's basal-cognition
  claim needs.  The two checks show the joint theory neither delivers it nor
  excludes it.  So the bridge is relocated rather than broken: the literal
  reading has to be earned by Levin's evidence, not borrowed from the FEP.\<close>

lemma "(\<exists>a g. pursues a g) \<and> (\<forall>a g. pursues a g \<longrightarrow> infers (fs a))"
  nitpick[satisfy, user_axioms, card ag = 1, card goal = 1, card sys = 1, card st = 1, expect = genuine] oops
lemma "pursues a g \<longrightarrow> infers (fs a)"
  nitpick[user_axioms, card ag = 1, card goal = 1, card sys = 1, card st = 1, expect = genuine] oops

section \<open>What does NOT follow (nitpick must find a countermodel)\<close>

lemma "\<forall>a. \<exists>g. pursues a g"   \<comment> \<open>LV1 is still not derivable: Friston does not supply it\<close>
  nitpick[user_axioms, card ag = 1, card goal = 1, card sys = 1, card st = 1, expect = genuine] oops
lemma "conforms (fs a) \<longrightarrow> (\<exists>g. pursues a g)"  \<comment> \<open>falling under the principle does not make a thing a goal-pursuer\<close>
  nitpick[user_axioms, card ag = 1, card goal = 1, card sys = 1, card st = 1, expect = genuine] oops

section \<open>B8: the literal reading, put into the bridge (Tom, 2026-12-10)\<close>

text \<open>Tom ruled on 2026-12-10 that the literal reading belongs in the bridge: no
  principle divides "describable as inferring" from "inferring" along Levin's
  spectrum.  B8 is stated AFTER the Q15 checks on purpose.  Everything above
  this line was checked without it, so the record stands that Friston's
  principle and bridges B4-B6 do not by themselves deliver the literal reading.
  B8 is an added hypothesis of the integration, not a result.\<close>

axiomatization where
  B8: "pursues a g \<longrightarrow> infers (fs a)"
      \<comment> \<open>Bridge: whatever pursues a goal literally infers.\<close>

lemma "\<exists>a b. joined b a"   \<comment> \<open>still jointly consistent, with a collective\<close>
  nitpick[satisfy, user_axioms, card ag = 2, card goal = 1, card sys = 2, card st = 1, expect = genuine] oops

theorem collectives_literally_infer:
  "collective a \<longrightarrow> infers (fs a)"
  by (metis B8 LV4)

theorem lv1_gives_universal_inference:
  \<comment> \<open>IF no agent sits at zero (LV1, not assumed), THEN every agent literally infers\<close>
  "(\<forall>a. \<exists>g. pursues a g) \<longrightarrow> (\<forall>a. infers (fs a))"
  using B8 by blast

lemma "infers (fs a) \<longrightarrow> (\<exists>g. pursues a g)"   \<comment> \<open>the converse is not claimed\<close>
  nitpick[user_axioms, card ag = 1, card goal = 1, card sys = 1, card st = 1, expect = genuine] oops
lemma "conforms (fs a) \<longrightarrow> infers (fs a)"   \<comment> \<open>B8 covers goal-pursuers only: a thing can still fit the description without literally inferring\<close>
  nitpick[user_axioms, card ag = 1, card goal = 1, card sys = 1, card st = 1, expect = genuine] oops

end
