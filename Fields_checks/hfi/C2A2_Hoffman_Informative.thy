theory C2A2_Hoffman_Informative
  imports C2A2_Formal.Hoffman C2A2_Formal.Fields_Anthropic_FEP
begin

text \<open>C2A2 -- Hoffman's Q1 made formal (Tom, 2026-12-14: "Yes, per your
  recs").  DRAFT by Claude, 2026-12-14.  NO axiom is added: the link is a
  named hypothesis (a definition), and every result names what it needs.

  Tom's Q1 (Nested_Observation_notes.md, section 1): if stable forms are
  islands, then Fitness-Beats-Truth still holds for each interface, but
  only so many kinds of fish fit in the pond, and the set of viable
  interfaces tells you something about the pond.

  Reading.  `iform a' is the form of agent a's interface (its fitness
  strategy), as a Fields form.  HF1 says a selection-shaped interface is
  what some historical process yielded and what persists.  Fields's own H2
  (LocalSearch) then makes it a stable form, and his H1 (Islands) puts an
  unstable form between any two distinct stable ones.  "Informative" is
  then read collectively: the shaped interfaces jointly rule out a form,
  which is a fact about the world's stability landscape, while HO5 still
  denies every one of them veridicality.

  NOT formalized: probabilities (Fitness-Beats-Truth is a probabilistic
  theorem; HO5 is yes-or-no), how much the excluded forms tell, or any map
  from Hoffman's agents to Fields's systems.\<close>

consts
  iform :: "hob \<Rightarrow> fform"   \<comment> \<open>the form of a's interface: its fitness strategy\<close>

definition HF1 :: bool where  \<comment> \<open>shaped by selection = yielded by a historical process, and lasting\<close>
  "HF1 \<equiv> \<forall>a. shaped a \<longrightarrow> (\<exists>p. HistProc p \<and> Yields p (iform a)) \<and> Persists (iform a)"

definition RulesOut :: "fform \<Rightarrow> bool" where  \<comment> \<open>no shaped interface has form h\<close>
  "RulesOut h \<equiv> \<forall>c. shaped c \<longrightarrow> iform c \<noteq> h"

section \<open>What follows\<close>

theorem shaped_interfaces_are_stable_forms:
  "LocalSearch \<Longrightarrow> HF1 \<Longrightarrow> shaped a \<Longrightarrow> StableForm (iform a)"
  unfolding LocalSearch_def HF1_def by blast

theorem informative_but_not_veridical:
  \<comment> \<open>two distinct shaped interfaces: neither is veridical (HO5), yet between them lies a form no shaped interface has\<close>
  assumes "Islands" "LocalSearch" "HF1" "shaped a" "shaped b" "iform a \<noteq> iform b"
  shows "\<not> veridical a \<and> \<not> veridical b \<and> (\<exists>h. Between (iform a) (iform b) h \<and> RulesOut h)"
proof -
  have sa: "StableForm (iform a)" using assms(2,3,4) by (rule shaped_interfaces_are_stable_forms)
  have sb: "StableForm (iform b)" using assms(2,3,5) by (rule shaped_interfaces_are_stable_forms)
  obtain h where bh: "Between (iform a) (iform b) h" and uh: "\<not> StableForm h"
    using assms(1) sa sb assms(6) unfolding Islands_def by blast
  have "RulesOut h"
    unfolding RulesOut_def
  proof (intro allI impI)
    fix c assume "shaped c"
    then have "StableForm (iform c)" using assms(2,3) by (rule_tac shaped_interfaces_are_stable_forms)
    then show "iform c \<noteq> h" using uh by auto
  qed
  then show ?thesis using bh HO5 assms(4,5) by blast
qed

section \<open>Model checks (nitpick; expect makes the build fail on a surprise)\<close>

lemma Q1_M1_consistent:  \<comment> \<open>Islands, LocalSearch, HF1, two shaped agents with distinct interfaces, with Hoffman and Fields\<close>
  "Islands \<and> LocalSearch \<and> HF1 \<and> (\<exists>a b. shaped a \<and> shaped b \<and> iform a \<noteq> iform b)"
  nitpick[satisfy, user_axioms, card hob = 2, card fsys = 1, card fenv = 1, card fform = 3,
          card fproc = 1, card fobs = 1, expect = genuine] oops

lemma Q1_M2_islands_needed:  \<comment> \<open>without Islands, shaped interfaces can fill every form\<close>
  "LocalSearch \<and> HF1 \<and> (\<exists>a b. shaped a \<and> shaped b \<and> iform a \<noteq> iform b) \<longrightarrow> (\<exists>h. RulesOut h)"
  nitpick[user_axioms, card hob = 2, card fsys = 1, card fenv = 1, card fform = 2,
          card fproc = 1, card fobs = 1, expect = genuine] oops

lemma Q1_M3_HF1_not_forced:  \<comment> \<open>HF1 is a link hypothesis, not a consequence of either theory\<close>
  "HF1"
  nitpick[user_axioms, card hob = 1, card fsys = 1, card fenv = 1, card fform = 1,
          card fproc = 1, card fobs = 1, expect = genuine] oops

lemma Q1_M4_no_truth_for_unshaped:  \<comment> \<open>the ruled-out form says nothing about agents not shaped by selection\<close>
  "Islands \<and> LocalSearch \<and> HF1 \<and> RulesOut h \<longrightarrow> iform c \<noteq> h"
  nitpick[user_axioms, card hob = 1, card fsys = 1, card fenv = 1, card fform = 1,
          card fproc = 1, card fobs = 1, expect = genuine] oops

end
