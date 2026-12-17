theory C2A2_Integration_Arkani_Hamed
  imports C2A2_Integration_Wolfram Arkani_Hamed
begin

text \<open>C2A2 v0.4 -- Arkani-Hamed against Wolfram and Hoffman: spacetime with
  and without an onlooker.  DRAFT by Claude, 2026-12-11; reworked 2026-12-17
  on Tom's ruling (13:42, 13:46).

  NO new bridge axiom.  A1-A10 are definitions, assumed only inside the
  theorems that name them.  A2 and A6 were restated and A9, A10 added on
  2026-12-17.  Tom's rulings that day: A2 and A6 speak of variation across
  kinds only (13:46); "every construct varies across kinds" is too strong
  (14:02), so A2 and A6 now speak of items in space and time only, and his
  own wording, "some constructs vary across kinds", is a theorem below (agreed
  14:22, for A6 too); A10
  stays here as an assumption and not in Wolfram.thy (14:02).

  Result in one line: all three hold that spacetime is not fundamental, and
  the collision this file used to prove between them is gone.  For Wolfram
  and for Hoffman an item in space and time is what some kind of observer or
  agent makes of things; for Arkani-Hamed it is fixed by a geometry, by a
  derivation with no free parameter for an onlooker.  These collide only
  under A9 (what is so derived is there for every kind of observer), which
  is the old axiom AH7 and no word of Arkani-Hamed's.  Without A9 one
  spacetime can be both: what observers like us make in common, and what a
  geometry fixes.

  What changed, and why.  Until 2026-12-17 one predicate, "varies with who
  is looking", did two jobs: differing between two observers of one kind,
  and being there for one kind of observer and not for another.  Tom's
  objection: on the first reading A2 contradicts relativity, which Wolfram
  derives from observers like us making the same spacetime up to a choice of
  frame (A10).  Wolfram and Hoffman hold only the second.  The vault's
  FINDING-061 (the resemblance between the half-space cut and observer
  sampling is a homonym) supports "no onlooker parameter in the derivation"
  and nothing stronger.\<close>

consts
  wa :: "wob \<Rightarrow> aob"   \<comment> \<open>a thing Wolfram speaks of, seen as a thing Arkani-Hamed speaks of\<close>
  ha :: "hob \<Rightarrow> aob"   \<comment> \<open>a thing Hoffman speaks of, seen as a thing Arkani-Hamed speaks of\<close>

definition wa_same_spacetime :: bool where
  \<comment> \<open>A1: Wolfram and Arkani-Hamed mean the same by "an item in space and time"\<close>
  "wa_same_spacetime \<equiv> \<forall>x. wspatiotemporal x \<longleftrightarrow> aspatiotemporal (wa x)"

definition spacetime_varies_across_kinds :: bool where
  \<comment> \<open>A2 (restated 2026-12-17, twice): items in space and time are there for observers like us and not for every kind of observer.  Says nothing of other constructs: some may be common to every kind\<close>
  "spacetime_varies_across_kinds \<equiv> \<forall>x. wspatiotemporal x \<longrightarrow> varies_across_kinds (wa x)"

definition wa_same_fundamental :: bool where
  \<comment> \<open>A3: the two mean the same by "fundamental"\<close>
  "wa_same_fundamental \<equiv> \<forall>x. wbasic x \<longleftrightarrow> abasic (wa x)"

