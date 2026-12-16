theory C2A2_Integration_Wolfram
  imports C2A2_Integration_Kastrup_Time Wolfram
begin

text \<open>C2A2 v0.3 -- Wolfram against Hoffman and Kastrup: three limited
  perspectives.  DRAFT by Claude, 2026-12-10.  Built on the design note in the
  handoff: give Wolfram's observer a before-and-after, "then compare reach
  across Hoffman, Kastrup and Wolfram in the named-assumption style".

  NO new bridge axiom.  W1-W8 are definitions, assumed only inside the
  theorems that name them.  None has been ruled on by Tom.  B20 is in force
  (this file imports the Kastrup-Hoffman files).  Hoffman's things are the
  common index: `hk` sends them to Kastrup's, `hw` to Wolfram's.

  Result in one line: read as Wolfram's observers, Hoffman's agents cannot
  also be fundamental in Wolfram's sense, and Kastrup's whole cannot be
  Wolfram's whole if "conscious" and "observer" go together; but one episode
  can be read three ways at once, as a retuning, a loosening and a move in
  rulial space, on condition that reach is mutual.

  This closes the first loop in the diagram of thinkers: Hoffman, Kastrup,
  Wolfram.\<close>

consts
  hw :: "hob \<Rightarrow> wob"        \<comment> \<open>a thing Hoffman speaks of, seen as a thing Wolfram speaks of\<close>
  tw :: "htime \<Rightarrow> wtime"    \<comment> \<open>a stage in Hoffman's before-and-after, seen as a stage in Wolfram's\<close>

definition hw_same_reach :: bool where
  \<comment> \<open>W1: Hoffman and Wolfram agree on who is within whose reach, and when\<close>
  "hw_same_reach \<equiv> \<forall>t a b. hreach t a b \<longleftrightarrow> wreach (tw t) (hw a) (hw b)"

definition agents_are_observers :: bool where
  \<comment> \<open>W2: Hoffman's conscious agents are exactly Wolfram's observers\<close>
  "agents_are_observers \<equiv> \<forall>a. cagent a \<longleftrightarrow> observer (hw a)"

definition hw_same_fundamental :: bool where
  \<comment> \<open>W3: the two mean the same by "fundamental"\<close>
  "hw_same_fundamental \<equiv> \<forall>x. basic x \<longleftrightarrow> wbasic (hw x)"

definition hw_same_spacetime :: bool where
  \<comment> \<open>W4: the two mean the same by "an item in space and time"\<close>
  "hw_same_spacetime \<equiv> \<forall>x. spatiotemporal x \<longleftrightarrow> wspatiotemporal (hw x)"

definition icons_are_constructs :: bool where
  \<comment> \<open>W5: an icon on an agent's interface is what that observer makes of its sample\<close>
  "icons_are_constructs \<equiv> \<forall>x a. icon_of x a \<longleftrightarrow> construct_of (hw x) (hw a)"

definition ruliad_is_mind_at_large :: bool where
  \<comment> \<open>W6: Wolfram's whole and Kastrup's whole are one thing\<close>
  "ruliad_is_mind_at_large \<equiv> \<exists>m. hw m = ruliad \<and> hk m = mal"

definition one_way_reach :: bool where
  \<comment> \<open>W7: some agent has another within reach, and not the other way round\<close>
  "one_way_reach \<equiv> \<exists>t a b. hreach t a b \<and> \<not> hreach t b a"

definition tw_keeps_order :: bool where
  \<comment> \<open>W8: before and after are the same for both\<close>
  "tw_keeps_order \<equiv> \<forall>t u. hle t u \<longrightarrow> wle (tw t) (tw u)"

section \<open>Consistency (nitpick must find a model, or the build fails)\<close>

lemma True
  nitpick[satisfy, user_axioms, card hob = 1, card kob = 1, card wob = 1, card htime = 1, card ktime = 1, card wtime = 1, expect = genuine] oops
lemma "agents_are_observers \<and> hw_same_spacetime \<and> icons_are_constructs \<and> (\<exists>x. spatiotemporal x)"
  \<comment> \<open>Hoffman's icons read as Wolfram's constructs, with something in space and time\<close>
  nitpick[satisfy, user_axioms, card hob = 2, card kob = 1, card wob = 3, card htime = 1, card ktime = 1, card wtime = 1, expect = genuine] oops
lemma "hw_same_fundamental \<and> (\<exists>a. cagent a)"   \<comment> \<open>W3 alone is harmless\<close>
  nitpick[satisfy, user_axioms, card hob = 1, card kob = 1, card wob = 1, card htime = 1, card ktime = 1, card wtime = 1, expect = genuine] oops
