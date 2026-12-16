theory C2A2_Integration_FEP
  imports Csf.C2A2_Integration_SameFEP
begin

text \<open>C2A2 -- one free energy principle for Fields, Friston and Levin, asserted.
  DRAFT by Claude, 2026-12-14.  Tom, 2026-12-14: "Assert it as fact.  Fields's
  'anthropic FEP' is precisely everyone else's FEP."

  B22-B24 assert the postulate SF1-SF3 of C2A2_Integration_SameFEP.  That file
  stays as the record of which part gives which result, checked without these
  axioms.  Its N3 (observable does not give minimizing) and its note that FD1
  is untouched describe the hypothesis-only state; B25 below changes that.

  B25 is Tom's ruling: Fields's FD1 (Observable gives Sustainable) is the same
  principle as Friston's FR1, which Levin's FEP already runs through (B4-B5).
  What is observable is what persists; what is sustainable is what conforms.
  Fields indexes both by environment, Friston by thing alone, so B25 matches
  "in some environment" to the Friston predicate.\<close>

axiomatization where
  B22: "SF1" and
       \<comment> \<open>Bridge: minimizing VFE in some environment is conforming.\<close>
  B23: "SF2" and
       \<comment> \<open>Bridge: weak coupling with many degrees of freedom is persisting.\<close>
  B24: "SF3" and
       \<comment> \<open>Bridge: Levin to Fields to Friston agrees with Levin to Friston.\<close>
  B25a: "(\<exists>e. Observable s e) \<longleftrightarrow> persists (ff s)" and
       \<comment> \<open>Bridge (Tom): what can be observed is what persists.\<close>
  B25b: "(\<exists>e. Sustainable s e) \<longleftrightarrow> conforms (ff s)"
       \<comment> \<open>Bridge (Tom): a sustainable interaction is conforming to the principle.\<close>

section \<open>What follows\<close>

theorem goal_pursuers_are_observable_and_sustainable:
  assumes "pursues a g"
  shows "(\<exists>e. Observable (la a) e) \<and> (\<exists>e. Sustainable (la a) e)"
proof -
  have P: "persists (ff (la a))" using assms B5 B24 unfolding SF3_def by simp
  have C: "conforms (ff (la a))" using P FR1 FR2 by blast
  show ?thesis using P C B25a B25b by blast
qed

theorem goal_pursuers_sit_in_the_window:
  \<comment> \<open>Fields's T1 reaches Levin: a goal-pursuer exchanges information with some environment without being destroyed by it.\<close>
  "pursues a g \<Longrightarrow> \<exists>e. Exchanges (la a) e \<and> \<not> Destroys e (la a)"
  using goal_pursuers_are_observable_and_sustainable T1_window by blast

theorem lv1_puts_every_agent_in_the_window:
  \<comment> \<open>IF no agent sits at zero (LV1, not assumed), THEN every agent is observable and in the window.\<close>
  "(\<forall>a. \<exists>g. pursues a g) \<Longrightarrow> \<forall>a. \<exists>e. Observable (la a) e \<and> Exchanges (la a) e \<and> \<not> Destroys e (la a)"
  using goal_pursuers_are_observable_and_sustainable T1_window by blast

theorem the_observable_are_complex:
  \<comment> \<open>The anthropic FEP has complexity built in: whatever is observable is weakly coupled somewhere and has many degrees of freedom.\<close>
  "Observable s e \<Longrightarrow> ManyDOF s \<and> (\<exists>e'. WeaklyCoupled s e')"
proof -
  assume "Observable s e"
  then have "persists (ff s)" using B25a by blast
  then show ?thesis using B23 unfolding SF2_def by blast
qed

theorem the_observable_minimize:
  \<comment> \<open>FD1 and FD4 now meet: whatever is observable minimizes VFE in some environment.\<close>
  "Observable s e \<Longrightarrow> \<exists>e'. MinimizesVFE s e'"
proof -
  assume "Observable s e"
  then have "persists (ff s)" using B25a by blast
  then have "conforms (ff s)" using FR1 FR2 by blast
  then show ?thesis using B22 unfolding SF1_def by blast
