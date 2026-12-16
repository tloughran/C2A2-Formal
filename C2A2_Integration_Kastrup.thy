theory C2A2_Integration_Kastrup
  imports Hoffman Kastrup
begin

text \<open>C2A2 v0.3 -- Kastrup against Hoffman.  DRAFT by Claude, 2026-12-10.
  The vault calls these two allies, and asks whether they are the same theory
  (Kastrup question 3).  This file is built in the named-assumption style of
  the Hoffman-Carroll file: NO bridge axiom.  The candidate bridges are
  definitions (K1-K6), assumed only inside the theorems that name them.  None
  has been ruled on by Tom.

  Result in one line: they are not the same theory.  They part over how many
  fundamental things there are (one, or many), and over whether a perspective
  can sit inside another (never, or to any depth).  One joint reading does
  hold together: Hoffman's agents as the one mind and its alters, the alters
  being the proper traces of the one.

  NOT done: Hoffman question 15 (interface retuning against a loosened
  dissociative boundary under DMT).  Neither theory here has time, access, or
  a boundary that can loosen, so the two readings cannot yet be told apart.

  Tom, 2026-12-10 (18:24): KA3 (flat dissociation) stays for now, "no way to
  tell"; KA6 is not too strong, and is required for harmony with Levin,
  Friston and Hoffman; K6 is promoted to a bridge axiom, B20 (last section).
  Everything before that section is checked without B20.\<close>

consts
  hk :: "hob \<Rightarrow> kob"    \<comment> \<open>a thing Hoffman speaks of, seen as a thing Kastrup speaks of\<close>

definition hk_same_fundamental :: bool where
  \<comment> \<open>K1: the two mean the same by "fundamental"\<close>
  "hk_same_fundamental \<equiv> \<forall>x. basic x \<longleftrightarrow> kbasic (hk x)"

definition two_agents_apart :: bool where
  \<comment> \<open>K2: Hoffman has two conscious agents that Kastrup counts as two things\<close>
  "two_agents_apart \<equiv> \<exists>a b. cagent a \<and> cagent b \<and> hk a \<noteq> hk b"

definition hk_same_conscious :: bool where
  \<comment> \<open>K3: the two mean the same by "conscious"\<close>
  "hk_same_conscious \<equiv> \<forall>x. hconscious x \<longleftrightarrow> kconscious (hk x)"

definition dissociation_is_trace :: bool where
  \<comment> \<open>K4: Kastrup's "dissociated segment of" is Hoffman's "proper trace of"\<close>
  "dissociation_is_trace \<equiv> \<forall>a b. dissoc (hk a) (hk b) \<longleftrightarrow> trace_of a b \<and> a \<noteq> b"

definition deep_trace :: bool where
  \<comment> \<open>K5: the trace order has depth: a proper trace of a proper trace\<close>
  "deep_trace \<equiv> \<exists>a b c. trace_of a b \<and> trace_of b c \<and> a \<noteq> b \<and> b \<noteq> c \<and> a \<noteq> c"

definition alters_are_traces_of_the_one :: bool where
  \<comment> \<open>K6: Mind-at-Large is one of Hoffman's agents, and the alters are exactly its proper traces\<close>
  "alters_are_traces_of_the_one \<equiv> \<exists>m. hk m = mal \<and> (\<forall>a. alter (hk a) \<longleftrightarrow> trace_of a m \<and> a \<noteq> m)"

section \<open>Two independent collisions\<close>

theorem collision_over_the_one_and_the_many:
  \<comment> \<open>Hoffman: every conscious agent is fundamental.  Kastrup: exactly one thing is.\<close>
  "hk_same_fundamental \<and> two_agents_apart \<longrightarrow> False"
  unfolding hk_same_fundamental_def two_agents_apart_def
  by (metis HO3 KA1)

theorem collision_over_nesting:
  \<comment> \<open>Hoffman: a trace can have its own traces.  Kastrup: no perspective inside another.\<close>
  "dissociation_is_trace \<and> deep_trace \<longrightarrow> False"
  unfolding dissociation_is_trace_def deep_trace_def
  by (metis KA3)

section \<open>Each collision needs both of its assumptions (nitpick must find a model)\<close>

lemma "hk_same_fundamental"
  nitpick[satisfy, user_axioms, card hob = 1, card kob = 1, expect = genuine] oops
lemma "two_agents_apart \<and> hk_same_conscious"
  nitpick[satisfy, user_axioms, card hob = 2, card kob = 2, expect = genuine] oops
lemma "dissociation_is_trace \<and> (\<exists>a b. trace_of a b \<and> a \<noteq> b)"
  nitpick[satisfy, user_axioms, card hob = 2, card kob = 2, expect = genuine] oops