lemma "ruliad_is_mind_at_large \<and> agents_are_observers \<and> (\<exists>a. cagent a)"   \<comment> \<open>W6 with W2 is harmless without a shared "conscious"\<close>
  nitpick[satisfy, user_axioms, card hob = 2, card kob = 1, card wob = 2, card htime = 1, card ktime = 1, card wtime = 1, expect = genuine] oops
lemma "same_reach \<and> hw_same_reach \<and> tw_keeps_order
        \<and> (\<exists>t u a b. hle t u \<and> \<not> hreach t a b \<and> hreach u a b \<and> shares (tk u) (hk a) (hk b))"
  \<comment> \<open>one episode read three ways at once: a retuning or meeting, a loosening, a move in rulial space\<close>
  nitpick[satisfy, user_axioms, card hob = 3, card kob = 3, card wob = 3, card htime = 2, card ktime = 2, card wtime = 2, expect = genuine] oops

section \<open>Where Wolfram parts from the other two\<close>

theorem collision_over_what_is_fundamental:
  \<comment> \<open>Hoffman's agents are fundamental; Wolfram's observers are embedded in the one fundamental thing\<close>
  "agents_are_observers \<and> hw_same_fundamental \<and> (\<exists>a. cagent a) \<longrightarrow> False"
  unfolding agents_are_observers_def hw_same_fundamental_def
  by (metis HO3 WO1 WO2)

theorem collision_over_the_whole:
  \<comment> \<open>Kastrup's whole has an inner life; Wolfram's whole is not an observer\<close>
  "ruliad_is_mind_at_large \<and> hk_same_conscious \<and> agents_are_observers \<longrightarrow> False"
  unfolding ruliad_is_mind_at_large_def hk_same_conscious_def agents_are_observers_def
  by (metis HO4 KA2 WO2)

theorem wolfram_makes_reach_mutual:
  "hw_same_reach \<and> hreach t a b \<longrightarrow> hreach t b a"
  unfolding hw_same_reach_def
  by (metis only_observers_reach_and_reach_is_mutual)

theorem collision_over_one_way_reach:
  \<comment> \<open>nearness is mutual; reach by icon, or by sharing, need not be\<close>
  "hw_same_reach \<and> one_way_reach \<longrightarrow> False"
  unfolding one_way_reach_def
  using wolfram_makes_reach_mutual by blast

section \<open>Where the three agree, given the assumptions named\<close>

theorem every_loosening_is_a_move:
  \<comment> \<open>what Kastrup reads as a boundary loosening toward b, Wolfram reads as a coming near b in rulial space\<close>
  "same_reach \<and> hw_same_reach \<and> tw_keeps_order \<and> hle t u \<and> shares (tk u) (hk a) (hk b) \<and> \<not> hreach t a b
     \<longrightarrow> moved (tw t) (tw u) (hw a)"
  unfolding tw_keeps_order_def
  by (metis new_reach_is_a_move kreach_def same_reach_def hw_same_reach_def)

theorem every_new_reach_is_a_move:
  "hw_same_reach \<and> tw_keeps_order \<and> hle t u \<and> hreach u a b \<and> \<not> hreach t a b \<longrightarrow> moved (tw t) (tw u) (hw a)"
  unfolding tw_keeps_order_def
  by (metis new_reach_is_a_move hw_same_reach_def)

theorem spacetime_needs_an_observer_like_us:
  \<comment> \<open>Wolfram adds a condition Hoffman does not state: the perceiver is bounded and single-threaded\<close>
  "hw_same_spacetime \<and> (\<exists>x. spatiotemporal x) \<longrightarrow> (\<exists>a. like_us a)"
  unfolding hw_same_spacetime_def using WO3 by blast

section \<open>What does NOT follow (nitpick must find a countermodel)\<close>

lemma "agents_are_observers \<longrightarrow> hw_same_reach"   \<comment> \<open>agreeing on who the observers are does not settle who is within whose reach\<close>
  nitpick[user_axioms, card hob = 2, card kob = 1, card wob = 2, card htime = 1, card ktime = 1, card wtime = 1, expect = genuine] oops
lemma "hw_same_reach \<longrightarrow> agents_are_observers"   \<comment> \<open>nor the other way round\<close>
  nitpick[user_axioms, card hob = 1, card kob = 1, card wob = 2, card htime = 1, card ktime = 1, card wtime = 1, expect = genuine] oops

end