definition ruliad_is_a_geometry :: bool where
  \<comment> \<open>A4: the ruliad is one of the positive geometries (the vault's open question 7, read strongly)\<close>
  "ruliad_is_a_geometry \<equiv> geom (wa ruliad)"

definition ha_same_spacetime :: bool where
  \<comment> \<open>A5: Hoffman and Arkani-Hamed mean the same by "an item in space and time"\<close>
  "ha_same_spacetime \<equiv> \<forall>x. spatiotemporal x \<longleftrightarrow> aspatiotemporal (ha x)"

definition hspacetime_varies_across_kinds :: bool where
  \<comment> \<open>A6 (restated 2026-12-17, twice): items in space and time are there for one kind of agent and not for every kind.  Says nothing of other icons\<close>
  "hspacetime_varies_across_kinds \<equiv> \<forall>x. spatiotemporal x \<longrightarrow> varies_across_kinds (ha x)"

definition ha_same_fundamental :: bool where
  \<comment> \<open>A7: the two mean the same by "fundamental"\<close>
  "ha_same_fundamental \<equiv> \<forall>x. basic x \<longleftrightarrow> abasic (ha x)"

definition geometries_are_agents :: bool where
  \<comment> \<open>A8: every positive geometry is a conscious agent (a network of them counts as one, by HO7) seen from outside: the vault's speculative PRS-03\<close>
  "geometries_are_agents \<equiv> \<forall>g. geom g \<longrightarrow> (\<exists>a. cagent a \<and> ha a = g)"

definition no_parameter_no_variation :: bool where
  \<comment> \<open>A9 (2026-12-17): what is derived with no onlooker parameter is there for every kind of observer.  The old AH7, now only a named assumption\<close>
  "no_parameter_no_variation \<equiv> \<forall>x g. derived_from x g \<and> \<not> onlooker_parameter x g \<longrightarrow> \<not> varies_across_kinds x"

definition like_us_agree_up_to_frame :: bool where
  \<comment> \<open>A10 (2026-12-17): observers like us make the same spacetime, up to a choice of frame: relativity as Wolfram reads it\<close>
  "like_us_agree_up_to_frame \<equiv> \<forall>x a. like_us a \<and> construct_of x a \<longrightarrow> \<not> varies_within_kind (wa x)"

section \<open>Consistency (nitpick must find a model, or the build fails)\<close>

lemma True
  nitpick[satisfy, user_axioms, card hob = 1, card kob = 1, card wob = 1, card aob = 1, card atheory = 1, card htime = 1, card ktime = 1, card wtime = 1, expect = genuine] oops
lemma "wa_same_spacetime \<and> wa_same_fundamental \<and> ruliad_is_a_geometry \<and> (\<exists>x. wspatiotemporal x)"
  \<comment> \<open>one spacetime, one sense of "fundamental", and the ruliad as the geometry behind it\<close>
  nitpick[satisfy, user_axioms, card hob = 1, card kob = 1, card wob = 3, card aob = 3, card atheory = 1, card htime = 1, card ktime = 1, card wtime = 1, expect = genuine] oops
lemma "spacetime_varies_across_kinds \<and> (\<exists>x. wspatiotemporal x)"   \<comment> \<open>A2 alone is harmless\<close>
  nitpick[satisfy, user_axioms, card hob = 1, card kob = 1, card wob = 3, card aob = 2, card atheory = 1, card htime = 1, card ktime = 1, card wtime = 1, expect = genuine] oops
lemma "wa_same_spacetime \<and> spacetime_varies_across_kinds \<and> like_us_agree_up_to_frame \<and> (\<exists>x. wspatiotemporal x)"
  \<comment> \<open>THE COLLISION IS GONE: one spacetime, made by observers like us and by no other kind, the same for all of them up to frame, and fixed by a geometry\<close>
  nitpick[satisfy, user_axioms, card hob = 1, card kob = 1, card wob = 3, card aob = 2, card atheory = 1, card htime = 1, card ktime = 1, card wtime = 1, expect = genuine] oops
lemma "ha_same_spacetime \<and> ha_same_fundamental \<and> geometries_are_agents \<and> (\<exists>x. spatiotemporal x)"
  \<comment> \<open>physics from consciousness: an item in space and time derived from a geometry that is an agent\<close>
  nitpick[satisfy, user_axioms, card hob = 2, card kob = 1, card wob = 1, card aob = 2, card atheory = 1, card htime = 1, card ktime = 1, card wtime = 1, expect = genuine] oops
lemma "hspacetime_varies_across_kinds \<and> (\<exists>x. spatiotemporal x)"   \<comment> \<open>A6 alone is harmless\<close>
  nitpick[satisfy, user_axioms, card hob = 2, card kob = 1, card wob = 1, card aob = 2, card atheory = 1, card htime = 1, card ktime = 1, card wtime = 1, expect = genuine] oops
lemma "ha_same_spacetime \<and> hspacetime_varies_across_kinds \<and> (\<exists>x. spatiotemporal x)"
  \<comment> \<open>the same for Hoffman: one spacetime, icons for one kind of agent, fixed by a geometry\<close>
  nitpick[satisfy, user_axioms, card hob = 2, card kob = 1, card wob = 1, card aob = 2, card atheory = 1, card htime = 1, card ktime = 1, card wtime = 1, expect = genuine] oops

section \<open>Where Arkani-Hamed would part from the other two, and only under A9\<close>

theorem collision_only_under_A9_wolfram:
  \<comment> \<open>Wolfram's spacetime is there for observers like us and not for every kind; if what a geometry fixes is there for every kind, the two are not one spacetime\<close>
  "wa_same_spacetime \<and> spacetime_varies_across_kinds \<and> no_parameter_no_variation \<and> (\<exists>x. wspatiotemporal x) \<longrightarrow> False"
  unfolding wa_same_spacetime_def spacetime_varies_across_kinds_def no_parameter_no_variation_def
  by (metis AH2 AH7)

theorem collision_only_under_A9_hoffman:
  \<comment> \<open>Hoffman's spacetime is icons on one kind of agent's interface; the same conditional collision\<close>
  "ha_same_spacetime \<and> hspacetime_varies_across_kinds \<and> no_parameter_no_variation \<and> (\<exists>x. spatiotemporal x) \<longrightarrow> False"
  unfolding ha_same_spacetime_def hspacetime_varies_across_kinds_def no_parameter_no_variation_def
  by (metis AH2 AH7)

section \<open>Where they agree, given the assumptions named\<close>

theorem spacetime_is_derived_on_both_readings:
  \<comment> \<open>one item, two accounts of where it comes from: an observer like us, and a geometry\<close>
  "wa_same_spacetime \<and> wspatiotemporal x
     \<longrightarrow> \<not> wbasic x \<and> \<not> abasic (wa x) \<and> (\<exists>a. like_us a \<and> construct_of x a) \<and> (\<exists>g. geom g \<and> derived_from (wa x) g)"
  unfolding wa_same_spacetime_def
  by (metis WO3 AH1 AH2 AH6 spacetime_is_not_fundamental Wolfram.spacetime_is_not_fundamental)

theorem some_constructs_vary_across_kinds:
  \<comment> \<open>Tom's own wording of A2 (2026-12-17, 14:02), as a consequence: if anything is in space and time, some construct varies across kinds\<close>
  "spacetime_varies_across_kinds \<and> (\<exists>x. wspatiotemporal x) \<longrightarrow> (\<exists>x a. construct_of x a \<and> varies_across_kinds (wa x))"
  unfolding spacetime_varies_across_kinds_def
  by (metis WO3)

theorem some_icons_vary_across_kinds:
  "hspacetime_varies_across_kinds \<and> (\<exists>x. spatiotemporal x) \<longrightarrow> (\<exists>x a. icon_of x a \<and> varies_across_kinds (ha x))"
  unfolding hspacetime_varies_across_kinds_def
  by (metis HO1)

theorem made_in_common_and_fixed_by_a_geometry:
  \<comment> \<open>added 2026-12-17: what observers like us make in common, up to frame, is fixed by a geometry through a derivation with no onlooker parameter\<close>
  "wa_same_spacetime \<and> like_us_agree_up_to_frame \<and> wspatiotemporal x
     \<longrightarrow> (\<exists>a g. like_us a \<and> construct_of x a \<and> \<not> varies_within_kind (wa x)
               \<and> geom g \<and> derived_from (wa x) g \<and> \<not> onlooker_parameter (wa x) g)"
  unfolding wa_same_spacetime_def like_us_agree_up_to_frame_def
  by (metis WO3 AH1 AH2 AH7)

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

lemma "no_parameter_no_variation"   \<comment> \<open>A9 is not a theorem: nothing in Arkani-Hamed's theory now gives the old AH7\<close>
  nitpick[user_axioms, card hob = 1, card kob = 1, card wob = 1, card aob = 2, card atheory = 1, card htime = 1, card ktime = 1, card wtime = 1, expect = genuine] oops
lemma "spacetime_varies_across_kinds \<longrightarrow> (\<forall>x a. construct_of x a \<longrightarrow> varies_across_kinds (wa x))"   \<comment> \<open>A2 does not say EVERY construct varies across kinds: one common to every kind is possible\<close>
  nitpick[user_axioms, card hob = 1, card kob = 1, card wob = 3, card aob = 2, card atheory = 1, card htime = 1, card ktime = 1, card wtime = 1, expect = genuine] oops
lemma "wa_same_spacetime \<longrightarrow> spacetime_varies_across_kinds"   \<comment> \<open>sharing a spacetime does not force the across-kinds reading\<close>
  nitpick[user_axioms, card hob = 1, card kob = 1, card wob = 2, card aob = 2, card atheory = 1, card htime = 1, card ktime = 1, card wtime = 1, expect = genuine] oops
lemma "wa_same_spacetime \<longrightarrow> like_us_agree_up_to_frame"   \<comment> \<open>nor does it force agreement among observers like us: A10 is an assumption\<close>
  nitpick[user_axioms, card hob = 1, card kob = 1, card wob = 3, card aob = 2, card atheory = 1, card htime = 1, card ktime = 1, card wtime = 1, expect = genuine] oops
lemma "ruliad_is_a_geometry \<longrightarrow> wa_same_fundamental"   \<comment> \<open>the ruliad could be a geometry without the two agreeing on what is fundamental\<close>
  nitpick[user_axioms, card hob = 1, card kob = 1, card wob = 2, card aob = 2, card atheory = 1, card htime = 1, card ktime = 1, card wtime = 1, expect = genuine] oops
lemma "ha_same_fundamental \<and> geometries_are_agents \<longrightarrow> ha_same_spacetime"   \<comment> \<open>physics from consciousness does not need a shared word for spacetime\<close>
  nitpick[user_axioms, card hob = 2, card kob = 1, card wob = 1, card aob = 2, card atheory = 1, card htime = 1, card ktime = 1, card wtime = 1, expect = genuine] oops

end