lemma "deep_trace"
  nitpick[satisfy, user_axioms, card hob = 3, card kob = 1, expect = genuine] oops

section \<open>How each side reads the other when "conscious" is shared and "fundamental" is not\<close>

theorem kastrup_reads_hoffmans_agents_as_the_one_or_its_alters:
  "hk_same_conscious \<and> cagent a \<longrightarrow> hk a = mal \<or> alter (hk a)"
  unfolding hk_same_conscious_def by (metis HO4 KA2)

theorem of_two_agents_one_is_an_alter:
  \<comment> \<open>so for Kastrup at least one of any two of Hoffman's agents is not fundamental\<close>
  "hk_same_conscious \<and> cagent a \<and> cagent b \<and> hk a \<noteq> hk b
     \<longrightarrow> (alter (hk a) \<and> \<not> kbasic (hk a)) \<or> (alter (hk b) \<and> \<not> kbasic (hk b))"
  unfolding hk_same_conscious_def
  by (metis HO4 KA2 alters_are_conscious_but_not_fundamental)

theorem hoffman_reads_mind_at_large_as_one_agent_among_others:
  "hk_same_conscious \<and> hk m = mal \<longrightarrow> cagent m \<and> basic m"
  unfolding hk_same_conscious_def
  by (metis HO3 HO4 KA2)

section \<open>A joint reading that holds together (nitpick must find a model)\<close>

lemma "alters_are_traces_of_the_one \<and> deep_trace \<and> hk_same_conscious \<and> two_agents_apart"
  \<comment> \<open>the one mind, its alters as proper traces, traces of traces allowed: consistent, as long as "fundamental" is not shared and dissociation is not the whole trace order\<close>
  nitpick[satisfy, user_axioms, card hob = 3, card kob = 2, expect = genuine] oops

section \<open>What does NOT follow (nitpick must find a countermodel)\<close>

lemma "hk_same_conscious \<longrightarrow> hk_same_fundamental"   \<comment> \<open>agreeing on what is conscious does not make them agree on what is fundamental\<close>
  nitpick[user_axioms, card hob = 2, card kob = 2, expect = genuine] oops

section \<open>B20: the alters are the proper traces of the one (accepted by Tom, 2026-12-10)\<close>

axiomatization where
  B20: "alters_are_traces_of_the_one"
       \<comment> \<open>Mind-at-Large is one of Hoffman's agents, and the alters are exactly its proper traces.\<close>

lemma True
  nitpick[satisfy, user_axioms, card hob = 1, card kob = 1, expect = genuine] oops
lemma "deep_trace \<and> hk_same_conscious \<and> two_agents_apart"   \<comment> \<open>still room for depth, shared "conscious", and many agents\<close>
  nitpick[satisfy, user_axioms, card hob = 3, card kob = 2, expect = genuine] oops

theorem proper_traces_of_the_one_are_conscious_and_not_fundamental_for_kastrup:
  "\<exists>m. hk m = mal \<and> (\<forall>a. trace_of a m \<and> a \<noteq> m \<longrightarrow> kconscious (hk a) \<and> \<not> kbasic (hk a))"
  using B20 unfolding alters_are_traces_of_the_one_def
  by (metis alters_are_conscious_but_not_fundamental)

theorem shared_fundamental_leaves_no_alters:
  \<comment> \<open>with B20 the first collision sharpens: if "fundamental" is shared, nothing Hoffman speaks of is an alter\<close>
  "hk_same_fundamental \<longrightarrow> \<not> alter (hk a)"
  using B20 unfolding alters_are_traces_of_the_one_def hk_same_fundamental_def
  by (metis HO3 HO8 KA1 KA2 alters_are_conscious_but_not_fundamental)

theorem the_trace_order_gets_a_top:
  \<comment> \<open>if "conscious" is shared and no two of Hoffman's things are one Kastrup thing, every conscious agent is a trace of one agent\<close>
  "hk_same_conscious \<and> inj hk \<longrightarrow> (\<exists>m. \<forall>a. cagent a \<longrightarrow> trace_of a m)"
  using B20 unfolding alters_are_traces_of_the_one_def hk_same_conscious_def
  by (metis HO4 HO8a KA2 injD)

lemma "hk_same_conscious \<longrightarrow> (\<exists>m. \<forall>a. cagent a \<longrightarrow> trace_of a m)"   \<comment> \<open>without the one-to-one condition the top does not follow\<close>
  nitpick[user_axioms, card hob = 2, card kob = 1, expect = genuine] oops

end
