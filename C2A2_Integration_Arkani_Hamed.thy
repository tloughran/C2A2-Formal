theory C2A2_Integration_Arkani_Hamed
  imports C2A2_Integration_Wolfram Arkani_Hamed
begin

text \<open>C2A2 v0.4 -- Arkani-Hamed against Wolfram and Hoffman: spacetime with
  and without an onlooker.  DRAFT by Claude, 2026-12-11.

  NO new bridge axiom.  A1-A8 are definitions, assumed only inside the
  theorems that name them.  None has been ruled on by Tom.

  Result in one line: all three hold that spacetime is not fundamental, and
  they agree on little else about it.  For Wolfram and for Hoffman an item in
  space and time is what some observer or agent makes of things; for
  Arkani-Hamed it is read off a geometry with no onlooker in the reading.  If
  "what an observer makes" means "varies with the observer", the same
  spacetime cannot be both.  This is the vault's FINDING-061 (the resemblance
  between the half-space cut and observer sampling is a homonym) as a
  theorem.\<close>

consts
  wa :: "wob \<Rightarrow> aob"   \<comment> \<open>a thing Wolfram speaks of, seen as a thing Arkani-Hamed speaks of\<close>
  ha :: "hob \<Rightarrow> aob"   \<comment> \<open>a thing Hoffman speaks of, seen as a thing Arkani-Hamed speaks of\<close>

definition wa_same_spacetime :: bool where
  \<comment> \<open>A1: Wolfram and Arkani-Hamed mean the same by "an item in space and time"\<close>
  "wa_same_spacetime \<equiv> \<forall>x. wspatiotemporal x \<longleftrightarrow> aspatiotemporal (wa x)"

definition constructs_vary_with_the_observer :: bool where
  \<comment> \<open>A2: what an observer makes of its sample varies with who the observer is\<close>
  "constructs_vary_with_the_observer \<equiv> \<forall>x a. construct_of x a \<longrightarrow> observer_indexed (wa x)"

definition wa_same_fundamental :: bool where
  \<comment> \<open>A3: the two mean the same by "fundamental"\<close>
  "wa_same_fundamental \<equiv> \<forall>x. wbasic x \<longleftrightarrow> abasic (wa x)"

