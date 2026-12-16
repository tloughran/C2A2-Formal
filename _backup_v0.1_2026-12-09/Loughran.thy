theory Loughran
  imports Main
begin

text \<open>C2A2 v0.1 -- Tom Loughran: the tradition-enriched informed-desire account
  of the good.  DRAFT by Claude, 2026-12-09, from Tom's spoken statements of the
  accelerator-detector concept and "Three Rival Versions of Non-Moral Goodness"
  (which I have not read in full).  For Tom to correct.

  v0.1 changes, from Tom's answers of 2026-12-09:
  (1) "better" is perceiver-relative.  "Better for p" is prefers; "better for
      us" (better_us) is defined for a named group G by its agreement among
      those of its members who are dually mature.  There is no absolute better.
  (2) prefers, holds and tenable carry a time index, because LO4 is temporal.
  (3) Provisional judgment: every verdict is a verdict as of a time.\<close>

typedecl person
typedecl trad      \<comment> \<open>traditions, each with a way of life one can inhabit\<close>
typedecl doctrine  \<comment> \<open>a theory of the good (e.g. Rawls's)\<close>
typedecl time      \<comment> \<open>moments at which preference and doctrine are assessed; no ordering is assumed\<close>

consts
  mature  :: "person \<Rightarrow> trad \<Rightarrow> bool"          \<comment> \<open>p is a mature member of A (not time-indexed in v0.1: Claude's choice, for Tom to confirm)\<close>
  hist    :: "person \<Rightarrow> trad \<Rightarrow> bool"          \<comment> \<open>p knows how A's inquiry actually formed it\<close>
  rival   :: "trad \<Rightarrow> trad \<Rightarrow> bool"
  prefers :: "time \<Rightarrow> person \<Rightarrow> trad \<Rightarrow> trad \<Rightarrow> bool"
             \<comment> \<open>at t, p, as formed, prefers to inhabit A over B: "A is better for p at t"\<close>
  holds   :: "time \<Rightarrow> trad \<Rightarrow> doctrine \<Rightarrow> bool"   \<comment> \<open>at t, A holds d\<close>
  tenable :: "time \<Rightarrow> person \<Rightarrow> doctrine \<Rightarrow> bool" \<comment> \<open>at t, p can rationally hold d\<close>

definition dual :: "person \<Rightarrow> trad \<Rightarrow> trad \<Rightarrow> bool" where
  \<comment> \<open>the richly informed standpoint: mature membership in both\<close>
  "dual p A B \<equiv> mature p A \<and> mature p B \<and> A \<noteq> B"

definition better_us :: "person set \<Rightarrow> time \<Rightarrow> trad \<Rightarrow> trad \<Rightarrow> bool" where
  \<comment> \<open>"better for us": the verdict of a named group G at a hypothetical fully-informed time t, when some members of G are dually mature and every dually mature member prefers A (Tom's wording, 2026-12-09)\<close>
  "better_us G t A B \<equiv> (\<exists>p\<in>G. dual p A B) \<and> (\<forall>p\<in>G. dual p A B \<longrightarrow> prefers t p A B)"

definition split :: "person set \<Rightarrow> time \<Rightarrow> trad \<Rightarrow> trad \<Rightarrow> bool" where
  \<comment> \<open>Rosati's scenario inside G at t: two fully informed formations, opposite verdicts\<close>
  "split G t A B \<equiv> \<exists>p\<in>G. \<exists>q\<in>G. dual p A B \<and> dual q A B \<and> prefers t p A B \<and> prefers t q B A"

definition converge :: "person set \<Rightarrow> time \<Rightarrow> trad \<Rightarrow> trad \<Rightarrow> bool" where
  \<comment> \<open>order of formation does not matter: at t the dually mature of G agree\<close>
  "converge G t A B \<equiv> \<forall>p\<in>G. \<forall>q\<in>G. dual p A B \<and> dual q A B \<longrightarrow> (prefers t p A B \<longleftrightarrow> prefers t q A B)"

axiomatization where
  LO1:  "prefers t p A B \<longrightarrow> \<not> prefers t p B A" and
  LO2a: "rival A B \<longrightarrow> rival B A" and
  LO2b: "\<not> rival A A" and
  LO3:  "mature p A \<longrightarrow> hist p A" and
        \<comment> \<open>No mature membership without historical awareness; otherwise the tradition is dead.\<close>
  LO4:  "holds t A d \<and> \<not> holds t B d \<and> rival A B \<and> dual p A B \<and> prefers t p B A \<longrightarrow> \<not> tenable t p d"
        \<comment> \<open>Outvoting, at a time: formed in both, preferring the rival now, while the rival rejects the doctrine now, you cannot rationally hold it now.\<close>

text \<open>Deliberately NOT assumed: that the dually mature always prefer one side
  (they may find no conflict, or a third idea); that they converge; and any
  link at all between one time and another.\<close>

section \<open>Consistency\<close>

lemma True nitpick[satisfy, user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, expect = genuine] oops
lemma "\<exists>t p A B d. dual p A B \<and> rival A B \<and> holds t A d \<and> \<not> holds t B d \<and> prefers t p B A"
  nitpick[satisfy, user_axioms, card person = 1, card trad = 2, card doctrine = 1, card time = 1, expect = genuine] oops

section \<open>Rosati's objection, as a derivable contradiction\<close>

text \<open>The naive account lets any one fully informed verdict settle the good
  absolutely (bN, with no perceiver and no time).  With asymmetry of "better"
  and one split, it is inconsistent.\<close>

theorem Rosati:
  assumes naive: "\<forall>t p A B. dual p A B \<and> prefers t p A B \<longrightarrow> bN A B"
      and asym:  "\<forall>A B. bN A B \<longrightarrow> \<not> bN B A"
      and sp:    "split G t A B"
  shows False
proof -
  from sp obtain p q where "dual p A B" "dual q A B" "prefers t p A B" "prefers t q B A"
    unfolding split_def by blast
  moreover have "dual q B A" using \<open>dual q A B\<close> unfolding dual_def by auto
  ultimately have "bN A B" "bN B A" using naive by blast+
  thus False using asym by blast
qed

section \<open>What the tradition-enriched, perceiver-relative account delivers\<close>

lemma dual_sym: "dual p B A \<longleftrightarrow> dual p A B" unfolding dual_def by auto

theorem survives_split:  \<comment> \<open>no contradiction under a split, but no "better for us" either\<close>
  "split G t A B \<longrightarrow> \<not> better_us G t A B \<and> \<not> better_us G t B A"
  unfolding split_def better_us_def using LO1 dual_sym by blast

theorem split_excludes_convergence: "split G t A B \<longrightarrow> \<not> converge G t A B"
  unfolding split_def converge_def using LO1 by blast

theorem convergence_gives_verdict:
  "converge G t A B \<and> p \<in> G \<and> dual p A B \<and> prefers t p A B \<longrightarrow> better_us G t A B"
  unfolding converge_def better_us_def by blast

theorem outvoted:  \<comment> \<open>"it's been outvoted by you": at t, some mature member of A in G cannot hold d\<close>
  "better_us G t B A \<and> rival A B \<and> holds t A d \<and> \<not> holds t B d \<longrightarrow>
     (\<exists>p\<in>G. mature p A \<and> \<not> tenable t p d) \<and> (\<forall>p\<in>G. dual p A B \<longrightarrow> \<not> tenable t p d)"
proof (intro impI)
  assume a: "better_us G t B A \<and> rival A B \<and> holds t A d \<and> \<not> holds t B d"
  have all: "\<forall>p\<in>G. dual p A B \<longrightarrow> \<not> tenable t p d"
    using a LO4 dual_sym unfolding better_us_def by blast
  from a obtain p where "p \<in> G" "dual p A B" unfolding better_us_def using dual_sym by blast
  hence "mature p A \<and> \<not> tenable t p d" using all unfolding dual_def by blast
  thus "(\<exists>p\<in>G. mature p A \<and> \<not> tenable t p d) \<and> (\<forall>p\<in>G. dual p A B \<longrightarrow> \<not> tenable t p d)"
    using all \<open>p \<in> G\<close> by blast
qed

theorem dual_needs_history: "dual p A B \<longrightarrow> hist p A \<and> hist p B"
  unfolding dual_def using LO3 by blast

section \<open>Perceiver-relativity: "better for us" belongs to the group named\<close>

theorem subgroup_inherits:  \<comment> \<open>a subgroup with a dually mature member inherits the larger group's verdict\<close>
  "better_us G t A B \<and> H \<subseteq> G \<and> (\<exists>p\<in>H. dual p A B) \<longrightarrow> better_us H t A B"
  unfolding better_us_def by blast

theorem singleton_is_prefers:  \<comment> \<open>"better for me" is the one-member case\<close>
  "dual p A B \<longrightarrow> (better_us {p} t A B \<longleftrightarrow> prefers t p A B)"
  unfolding better_us_def by blast

lemma "better_us G t A B \<longrightarrow> better_us H t A B"   \<comment> \<open>one group's verdict does not bind another group\<close>
  nitpick[user_axioms, card person = 1, card trad = 2, card doctrine = 1, card time = 1, expect = genuine] oops
lemma "\<exists>G H t A B. better_us G t A B \<and> better_us H t B A"   \<comment> \<open>two groups can hold opposite verdicts at once\<close>
  nitpick[satisfy, user_axioms, card person = 2, card trad = 2, card doctrine = 1, card time = 1, expect = genuine] oops

section \<open>Provisional judgment: every verdict is a verdict as of a time\<close>

text \<open>Minimal reading, by Claude, for Tom to correct.  No axiom connects one time
  to another, so nothing concluded at t is carried to t'.  The checks below
  confirm that a verdict, and a loss of tenability, can each be reversed.\<close>

lemma "better_us G t A B \<longrightarrow> better_us G t' A B"   \<comment> \<open>a verdict does not persist of itself\<close>
  nitpick[user_axioms, card person = 1, card trad = 2, card doctrine = 1, card time = 2, expect = genuine] oops
lemma "\<not> tenable t p d \<longrightarrow> \<not> tenable t' p d"      \<comment> \<open>an outvoted doctrine may become tenable again\<close>
  nitpick[user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 2, expect = genuine] oops
lemma "\<exists>G t t' A B. better_us G t A B \<and> better_us G t' B A"   \<comment> \<open>the same group can reverse its verdict\<close>
  nitpick[satisfy, user_axioms, card person = 1, card trad = 2, card doctrine = 1, card time = 2, expect = genuine] oops

section \<open>The empirical question: both outcomes are consistent with the axioms\<close>

lemma "\<exists>G t A B. split G t A B"                          \<comment> \<open>order of formation may matter ...\<close>
  nitpick[satisfy, user_axioms, card person = 2, card trad = 2, card doctrine = 1, card time = 1, expect = genuine] oops
lemma "\<exists>G t A B. converge G t A B \<and> better_us G t A B"  \<comment> \<open>... or it may not\<close>
  nitpick[satisfy, user_axioms, card person = 1, card trad = 2, card doctrine = 1, card time = 1, expect = genuine] oops
lemma "converge G t A B"                                  \<comment> \<open>so convergence is not a theorem\<close>
  nitpick[user_axioms, card person = 2, card trad = 2, card doctrine = 1, card time = 1, expect = genuine] oops

end
