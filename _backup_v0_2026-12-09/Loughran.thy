theory Loughran
  imports Main
begin

text \<open>C2A2 v0 -- Tom Loughran: the tradition-enriched informed-desire account
  of the good.  DRAFT by Claude, 2026-12-09, from Tom's spoken statements of the
  accelerator-detector concept and "Three Rival Versions of Non-Moral Goodness"
  (which I have not read in full).  For Tom to correct.\<close>

typedecl person
typedecl trad      \<comment> \<open>traditions, each with a way of life one can inhabit\<close>
typedecl doctrine  \<comment> \<open>a theory of the good (e.g. Rawls's)\<close>

consts
  mature  :: "person \<Rightarrow> trad \<Rightarrow> bool"          \<comment> \<open>p is a mature member of A\<close>
  hist    :: "person \<Rightarrow> trad \<Rightarrow> bool"          \<comment> \<open>p knows how A's inquiry actually formed it\<close>
  rival   :: "trad \<Rightarrow> trad \<Rightarrow> bool"
  prefers :: "person \<Rightarrow> trad \<Rightarrow> trad \<Rightarrow> bool"  \<comment> \<open>p, as formed, prefers to inhabit A over B\<close>
  holds   :: "trad \<Rightarrow> doctrine \<Rightarrow> bool"
  tenable :: "person \<Rightarrow> doctrine \<Rightarrow> bool"      \<comment> \<open>p can rationally hold d\<close>

definition dual :: "person \<Rightarrow> trad \<Rightarrow> trad \<Rightarrow> bool" where
  \<comment> \<open>the richly informed standpoint: mature membership in both\<close>
  "dual p A B \<equiv> mature p A \<and> mature p B \<and> A \<noteq> B"

definition better :: "trad \<Rightarrow> trad \<Rightarrow> bool" where
  \<comment> \<open>the tradition-enriched account: someone is dually mature, and all who are prefer A\<close>
  "better A B \<equiv> (\<exists>p. dual p A B) \<and> (\<forall>p. dual p A B \<longrightarrow> prefers p A B)"

definition split :: "trad \<Rightarrow> trad \<Rightarrow> bool" where
  \<comment> \<open>Rosati's scenario: two fully informed formations, opposite verdicts\<close>
  "split A B \<equiv> \<exists>p q. dual p A B \<and> dual q A B \<and> prefers p A B \<and> prefers q B A"

definition converge :: "trad \<Rightarrow> trad \<Rightarrow> bool" where
  \<comment> \<open>order of formation does not matter: the dually mature agree\<close>
  "converge A B \<equiv> \<forall>p q. dual p A B \<and> dual q A B \<longrightarrow> (prefers p A B \<longleftrightarrow> prefers q A B)"

axiomatization where
  LO1:  "prefers p A B \<longrightarrow> \<not> prefers p B A" and
  LO2a: "rival A B \<longrightarrow> rival B A" and
  LO2b: "\<not> rival A A" and
  LO3:  "mature p A \<longrightarrow> hist p A" and
        \<comment> \<open>No mature membership without historical awareness; otherwise the tradition is dead.\<close>
  LO4:  "holds A d \<and> \<not> holds B d \<and> rival A B \<and> dual p A B \<and> prefers p B A \<longrightarrow> \<not> tenable p d"
        \<comment> \<open>Outvoting: formed in both, preferring the rival, you cannot rationally keep the doctrine.\<close>

text \<open>Deliberately NOT assumed: that the dually mature always prefer one side
  (they may find no conflict, or a third idea), and that they converge.\<close>

section \<open>Consistency\<close>

lemma True nitpick[satisfy, user_axioms, expect = genuine] oops
lemma "\<exists>p A B d. dual p A B \<and> rival A B \<and> holds A d \<and> \<not> holds B d \<and> prefers p B A"
  nitpick[satisfy, user_axioms, expect = genuine] oops

section \<open>Rosati's objection, as a derivable contradiction\<close>

text \<open>The naive account lets any one fully informed verdict settle the good
  (bN).  With asymmetry of "better" and one split, it is inconsistent.\<close>

theorem Rosati:
  assumes naive: "\<forall>p A B. dual p A B \<and> prefers p A B \<longrightarrow> bN A B"
      and asym:  "\<forall>A B. bN A B \<longrightarrow> \<not> bN B A"
      and sp:    "split A B"
  shows False
  using assms unfolding split_def dual_def by metis

section \<open>What the tradition-enriched account delivers\<close>

theorem survives_split:  \<comment> \<open>no contradiction under a split, but no verdict either\<close>
  "split A B \<longrightarrow> \<not> better A B \<and> \<not> better B A"
  unfolding split_def better_def dual_def using LO1 by metis

theorem split_excludes_convergence: "split A B \<longrightarrow> \<not> converge A B"
  unfolding split_def converge_def using LO1 by metis

theorem convergence_gives_verdict:
  "converge A B \<and> dual p A B \<and> prefers p A B \<longrightarrow> better A B"
  unfolding converge_def better_def by metis

theorem outvoted:  \<comment> \<open>"it's been outvoted by you": some mature member of A itself cannot hold d\<close>
  "better B A \<and> rival A B \<and> holds A d \<and> \<not> holds B d \<longrightarrow>
     (\<exists>p. mature p A \<and> \<not> tenable p d) \<and> (\<forall>p. dual p A B \<longrightarrow> \<not> tenable p d)"
  using LO4 unfolding better_def dual_def by metis

theorem dual_needs_history: "dual p A B \<longrightarrow> hist p A \<and> hist p B"
  unfolding dual_def using LO3 by blast

section \<open>The empirical question: both outcomes are consistent with the axioms\<close>

lemma "\<exists>A B. split A B"                        \<comment> \<open>order of formation may matter ...\<close>
  nitpick[satisfy, user_axioms, expect = genuine] oops
lemma "\<exists>A B. converge A B \<and> better A B"   \<comment> \<open>... or it may not\<close>
  nitpick[satisfy, user_axioms, expect = genuine] oops
lemma "converge A B"                            \<comment> \<open>so convergence is not a theorem\<close>
  nitpick[user_axioms, expect = genuine] oops

end
