theory Hoffman_Time
  imports Hoffman
begin

text \<open>C2A2 v0.3 -- Hoffman, with a language of before and after.  DRAFT by
  Claude, 2026-12-10, at Tom's word (18:33): "do build a language of time for
  both: both need to explain before and after DMT ... the language you build
  may not fit fully, but it is a fair-minded reading of what they must admit
  in some way (even if spacetime is not fundamental, there are logical
  priorities and limited perspectives common to both)".

  This is a separate file so that `Hoffman.thy` and everything built on it stay
  as they were.  The times here are an order of before and after for a
  perceiver, not positions in physical spacetime.  Nothing below is Hoffman's
  wording.

  New vocabulary: what an agent's interface presents at a time; which agent an
  icon stands for; an agent's reach at a time (its limited perspective); a
  retuning of the interface.

  Tom, 2026-12-10 (18:50): the first draft read Hoffman too strictly.  "Only
  Evo GT produces the non-homologous interface; he's never ruled on how far up
  the chain of complex interactions and incorporations of agency that approach
  describes."  So access that is NOT by icon is left open here (`meets`), and
  "icons only" is a named assumption in the integration file, not an axiom.\<close>

typedecl htime   \<comment> \<open>a stage in a perceiver's before-and-after\<close>

consts
  hle        :: "htime \<Rightarrow> htime \<Rightarrow> bool"        \<comment> \<open>t is no later than u\<close>
  presents   :: "htime \<Rightarrow> hob \<Rightarrow> hob \<Rightarrow> bool"   \<comment> \<open>at t, a's interface presents the icon x\<close>
  stands_for :: "hob \<Rightarrow> hob \<Rightarrow> bool"            \<comment> \<open>the icon x stands for the conscious agent b\<close>
  meets      :: "htime \<Rightarrow> hob \<Rightarrow> hob \<Rightarrow> bool"   \<comment> \<open>at t, a has the agent b in view otherwise than by an icon (left open whether this ever happens)\<close>

axiomatization where
  HT1: "hle t t" and
  HT2: "hle t u \<and> hle u v \<longrightarrow> hle t v" and
  HO9: "presents t a x \<longrightarrow> cagent a \<and> icon_of x a" and
       \<comment> \<open>Only agents have interfaces, and what an interface presents is always an icon.\<close>
  HO10: "stands_for x b \<longrightarrow> cagent b \<and> (\<exists>a. icon_of x a)" and
       \<comment> \<open>What an icon stands for is a conscious agent.\<close>
  HO11: "meets t a b \<longrightarrow> cagent a \<and> cagent b"
       \<comment> \<open>If there is access not by icon, it is of one conscious agent to another.\<close>

definition hreach :: "htime \<Rightarrow> hob \<Rightarrow> hob \<Rightarrow> bool" where
  \<comment> \<open>a's limited perspective at t: the agents some presented icon stands for, or that it meets otherwise\<close>
  "hreach t a b \<equiv> (\<exists>x. presents t a x \<and> stands_for x b) \<or> meets t a b"

definition retuned :: "htime \<Rightarrow> htime \<Rightarrow> hob \<Rightarrow> bool" where
  \<comment> \<open>between t and u, a's interface came to present an icon it did not present before\<close>
  "retuned t u a \<equiv> hle t u \<and> (\<exists>x. presents u a x \<and> \<not> presents t a x)"

section \<open>Consistency (nitpick must find a model, or the build fails)\<close>

lemma True nitpick[satisfy, user_axioms, card hob = 1, card htime = 1, expect = genuine] oops
lemma "\<exists>t u a b. hle t u \<and> \<not> hreach t a b \<and> hreach u a b"   \<comment> \<open>an episode: someone out of reach before, within reach after\<close>
  nitpick[satisfy, user_axioms, card hob = 2, card htime = 2, expect = genuine] oops

section \<open>What follows\<close>

theorem reach_by_icon_runs_through_what_is_not_fundamental:
  "presents t a x \<and> stands_for x b \<longrightarrow> icon_of x a \<and> \<not> basic x"
  using HO9 HO2 by blast

theorem only_agents_reach_and_are_reached: "hreach t a b \<longrightarrow> cagent a \<and> cagent b"
  unfolding hreach_def using HO9 HO10 HO11 by blast

theorem new_reach_is_a_retuning_or_a_new_meeting:
  "hle t u \<and> hreach u a b \<and> \<not> hreach t a b \<longrightarrow> retuned t u a \<or> (meets u a b \<and> \<not> meets t a b)"
  unfolding hreach_def retuned_def by blast

section \<open>What does NOT follow (nitpick must find a countermodel)\<close>

lemma "hreach t a b \<longrightarrow> (\<exists>x. presents t a x \<and> stands_for x b)"   \<comment> \<open>left open: reach that is not by icon\<close>
  nitpick[user_axioms, card hob = 1, card htime = 1, expect = genuine] oops
lemma "retuned t u a \<longrightarrow> (\<exists>b. hreach u a b \<and> \<not> hreach t a b)"   \<comment> \<open>a retuning need not bring any new agent within reach\<close>
  nitpick[user_axioms, card hob = 2, card htime = 2, expect = genuine] oops
lemma "hle t u \<and> presents t a x \<longrightarrow> presents u a x"   \<comment> \<open>icons can drop off an interface\<close>
  nitpick[user_axioms, card hob = 2, card htime = 2, expect = genuine] oops

end
