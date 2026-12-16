theory C2A2_Integration_SameFEP
  imports "C2A2_Formal.C2A2_Integration_Friston" "Cf.Fields_Anthropic_FEP"
begin

text \<open>C2A2 -- a postulate that Fields, Friston and Levin hold the same free
  energy principle, and what follows from it (Tom, 2026-12-14: "something like
  a system postulate that Fields, Friston and Levin's take on FEP are the same,
  and see what follows").  DRAFT by Claude, 2026-12-14.

  The postulate is three named hypotheses, stated as definitions.  NO axiom is
  added: every result below says which parts it needs.  The two maps are bare
  constants, so on their own they assert nothing.

  The three takes as the files state them:
  - Fields FD4: WeaklyCoupled s e and ManyDOF s give MinimizesVFE s e.
  - Friston FR1 with FR2: persists s gives conforms s.
  - Levin: no FEP statement of his own.  It reaches him through B4-B5
    (C2A2_Integration_Friston): a goal-pursuer persists, so it conforms.  His
    "sufficiently complex systems" restriction is prose in Levin.thy only.

  The parts:
  - SF1 (same principle): a Fields system minimizes VFE in some environment
    exactly when its Friston counterpart conforms.
  - SF2 (same scope): a Fields system is weakly coupled in some environment and
    has many degrees of freedom exactly when its Friston counterpart persists.
  - SF3 (one system, three descriptions): each Levin agent has a Fields
    counterpart whose Friston counterpart is the agent's own (ff (la a) = fs a).

  Not covered: Fields's FD1, the FEP read as an anthropic principle
  (Observable gives Sustainable).  It is a different statement from FD4, and
  the postulate does not identify it with anything (see N3).\<close>

consts
  ff :: "fsys \<Rightarrow> sys"   \<comment> \<open>a Fields system, seen as a Friston thing\<close>
  la :: "ag \<Rightarrow> fsys"    \<comment> \<open>a Levin agent, seen as a Fields system\<close>

definition SF1 :: bool where
  "SF1 \<equiv> \<forall>s. (\<exists>e. MinimizesVFE s e) \<longleftrightarrow> conforms (ff s)"

definition SF2 :: bool where
  "SF2 \<equiv> \<forall>s. ((\<exists>e. WeaklyCoupled s e) \<and> ManyDOF s) \<longleftrightarrow> persists (ff s)"

definition SF3 :: bool where
  "SF3 \<equiv> \<forall>a. ff (la a) = fs a"

definition SameFEP :: bool where
  "SameFEP \<equiv> SF1 \<and> SF2 \<and> SF3"

section \<open>What follows\<close>

theorem SF2_persisting_things_are_complex:
  \<comment> \<open>Friston's scope inside Fields's: whatever persists is weakly coupled and has many degrees of freedom.\<close>
  "SF2 \<Longrightarrow> persists (ff s) \<Longrightarrow> ManyDOF s \<and> (\<exists>e. WeaklyCoupled s e)"
  unfolding SF2_def by blast

theorem SF2_SF3_goal_pursuers_are_complex:
  \<comment> \<open>Levin's "sufficiently complex" recovered: every goal-pursuer has many degrees of freedom.\<close>
  "SF2 \<Longrightarrow> SF3 \<Longrightarrow> pursues a g \<Longrightarrow> ManyDOF (la a) \<and> (\<exists>e. WeaklyCoupled (la a) e)"
  unfolding SF2_def SF3_def using B5 by metis

theorem SF2_SF3_lv1_makes_every_agent_complex:
  \<comment> \<open>IF no agent sits at zero (LV1, not assumed), THEN no agent is simple.\<close>
  "SF2 \<Longrightarrow> SF3 \<Longrightarrow> (\<forall>a. \<exists>g. pursues a g) \<Longrightarrow> \<forall>a. ManyDOF (la a)"
  using SF2_SF3_goal_pursuers_are_complex by blast

theorem SF1_SF3_pursuit_is_minimizing:
  \<comment> \<open>Levin's goal-pursuit is Fields's free-energy minimizing.\<close>
  "SF1 \<Longrightarrow> SF3 \<Longrightarrow> pursues a g \<Longrightarrow> \<exists>e. MinimizesVFE (la a) e"
  unfolding SF1_def SF3_def using pursuit_is_describable by metis

theorem SF1_minimizers_act_toward_their_priors:
  \<comment> \<open>Friston's FR5 reaches Fields: a minimizer whose counterpart can act and expects c acts toward c.\<close>
  "SF1 \<Longrightarrow> MinimizesVFE s e \<Longrightarrow> active (ff s) \<Longrightarrow> expects (ff s) c \<Longrightarrow> acts_toward (ff s) c"
  unfolding SF1_def using FR5 by blast

theorem SF1_SF2_scopes_agree:
  \<comment> \<open>Under SF1 and SF2, FR1 and FD4 say the same thing about every Fields system.\<close>
  "SF1 \<Longrightarrow> SF2 \<Longrightarrow> persists (ff s) \<Longrightarrow> (\<exists>e. MinimizesVFE s e)"
  unfolding SF1_def SF2_def using FR1 FR2 by blast

section \<open>What does not follow (Nitpick must find a countermodel)\<close>

lemma N1_postulate_consistent:
  \<comment> \<open>The postulate holds together with Levin, Friston, bridges B4-B8 and Fields, with a goal-pursuer present.\<close>
  "\<not> (SameFEP \<and> (\<exists>a g. pursues a g))"
  nitpick[user_axioms, card ag = 1, card goal = 1, card sys = 1, card st = 1, card fsys = 1, card fenv = 1, card fform = 1, card fproc = 1, card fobs = 1, expect = genuine]
  oops

lemma N2_lv1_not_forced:
  "SameFEP \<Longrightarrow> \<forall>a. \<exists>g. pursues a g"
  nitpick[user_axioms, card ag = 1, card goal = 1, card sys = 1, card st = 1, card fsys = 1, card fenv = 1, card fform = 1, card fproc = 1, card fobs = 1, expect = genuine]
  oops

lemma N3_anthropic_fep_is_not_fd4:
  \<comment> \<open>Even under the postulate, being observable does not make a system a free-energy minimizer.\<close>
  "SameFEP \<Longrightarrow> Observable s e \<Longrightarrow> MinimizesVFE s e"
  nitpick[user_axioms, card ag = 1, card goal = 1, card sys = 1, card st = 1, card fsys = 1, card fenv = 1, card fform = 1, card fproc = 1, card fobs = 1, expect = genuine]
  oops

lemma N4_principle_alone_gives_no_complexity:
  \<comment> \<open>SF1 and SF3 without SF2: goal-pursuers need not have many degrees of freedom.  The complexity result rests on the shared scope.\<close>
  "SF1 \<Longrightarrow> SF3 \<Longrightarrow> pursues a g \<Longrightarrow> ManyDOF (la a)"
  nitpick[user_axioms, card ag = 1, card goal = 1, card sys = 1, card st = 1, card fsys = 1, card fenv = 1, card fform = 1, card fproc = 1, card fobs = 1, expect = genuine]
  oops

lemma N5_minimizers_need_not_pursue_goals:
  \<comment> \<open>The postulate does not make every complex minimizer a Levin goal-pursuer.\<close>
  "SameFEP \<Longrightarrow> MinimizesVFE (la a) e \<Longrightarrow> ManyDOF (la a) \<Longrightarrow> \<exists>g. pursues a g"
  nitpick[user_axioms, card ag = 1, card goal = 1, card sys = 1, card st = 1, card fsys = 1, card fenv = 1, card fform = 1, card fproc = 1, card fobs = 1, expect = genuine]
  oops

end
