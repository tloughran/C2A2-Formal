theory C2A2_Integration_Kastrup_Time
  imports C2A2_Integration_Kastrup Hoffman_Time Kastrup_Time
begin

text \<open>C2A2 v0.3 -- Hoffman's question 15: a retuned interface, or a loosened
  dissociative boundary?  DRAFT by Claude, 2026-12-10.  Built at Tom's word
  (18:33): "these are not so far apart ... I don't read either of them as fully
  settled".  Bridge B20 is in force here (this file imports the Kastrup-Hoffman
  file).  No new bridge axiom: T1-T3 are named assumptions.

  Tom, 18:33, on B20: a top agent in the trace order is welcome; the two senses
  of "fundamental" are to be kept apart ("any common meaning would be
  analogical predication, neither univocal nor equivocal, but toward a focal
  meaning (pros hen)").  So K1 is never to be asserted.

  Tom, 18:50: (1) direct sharing is a possible account, not Kastrup's claim;
  (2) Hoffman was read too strictly, he has not ruled out access not by icon;
  (3) T3 is possible but not necessary, "too strong at this stage" (it stays a
  named assumption and is never asserted).  So "icons only" is now T4, a named
  assumption, and the collision needs it.

  Result in one line: if the two agree on who is within whose reach and when
  (T1), every loosening is a retuning or a meeting not by icon, and the two
  readings collide only if Hoffman is held to icons only (T4).\<close>

consts
  tk :: "htime \<Rightarrow> ktime"    \<comment> \<open>a stage in Hoffman's before-and-after, seen as a stage in Kastrup's\<close>

definition same_reach :: bool where
  \<comment> \<open>T1: the two agree on who is within whose reach, and when\<close>
  "same_reach \<equiv> \<forall>t a b. hreach t a b \<longleftrightarrow> kreach (tk t) (hk a) (hk b)"

definition unmediated_sharing :: bool where
  \<comment> \<open>T2: some alter shares in a mind that no icon on its interface stands for\<close>
  "unmediated_sharing \<equiv> \<exists>t a b. shares (tk t) (hk a) (hk b) \<and> \<not> (\<exists>x. presents t a x \<and> stands_for x b)"

definition icons_are_appearances :: bool where
  \<comment> \<open>T3: what an interface presents is exactly what the alter perceives\<close>
  "icons_are_appearances \<equiv> \<forall>t a x. presents t a x \<longleftrightarrow> perceives (tk t) (hk a) (hk x)"

definition icons_only :: bool where
  \<comment> \<open>T4: the strict reading of Hoffman: no agent ever has another in view except by an icon\<close>
  "icons_only \<equiv> \<forall>t a b. \<not> meets t a b"

section \<open>Consistency (nitpick must find a model, or the build fails)\<close>

lemma True
  nitpick[satisfy, user_axioms, card hob = 1, card kob = 1, card htime = 1, card ktime = 1, expect = genuine] oops
lemma "same_reach \<and> (\<exists>t u a b. hle t u \<and> \<not> hreach t a b \<and> hreach u a b \<and> shares (tk u) (hk a) (hk b))"
  \<comment> \<open>one episode read both ways at once: a retuning for Hoffman, a loosening for Kastrup\<close>
  nitpick[satisfy, user_axioms, card hob = 3, card kob = 3, card htime = 2, card ktime = 2, expect = genuine] oops
lemma "unmediated_sharing"
  nitpick[satisfy, user_axioms, card hob = 2, card kob = 2, card htime = 1, card ktime = 1, expect = genuine] oops
lemma "same_reach \<and> unmediated_sharing"   \<comment> \<open>no collision once access not by icon is left open\<close>
  nitpick[satisfy, user_axioms, card hob = 2, card kob = 2, card htime = 1, card ktime = 1, expect = genuine] oops

section \<open>Where the two readings part, and on what condition\<close>

theorem sharing_without_an_icon_is_a_meeting:
  \<comment> \<open>if Kastrup's alter shares in a mind no icon stands for, Hoffman must grant access not by icon\<close>
  "same_reach \<and> shares (tk t) (hk a) (hk b) \<and> \<not> (\<exists>x. presents t a x \<and> stands_for x b) \<longrightarrow> meets t a b"
  by (metis hreach_def kreach_def same_reach_def)

theorem collision_over_unmediated_access:
  \<comment> \<open>only the strict, icons-only Hoffman collides with a Kastrup who allows direct sharing\<close>
  "same_reach \<and> unmediated_sharing \<and> icons_only \<longrightarrow> False"
  unfolding unmediated_sharing_def icons_only_def
  by (metis hreach_def kreach_def same_reach_def)

section \<open>Where they agree, given T1\<close>

theorem every_loosening_is_a_retuning_or_a_meeting:
  "same_reach \<and> hle t u \<and> shares (tk u) (hk a) (hk b) \<and> \<not> hreach t a b \<longrightarrow> retuned t u a \<or> meets u a b"
  by (metis new_reach_is_a_retuning_or_a_new_meeting kreach_def same_reach_def)

theorem every_reach_is_a_sharing_or_a_perceiving:
  "same_reach \<and> hreach t a b
     \<longrightarrow> shares (tk t) (hk a) (hk b) \<or> (\<exists>x. perceives (tk t) (hk a) x \<and> appearance_of x (hk b))"
  by (metis kreach_def same_reach_def)

theorem an_agent_met_with_no_living_body_in_view:
  \<comment> \<open>the discriminating case: for Hoffman, one more icon; for Kastrup, direct sharing, or Mind-at-Large itself\<close>
  "same_reach \<and> hreach t a b \<and> \<not> (\<exists>x. perceives (tk t) (hk a) x \<and> living x)
     \<longrightarrow> shares (tk t) (hk a) (hk b) \<or> hk b = mal"
  by (metis met_with_no_living_body_in_view same_reach_def)

theorem the_one_has_no_interface:
  \<comment> \<open>given T3, Mind-at-Large, though one of Hoffman's agents (B20), presents itself no icons\<close>
  "icons_are_appearances \<and> hk m = mal \<longrightarrow> \<not> presents t m x"
  unfolding icons_are_appearances_def
  by (metis KA7 alters_are_conscious_but_not_fundamental KA1)

section \<open>What does NOT follow (nitpick must find a countermodel)\<close>

lemma "same_reach \<longrightarrow> icons_are_appearances"   \<comment> \<open>agreeing on reach does not make icons and appearances the same things\<close>
  nitpick[user_axioms, card hob = 3, card kob = 3, card htime = 2, card ktime = 2, expect = genuine] oops

end