definition ruliad_is_a_geometry :: bool where
  \<comment> \<open>A4: the ruliad is one of the positive geometries (the vault's open question 7, read strongly)\<close>
  "ruliad_is_a_geometry \<equiv> geom (wa ruliad)"

definition ha_same_spacetime :: bool where
  \<comment> \<open>A5: Hoffman and Arkani-Hamed mean the same by "an item in space and time"\<close>
  "ha_same_spacetime \<equiv> \<forall>x. spatiotemporal x \<longleftrightarrow> aspatiotemporal (ha x)"

definition icons_vary_with_the_agent :: bool where
  \<comment> \<open>A6: an icon varies with whose interface it is on\<close>
  "icons_vary_with_the_agent \<equiv> \<forall>x a. icon_of x a \<longrightarrow> observer_indexed (ha x)"

definition ha_same_fundamental :: bool where
  \<comment> \<open>A7: the two mean the same by "fundamental"\<close>
  "ha_same_fundamental \<equiv> \<forall>x. basic x \<longleftrightarrow> abasic (ha x)"

definition geometries_are_agents :: bool where
  \<comment> \<open>A8: every positive geometry is a conscious agent (a network of them counts as one, by HO7) seen from outside: the vault's speculative PRS-03\<close>
  "geometries_are_agents \<equiv> \<forall>g. geom g \<longrightarrow> (\<exists>a. cagent a \<and> ha a = g)"

section \<open>Consistency (nitpick must find a model, or the build fails)\<close>

lemma True
  nitpick[satisfy, user_axioms, card hob = 1, card kob = 1, card wob = 1, card aob = 1, card atheory = 1, card htime = 1, card ktime = 1, card wtime = 1, expect = genuine] oops
lemma "wa_same_spacetime \<and> wa_same_fundamental \<and> ruliad_is_a_geometry \<and> (\<exists>x. wspatiotemporal x)"
  \<comment> \<open>one spacetime, one sense of "fundamental", and the ruliad as the geometry behind it\<close>
  nitpick[satisfy, user_axioms, card hob = 1, card kob = 1, card wob = 3, card aob = 3, card atheory = 1, card htime = 1, card ktime = 1, card wtime = 1, expect = genuine] oops
lemma "constructs_vary_with_the_observer \<and> (\<exists>x. wspatiotemporal x)"   \<comment> \<open>A2 alone is harmless\<close>
  nitpick[satisfy, user_axioms, card hob = 1, card kob = 1, card wob = 3, card aob = 2, card atheory = 1, card htime = 1, card ktime = 1, card wtime = 1, expect = genuine] oops
lemma "ha_same_spacetime \<and> ha_same_fundamental \<and> geometries_are_agents \<and> (\<exists>x. spatiotemporal x)"
  \<comment> \<open>physics from consciousness: an item in space and time derived from a geometry that is an agent\<close>
  nitpick[satisfy, user_axioms, card hob = 2, card kob = 1, card wob = 1, card aob = 2, card atheory = 1, card htime = 1, card ktime = 1, card wtime = 1, expect = genuine] oops
lemma "icons_vary_with_the_agent \<and> (\<exists>x. spatiotemporal x)"   \<comment> \<open>A6 alone is harmless\<close>
  nitpick[satisfy, user_axioms, card hob = 2, card kob = 1, card wob = 1, card aob = 2, card atheory = 1, card htime = 1, card ktime = 1, card wtime = 1, expect = genuine] oops

section \<open>Where Arkani-Hamed parts from the other two\<close>

theorem collision_over_the_onlooker_wolfram:
  \<comment> \<open>Wolfram's spacetime is made by observers like us; Arkani-Hamed's has no onlooker in it\<close>
  "wa_same_spacetime \<and> constructs_vary_with_the_observer \<and> (\<exists>x. wspatiotemporal x) \<longrightarrow> False"
  unfolding wa_same_spacetime_def constructs_vary_with_the_observer_def
  by (metis WO3 nothing_in_spacetime_varies_with_the_onlooker)

theorem collision_over_the_onlooker_hoffman:
  \<comment> \<open>Hoffman's spacetime is icons on interfaces; the same collision\<close>
  "ha_same_spacetime \<and> icons_vary_with_the_agent \<and> (\<exists>x. spatiotemporal x) \<longrightarrow> False"
  unfolding ha_same_spacetime_def icons_vary_with_the_agent_def
  by (metis HO1 nothing_in_spacetime_varies_with_the_onlooker)

section \<open>Where they agree, given the assumptions named\<close>

theorem spacetime_is_derived_on_both_readings:
  \<comment> \<open>one item, two accounts of where it comes from: an observer like us, and a geometry\<close>
  "wa_same_spacetime \<and> wspatiotemporal x
     \<longrightarrow> \<not> wbasic x \<and> \<not> abasic (wa x) \<and> (\<exists>a. like_us a \<and> construct_of x a) \<and> (\<exists>g. geom g \<and> derived_from (wa x) g)"
  unfolding wa_same_spacetime_def
  by (metis WO3 AH1 AH2 AH6 spacetime_is_not_fundamental Wolfram.spacetime_is_not_fundamental)

theorem the_ruliad_would_answer_what_is_fundamental:
  \<comment> \<open>Arkani-Hamed leaves open what is rock bottom; read as a geometry, the ruliad fills the gap, and is derived from nothing\<close>
  "wa_same_fundamental \<and> ruliad_is_a_geometry
     \<longrightarrow> geom (wa ruliad) \<and> abasic (wa ruliad) \<and> \<not> (\<exists>g. derived_from (wa ruliad) g)"
  unfolding wa_same_fundamental_def ruliad_is_a_geometry_def
  using WO1 AH6 by blast

theorem physics_from_consciousness:
  \<comment> \<open>PRS-03 as a theorem: if the geometries are agents, each is fundamental, and every item in space and time is derived from something fundamental\<close>
  "ha_same_fundamental \<and> geometries_are_agents
     \<longrightarrow> (\<forall>g. geom g \<longrightarrow> abasic g) \<and> (\<forall>x. aspatiotemporal x \<longrightarrow> (\<exists>g. abasic g \<and> derived_from x g))"
  unfolding ha_same_fundamental_def geometries_are_agents_def
  by (metis HO3 AH1 AH2)

section \<open>What does NOT follow (nitpick must find a countermodel)\<close>

lemma "wa_same_spacetime \<longrightarrow> constructs_vary_with_the_observer"   \<comment> \<open>sharing a spacetime does not force the onlooker reading of constructs\<close>
  nitpick[user_axioms, card hob = 1, card kob = 1, card wob = 2, card aob = 2, card atheory = 1, card htime = 1, card ktime = 1, card wtime = 1, expect = genuine] oops
lemma "ruliad_is_a_geometry \<longrightarrow> wa_same_fundamental"   \<comment> \<open>the ruliad could be a geometry without the two agreeing on what is fundamental\<close>
  nitpick[user_axioms, card hob = 1, card kob = 1, card wob = 2, card aob = 2, card atheory = 1, card htime = 1, card ktime = 1, card wtime = 1, expect = genuine] oops
lemma "ha_same_fundamental \<and> geometries_are_agents \<longrightarrow> ha_same_spacetime"   \<comment> \<open>physics from consciousness does not need a shared word for spacetime\<close>
  nitpick[user_axioms, card hob = 2, card kob = 1, card wob = 1, card aob = 2, card atheory = 1, card htime = 1, card ktime = 1, card wtime = 1, expect = genuine] oops

end
