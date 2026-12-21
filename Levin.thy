theory Levin
  imports Main
begin

text \<open>C2A2 v0 -- Michael Levin: scale-free agency.  DRAFT by Claude, 2026-12-09.
  LogiKEy style: plain HOL, axioms stated openly, nitpick for consistency and
  for countermodels.  Sources: "The Computational Boundary of a Self" (2019),
  "Technological Approach to Mind Everywhere" (TAME, 2022).  Every axiom is my
  reading of Levin, not his wording, and none has been checked with him.\<close>

text \<open>Limitation (Tom, 2026-12-21): LV6 gives one failure mode, a part that
  decouples (a disorder of goal scale).  Levin also names disorders of goal
  content: the parts stay coupled and serve the whole's goal, but the set point
  itself is wrong (PRS-184).  This theory cannot state that, because it has no
  notion of a correct goal and no time.  Left for the build that adds time to
  Levin.\<close>

typedecl ag    \<comment> \<open>agents at any scale: cell, tissue, organism, swarm.  No substrate is mentioned anywhere: that is how substrate-independence is encoded.\<close>
typedecl goal  \<comment> \<open>target states a system can work toward\<close>

consts
  pursues :: "ag \<Rightarrow> goal \<Rightarrow> bool"  \<comment> \<open>a represents g and acts to reach it\<close>
  within  :: "goal \<Rightarrow> ag \<Rightarrow> bool"  \<comment> \<open>g lies inside a's cognitive light cone\<close>
  serves  :: "ag \<Rightarrow> goal \<Rightarrow> bool"  \<comment> \<open>a's activity contributes to g, grasped or not\<close>
  part    :: "ag \<Rightarrow> ag \<Rightarrow> bool"    \<comment> \<open>b is a proper part of a\<close>
  joined  :: "ag \<Rightarrow> ag \<Rightarrow> bool"    \<comment> \<open>b is coupled into a's network (gap junctions)\<close>

definition collective :: "ag \<Rightarrow> bool" where
  "collective a \<equiv> \<exists>b. joined b a"

axiomatization where
  LV2:  "pursues a g \<longrightarrow> within g a" and
        \<comment> \<open>The light cone bounds what a self can pursue.\<close>
  LV3a: "\<not> part a a" and
  LV3b: "part a b \<and> part b c \<longrightarrow> part a c" and
        \<comment> \<open>Multiscale architecture: parthood nests.\<close>
  LV4a: "joined b a \<longrightarrow> part b a" and
  LV4:  "collective a \<longrightarrow> (\<exists>g. pursues a g \<and> (\<forall>b. part b a \<longrightarrow> \<not> within g b))" and
        \<comment> \<open>Scale-up: a coupled collective pursues a goal beyond every part's cone.\<close>
  LV5:  "joined b a \<and> pursues a g \<longrightarrow> serves b g" and
        \<comment> \<open>Harnessing: coupled parts work toward the whole's goals.\<close>
  LV6:  "part b a \<and> \<not> joined b a \<and> pursues a g \<and> serves b g \<longrightarrow> within g b"
        \<comment> \<open>Defection (cancer): an uncoupled part serves the whole only where the goal is already its own size.\<close>

section \<open>Consistency (nitpick must find a model, or the build fails)\<close>

lemma True nitpick[satisfy, user_axioms, expect = genuine] oops
lemma "\<exists>a b c. joined b a \<and> joined a c"  \<comment> \<open>two nested levels can coexist\<close>
  nitpick[satisfy, user_axioms, expect = genuine] oops

section \<open>LV1, demoted from axiom to optional hypothesis (Tom, 2026-12-09)\<close>

text \<open>"No agent sits at zero" is Levin's suspicion, not his commitment: the free
  energy principle he shares with Friston refers to sufficiently complex systems.
  It is therefore not assumed.  The two checks below show the remaining axioms
  neither require it nor exclude it.  No proof in any theory uses it.\<close>

lemma "\<forall>a. \<exists>g. pursues a g"   \<comment> \<open>consistent with the axioms ...\<close>
  nitpick[satisfy, user_axioms, card ag = 1, card goal = 1, expect = genuine] oops
lemma "\<forall>a. \<exists>g. pursues a g"   \<comment> \<open>... and not derivable from them\<close>
  nitpick[user_axioms, card ag = 1, card goal = 1, expect = genuine] oops

section \<open>What follows\<close>

theorem whole_exceeds_part:
  "collective a \<and> part b a \<longrightarrow> (\<exists>g. pursues a g \<and> \<not> pursues b g)"
  using LV2 LV4 by blast

