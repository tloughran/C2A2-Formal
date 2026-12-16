theory C2A2_Integration_Hoffman
  imports Carroll Hoffman
begin

text \<open>C2A2 v0.3 -- Hoffman against Carroll.  DRAFT by Claude, 2026-12-10.
  These two are rivals, so this file is built differently from the earlier
  integrations.  It adds NO bridge axiom.  The candidate bridges are
  definitions (H1-H4), assumed only inside the theorems that name them.  That
  way the file can show exactly which shared assumptions make the two theories
  collide, without the session ever asserting a contradiction and without
  ruling for either side.

  Tom, 2026-12-10 (15:34): that there may be NO neutral ground between two
  traditions is asserted; whether any two traditions have some is an
  empirical question.  So H1-H4 stay as assumptions to be tested, never
  axioms.  He also confirmed HO3 (agents at every scale equally fundamental,
  "I think") and HO4 (a brain is not what is conscious).\<close>

consts
  he :: "hob \<Rightarrow> ent"    \<comment> \<open>a thing Hoffman speaks of, seen as a thing Carroll speaks of\<close>

definition same_fundamental :: bool where
  \<comment> \<open>H1: the two mean the same by "fundamental"\<close>
  "same_fundamental \<equiv> \<forall>x. fundamental (he x) \<longleftrightarrow> basic x"

definition core_in_spacetime :: bool where
  \<comment> \<open>H2: what Carroll's Core Theory speaks of are things in space and time\<close>
  "core_in_spacetime \<equiv> \<forall>x. fundamental (he x) \<longrightarrow> spatiotemporal x"

definition same_conscious :: bool where
  \<comment> \<open>H3: the two mean the same by "conscious"\<close>
  "same_conscious \<equiv> \<forall>x. conscious (he x) \<longleftrightarrow> hconscious x"

definition shared_ground :: bool where
  \<comment> \<open>H4: at least one thing Carroll counts as fundamental is a thing Hoffman speaks of\<close>
  "shared_ground \<equiv> \<exists>x. fundamental (he x)"

section \<open>Two independent collisions\<close>

theorem collision_over_spacetime:
  \<comment> \<open>Carroll: the fundamental things are in spacetime.  Hoffman: nothing in spacetime is fundamental.\<close>
  "same_fundamental \<and> core_in_spacetime \<and> shared_ground \<longrightarrow> False"
  unfolding same_fundamental_def core_in_spacetime_def shared_ground_def
  using spacetime_is_not_fundamental by blast

theorem collision_over_consciousness:
  \<comment> \<open>Carroll: nothing conscious is fundamental (CA6).  Hoffman: everything fundamental is conscious.\<close>
  "same_fundamental \<and> same_conscious \<and> shared_ground \<longrightarrow> False"
  unfolding same_fundamental_def same_conscious_def shared_ground_def
  using nothing_fundamental_lacks_experience CA6 by blast

section \<open>Each collision needs all three of its assumptions (nitpick must find a model)\<close>

lemma "same_fundamental \<and> core_in_spacetime"
  nitpick[satisfy, user_axioms, card hob = 1, card ent = 1, card voc = 1, card ptheory = 1, expect = genuine] oops
lemma "same_fundamental \<and> shared_ground"
  nitpick[satisfy, user_axioms, card hob = 1, card ent = 1, card voc = 1, card ptheory = 1, expect = genuine] oops
lemma "core_in_spacetime \<and> shared_ground"
  nitpick[satisfy, user_axioms, card hob = 2, card ent = 2, card voc = 1, card ptheory = 1, expect = genuine] oops
lemma "same_fundamental \<and> same_conscious"
  nitpick[satisfy, user_axioms, card hob = 1, card ent = 1, card voc = 1, card ptheory = 1, expect = genuine] oops
lemma "same_conscious \<and> shared_ground"
  nitpick[satisfy, user_axioms, card hob = 1, card ent = 1, card voc = 1, card ptheory = 1, expect = genuine] oops

section \<open>How each side reads the other when "fundamental" is NOT shared\<close>

theorem carrolls_fundamentals_are_hoffmans_icons:
  \<comment> \<open>from Hoffman's side: grant that the Core Theory's things are in spacetime, and each is an icon on some conscious agent's interface, with no causal power\<close>
  "core_in_spacetime \<and> fundamental (he x)
     \<longrightarrow> \<not> basic x \<and> (\<exists>a. cagent a \<and> icon_of x a) \<and> (\<forall>y. \<not> hcauses x y)"
  unfolding core_in_spacetime_def
  using HO1 spacetime_is_not_fundamental spacetime_objects_cause_nothing by blast

theorem hoffmans_agents_are_carrolls_emergents:
  \<comment> \<open>from Carroll's side: grant that "conscious" is shared and that a conscious agent is real, and it is fixed by something fundamental in Carroll's sense\<close>
  "same_conscious \<and> cagent x \<and> real (he x) \<longrightarrow> (\<exists>y. fundamental y \<and> fixed_by (he x) y)"
  unfolding same_conscious_def
  using HO4 real_consciousness_is_emergent by blast

lemma "same_conscious \<and> core_in_spacetime \<and> shared_ground \<and> (\<exists>x. cagent x \<and> real (he x))"
  \<comment> \<open>the two readings can be held together, as long as "fundamental" is not shared\<close>
  nitpick[satisfy, user_axioms, card hob = 2, card ent = 2, card voc = 2, card ptheory = 1, expect = genuine] oops

end
