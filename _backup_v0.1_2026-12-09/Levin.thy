theory Levin
  imports Main
begin

text \<open>C2A2 v0 -- Michael Levin: scale-free agency.  DRAFT by Claude, 2026-12-09.
  LogiKEy style: plain HOL, axioms stated openly, nitpick for consistency and
  for countermodels.  Sources: "The Computational Boundary of a Self" (2019),
  "Technological Approach to Mind Everywhere" (TAME, 2022).  Every axiom is my
  reading of Levin, not his wording, and none has been checked with him.\<close>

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

end