theorem service_beyond_cone:  \<comment> \<open>every coupled part serves a goal it cannot itself grasp\<close>
  "joined b a \<longrightarrow> (\<exists>g. serves b g \<and> \<not> within g b)"
  by (metis LV4 LV4a LV5 collective_def)

theorem nested_service:  \<comment> \<open>two levels up, two distinct goals beyond the smallest part\<close>
  "joined b a \<and> joined a c \<longrightarrow>
     (\<exists>g h. g \<noteq> h \<and> serves b g \<and> serves a h \<and> \<not> within g b \<and> \<not> within h b)"
  by (metis LV2 LV3b LV4 LV4a LV5 collective_def)

theorem defection:
  "part b a \<and> \<not> joined b a \<and> pursues a g \<and> \<not> within g b \<longrightarrow> \<not> serves b g"
  using LV6 by blast

section \<open>What does NOT follow (nitpick must find a countermodel)\<close>

lemma "collective a \<longrightarrow> (\<forall>b. part b a \<longrightarrow> joined b a)"  \<comment> \<open>a collective may contain defectors\<close>
  nitpick[user_axioms, expect = genuine] oops
lemma "serves b g \<longrightarrow> within g b"  \<comment> \<open>service does not require grasp\<close>
  nitpick[user_axioms, expect = genuine] oops

section \<open>The spectrum: agents compared by cognitive light cone (Tom, 2026-12-10)\<close>

text \<open>Tom: Levin thinks in spectra, not dichotomies, and no number of bodies
  divides the world.  So degree is stated, not only implied by the absence of
  thresholds.  No new axiom: the measure is DEFINED from "within".  b reaches at
  least as far as a when every goal inside a's cone is inside b's.  This is a
  partial order, not a number: two cones may each hold a goal the other lacks.\<close>

definition reach_le :: "ag \<Rightarrow> ag \<Rightarrow> bool" where
  "reach_le a b \<equiv> \<forall>g. within g a \<longrightarrow> within g b"

definition reach_lt :: "ag \<Rightarrow> ag \<Rightarrow> bool" where
  "reach_lt a b \<equiv> reach_le a b \<and> \<not> reach_le b a"

definition at_zero :: "ag \<Rightarrow> bool" where
  \<comment> \<open>the bottom of the spectrum: no goal at all lies inside a's cone\<close>
  "at_zero a \<equiv> \<forall>g. \<not> within g a"

theorem reach_refl: "reach_le a a" unfolding reach_le_def by blast

theorem reach_trans: "reach_le a b \<and> reach_le b c \<longrightarrow> reach_le a c"
  unfolding reach_le_def by blast

theorem zero_is_bottom: "at_zero a \<longrightarrow> reach_le a b"
  unfolding at_zero_def reach_le_def by blast

theorem pursuers_are_above_zero: "pursues a g \<longrightarrow> \<not> at_zero a"
  unfolding at_zero_def using LV2 by blast

theorem whole_not_inside_part:  \<comment> \<open>a collective's cone is never contained in the cone of one of its parts\<close>
  "collective a \<and> part b a \<longrightarrow> \<not> reach_le a b"
  unfolding reach_le_def using LV2 LV4 by blast

theorem lv1_empties_the_bottom:  \<comment> \<open>IF every agent pursues some goal (LV1, not assumed), nothing sits at zero\<close>
  "(\<forall>a. \<exists>g. pursues a g) \<longrightarrow> (\<forall>a. \<not> at_zero a)"
  unfolding at_zero_def using LV2 by blast

lemma "\<exists>a b. reach_lt a b"   \<comment> \<open>agents can differ in degree\<close>
  nitpick[satisfy, user_axioms, card ag = 2, card goal = 1, expect = genuine] oops
lemma "reach_le a b \<or> reach_le b a"   \<comment> \<open>the spectrum is not a single line: cones can be incomparable\<close>
  nitpick[user_axioms, card ag = 2, card goal = 2, expect = genuine] oops
lemma "part b a \<longrightarrow> reach_le b a"   \<comment> \<open>a part's cone need not lie inside its whole's\<close>
  nitpick[user_axioms, card ag = 2, card goal = 1, expect = genuine] oops
lemma "\<not> at_zero a"   \<comment> \<open>an agent at zero is not excluded by the axioms (LV1 is not assumed)\<close>
  nitpick[user_axioms, card ag = 1, card goal = 1, expect = genuine] oops

end