qed

theorem sustainable_is_minimizing:
  \<comment> \<open>Sustainable somewhere and minimizing somewhere coincide.\<close>
  "(\<exists>e. Sustainable s e) \<longleftrightarrow> (\<exists>e. MinimizesVFE s e)"
proof
  assume "\<exists>e. Sustainable s e"
  then have "conforms (ff s)" using B25b by blast
  then show "\<exists>e. MinimizesVFE s e" using B22 unfolding SF1_def by blast
next
  assume "\<exists>e. MinimizesVFE s e"
  then have "conforms (ff s)" using B22 unfolding SF1_def by blast
  then show "\<exists>e. Sustainable s e" using B25b by blast
qed

theorem whatever_persists_is_in_the_window:
  \<comment> \<open>Friston's lasting things, seen as Fields systems, exchange information without being destroyed.\<close>
  "persists (ff s) \<Longrightarrow> \<exists>e. Exchanges s e \<and> \<not> Destroys e s"
  using B25a T1_window by blast

section \<open>What still does not follow (Nitpick must find a countermodel)\<close>

lemma K1_joint_consistent:
  \<comment> \<open>All bridges B4-B8, B22-B25 with Levin, Friston and Fields, a goal-pursuer present.\<close>
  "\<not> (\<exists>a g. pursues a g)"
  nitpick[user_axioms, card ag = 1, card goal = 1, card sys = 1, card st = 1, card fsys = 1, card fenv = 1, card fform = 1, card fproc = 1, card fobs = 1, expect = genuine]
  oops

lemma K2_lv1_not_forced:
  "\<forall>a. \<exists>g. pursues a g"
  nitpick[user_axioms, card ag = 1, card goal = 1, card sys = 1, card st = 1, card fsys = 1, card fenv = 1, card fform = 1, card fproc = 1, card fobs = 1, expect = genuine]
  oops

lemma K3_environment_still_matters:
  \<comment> \<open>Observable in e gives minimizing somewhere, not necessarily in e.\<close>
  "Observable s e \<Longrightarrow> MinimizesVFE s e"
  nitpick[user_axioms, card ag = 1, card goal = 1, card sys = 1, card st = 1, card fsys = 1, card fenv = 2, card fform = 1, card fproc = 1, card fobs = 1, expect = genuine]
  oops

lemma K4_observable_need_not_pursue_goals:
  \<comment> \<open>Being observable does not make a Levin agent a goal-pursuer.\<close>
  "Observable (la a) e \<Longrightarrow> \<exists>g. pursues a g"
  nitpick[user_axioms, card ag = 1, card goal = 1, card sys = 1, card st = 1, card fsys = 1, card fenv = 1, card fform = 1, card fproc = 1, card fobs = 1, expect = genuine]
  oops

lemma K5_triviality_still_answered_not_all:
  \<comment> \<open>Fields's M3 survives the bridges: not every system pursues a goal.\<close>
  "\<forall>s. \<exists>e. PursuesGoal s e"
  nitpick[user_axioms, card ag = 1, card goal = 1, card sys = 1, card st = 1, card fsys = 2, card fenv = 1, card fform = 1, card fproc = 1, card fobs = 1, expect = genuine]
  oops

lemma K6_triviality_still_answered_not_none:
  \<comment> \<open>... and M4: some system may pursue one.\<close>
  "\<not> (\<exists>s e. PursuesGoal s e)"
  nitpick[user_axioms, card ag = 1, card goal = 1, card sys = 1, card st = 1, card fsys = 2, card fenv = 1, card fform = 1, card fproc = 1, card fobs = 1, expect = genuine]
  oops

lemma K7_window_still_not_sufficient:
  \<comment> \<open>Fields's M8 survives: in the window is not yet observable.\<close>
  "Exchanges s e \<Longrightarrow> \<not> Destroys e s \<Longrightarrow> Observable s e"
  nitpick[user_axioms, card ag = 1, card goal = 1, card sys = 1, card st = 1, card fsys = 1, card fenv = 1, card fform = 1, card fproc = 1, card fobs = 1, expect = genuine]
  oops

end
