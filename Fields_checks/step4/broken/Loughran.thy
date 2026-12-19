theory Loughran
  imports Main
begin

text \<open>C2A2 v0.3 -- Tom Loughran: the tradition-enriched informed-desire account
  of the good.  DRAFT by Claude, 2026-12-09, from Tom's spoken statements of the
  accelerator-detector concept and "Three Rival Versions of Non-Moral Goodness"
  (which I have not read in full).  For Tom to correct.

  v0.2 changes, from Tom's rulings of 2026-12-09 (18:20 and 18:59):
  (1) TIME IS ORDERED AND BRANCHES.  A time is a state of a community's
      information.  le t u reads "u is t, or lies later on a course open from
      t".  The past is fixed (TI4); the future is not.
  (2) MATURITY IS DATED, AND CAN BE LOST (revised 2026-12-10).  v0.2 assumed
      that maturity and historical awareness, once reached, are kept (LO5,
      LO6).  Tom withdrew that: a catastrophic injury, bodily or moral, can
      undo maturity, and a mature member can convert to another tradition.
      Keeping is now a named condition, "steady", ordinary but not guaranteed.
  (3) THE WAGER.  better_us G t A B is a claim made at t about every course
      open from t: wherever some member of G has become dually mature, every
      dually mature member prefers A; and at least one such course is open.
  (4) CURRENT JUDGMENT.  judges G t A B is what v0.1 called better_us: the
      agreement, at t itself, of the members of G who are dually mature at t.
      It is provisional: a later judgment on the same course supersedes it.\<close>

typedecl person
typedecl trad      \<comment> \<open>traditions, each with a way of life one can inhabit\<close>
typedecl doctrine  \<comment> \<open>a theory of the good (e.g. Rawls's)\<close>
typedecl time      \<comment> \<open>states of a community's information, ordered by le, branching toward the future\<close>

consts
  le      :: "time \<Rightarrow> time \<Rightarrow> bool"              \<comment> \<open>le t u: u is t itself, or later on a course open from t\<close>
  mature  :: "time \<Rightarrow> person \<Rightarrow> trad \<Rightarrow> bool"   \<comment> \<open>at t, p is a mature member of A\<close>
  hist    :: "time \<Rightarrow> person \<Rightarrow> trad \<Rightarrow> bool"   \<comment> \<open>at t, p knows how A's inquiry actually formed it\<close>
  rival   :: "trad \<Rightarrow> trad \<Rightarrow> bool"
  prefers :: "time \<Rightarrow> person \<Rightarrow> trad \<Rightarrow> trad \<Rightarrow> bool"
             \<comment> \<open>at t, p, as formed, prefers to inhabit A over B: "A is better for p at t"\<close>
  holds   :: "time \<Rightarrow> trad \<Rightarrow> doctrine \<Rightarrow> bool"   \<comment> \<open>at t, A holds d\<close>
  tenable :: "time \<Rightarrow> person \<Rightarrow> doctrine \<Rightarrow> bool" \<comment> \<open>at t, p can rationally hold d\<close>
  whole   :: "time \<Rightarrow> person \<Rightarrow> bool"              \<comment> \<open>at t, p is wholehearted: not divided against himself in will\<close>
  fearful :: "time \<Rightarrow> person \<Rightarrow> bool"              \<comment> \<open>at t, p is fearful\<close>
  adheres :: "time \<Rightarrow> person \<Rightarrow> trad \<Rightarrow> bool"   \<comment> \<open>at t, p lives by A, mature in it or not\<close>
  dialogic :: "time \<Rightarrow> person \<Rightarrow> bool"             \<comment> \<open>at t, p is capable of dialogue\<close>
  hist_some :: "time \<Rightarrow> person \<Rightarrow> trad \<Rightarrow> bool" \<comment> \<open>at t, p has some grasp of how A's inquiry formed it (hist is the full grasp)\<close>
  adv_le  :: "time \<Rightarrow> trad \<Rightarrow> person \<Rightarrow> person \<Rightarrow> bool"
             \<comment> \<open>adv_le t A p q: at t, q is at least as far advanced in A as p.  The scale is the tradition's own: its mature members may set it (belts, degrees), and scores on the 40-step tests are one indicator.\<close>

definition dual :: "time \<Rightarrow> person \<Rightarrow> trad \<Rightarrow> trad \<Rightarrow> bool" where
  \<comment> \<open>the richly informed standpoint, at t: mature membership in both\<close>
  "dual t p A B \<equiv> mature t p A \<and> mature t p B \<and> A \<noteq> B"

definition informed :: "person set \<Rightarrow> time \<Rightarrow> trad \<Rightarrow> trad \<Rightarrow> bool" where
  \<comment> \<open>t is a fully informed time for G about A and B: some member is dually mature (Tom: "some", not "all")\<close>
  "informed G t A B \<equiv> \<exists>p\<in>G. dual t p A B"

definition judges :: "person set \<Rightarrow> time \<Rightarrow> trad \<Rightarrow> trad \<Rightarrow> bool" where
  \<comment> \<open>G's current judgment at t: t is fully informed, and every member dually mature at t prefers A at t\<close>
  "judges G t A B \<equiv> informed G t A B \<and> (\<forall>p\<in>G. dual t p A B \<longrightarrow> prefers t p A B)"

definition better_us :: "person set \<Rightarrow> time \<Rightarrow> trad \<Rightarrow> trad \<Rightarrow> bool" where
  \<comment> \<open>"better for us", the wager made at t: some course open from t reaches a fully informed time, and at every fully informed time on every open course G judges for A\<close>
  "better_us G t A B \<equiv> (\<exists>u. le t u \<and> informed G u A B) \<and> (\<forall>u. le t u \<and> informed G u A B \<longrightarrow> judges G u A B)"

definition split :: "person set \<Rightarrow> time \<Rightarrow> trad \<Rightarrow> trad \<Rightarrow> bool" where
  \<comment> \<open>Rosati's scenario inside G at t: two fully informed formations, opposite verdicts\<close>
  "split G t A B \<equiv> \<exists>p\<in>G. \<exists>q\<in>G. dual t p A B \<and> dual t q A B \<and> prefers t p A B \<and> prefers t q B A"

definition converge :: "person set \<Rightarrow> time \<Rightarrow> trad \<Rightarrow> trad \<Rightarrow> bool" where
  \<comment> \<open>order of formation does not matter: at t the dually mature of G agree\<close>
  "converge G t A B \<equiv> \<forall>p\<in>G. \<forall>q\<in>G. dual t p A B \<and> dual t q A B \<longrightarrow> (prefers t p A B \<longleftrightarrow> prefers t q A B)"

axiomatization where
  TI1:  "le t t" and
  TI2:  "le t u \<and> le u v \<longrightarrow> le t v" and
  TI3:  "le t u \<and> le u t \<longrightarrow> t = u" and
  TI4:  "le t v \<and> le u v \<longrightarrow> le t u \<or> le u t" and
        \<comment> \<open>Time is ordered; the past of any time is a single line.  Nothing says the future is: courses may branch.\<close>
  LO1:  "prefers t p A B \<longrightarrow> \<not> prefers t p B A" and
  LO2a: "rival A B \<longrightarrow> rival B A" and
  LO2b: "\<not> rival A A" and
  LO3:  "mature t p A \<longrightarrow> hist t p A" and
        \<comment> \<open>No mature membership without historical awareness; otherwise the tradition is dead.\<close>
  LO4:  "holds t A d \<and> \<not> holds t B d \<and> rival A B \<and> dual t p A B \<and> prefers t p B A \<longrightarrow> \<not> tenable t p d" and
        \<comment> \<open>Outvoting, at a time: formed in both, preferring the rival now, while the rival rejects the doctrine now, you cannot rationally hold it now.\<close>
  LO7:  "mature t p A \<longrightarrow> whole t p" and
        \<comment> \<open>Wholeheartedness is a mark of maturity (Tom, 2026-12-10).  A divided heart can come near to a tradition but cannot yet know what it is like to be in it: Augustine before the garden.\<close>
  LO8:  "\<not> whole t p \<longrightarrow> fearful t p" and
        \<comment> \<open>The divided are fearful (Tom, 2026-12-10).\<close>
  LO9:  "mature t p A \<longrightarrow> adheres t p A" and
        \<comment> \<open>Mature members are among a tradition's adherents.\<close>
  LO10a: "adv_le t A p p" and
  LO10b: "adv_le t A p q \<and> adv_le t A q r \<longrightarrow> adv_le t A p r" and
  LO10:  "mature t q A \<and> adheres t p A \<longrightarrow> adv_le t A p q" and
        \<comment> \<open>Advancement within a tradition is ordered, and a mature member is at least as far advanced as any adherent (Tom, 2026-12-10).  Not assumed: that any two adherents can be ranked.\<close>
  LO11a: "hist t p A \<longrightarrow> hist_some t p A" and
  LO11:  "hist_some t p A \<and> le t u \<and> (\<forall>v. le t v \<and> le v u \<longrightarrow> dialogic v p) \<longrightarrow> hist_some u p A" and
        \<comment> \<open>Some grasp of a tradition's history endures, even through loss of maturity and through conversion, as long as the member remains capable of dialogue (Tom, 2026-12-10).  The FULL grasp may endure but is not guaranteed to: a view of history belongs to an accepted whole, and if the whole changes the view may.\<close>
  LO12:  "mature t p A \<longrightarrow> dialogic t p"
        \<comment> \<open>Outside the capability of dialogue a person has no role with evidentiary implications (Tom, 2026-12-10).  Claude's rendering: such a person is not a mature member, so is counted in no judgment.\<close>

definition foremost :: "time \<Rightarrow> person \<Rightarrow> trad \<Rightarrow> bool" where
  \<comment> \<open>"most advanced thus far": an adherent whom no adherent of A is ahead of at t\<close>
  "foremost t p A \<equiv> adheres t p A \<and> (\<forall>q. adheres t q A \<longrightarrow> adv_le t A q p)"

definition steady :: "time \<Rightarrow> bool" where
  \<comment> \<open>from t on, on every open course, maturity once reached is kept: no catastrophic loss and no conversion away.  A condition, NOT an axiom.\<close>
  "steady t \<equiv> \<forall>u v p A. le t u \<and> le u v \<and> mature u p A \<longrightarrow> mature v p A"

definition dividing :: "trad \<Rightarrow> bool" where
  \<comment> \<open>a grouping that keeps its own adherents divided.  Tom's example was MacIntyre's liberalism "transformed into a tradition"; ruled 2026-12-17 15:54: such a grouping is not a tradition in the full sense, and is called one insofar as it seems and acts like one\<close>
  "dividing A \<equiv> \<forall>t p. adheres t p A \<longrightarrow> \<not> whole t p"

text \<open>Deliberately NOT assumed: that the dually mature always prefer one side
  (they may find no conflict, or a third idea); that they converge; that a
  preference, a doctrine or its tenability persists from one time to a later one;
  that anyone ever becomes dually mature; that time is a single line; that
  maturity, once reached, is kept.\<close>

section \<open>Consistency\<close>

lemma True nitpick[satisfy, user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, expect = genuine] oops
lemma "\<exists>t p A B d. dual t p A B \<and> rival A B \<and> holds t A d \<and> \<not> holds t B d \<and> prefers t p B A"
  nitpick[satisfy, user_axioms, card person = 1, card trad = 2, card doctrine = 1, card time = 1, expect = genuine] oops
lemma "\<exists>t u v. le t u \<and> le t v \<and> \<not> le u v \<and> \<not> le v u"   \<comment> \<open>the future can branch\<close>
  nitpick[satisfy, user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 3, expect = genuine] oops

section \<open>Rosati's objection, as a derivable contradiction\<close>

text \<open>The naive account lets any one fully informed verdict settle the good
  absolutely (bN, with no perceiver and no time).  With asymmetry of "better"
  and one split, it is inconsistent.\<close>

lemma dual_sym: "dual t p B A \<longleftrightarrow> dual t p A B" unfolding dual_def by auto

theorem Rosati:
  assumes naive: "\<forall>t p A B. dual t p A B \<and> prefers t p A B \<longrightarrow> bN A B"
      and asym:  "\<forall>A B. bN A B \<longrightarrow> \<not> bN B A"
      and sp:    "split G t A B"
  shows False
proof -
  from sp obtain p q where "dual t p A B" "dual t q A B" "prefers t p A B" "prefers t q B A"
    unfolding split_def by blast
  moreover have "dual t q B A" using \<open>dual t q A B\<close> dual_sym by blast
  ultimately have "bN A B" "bN B A" using naive by blast+
  thus False using asym by blast
qed

section \<open>Stability of maturity: ordinary, not guaranteed\<close>

theorem maturity_accumulates: "steady t \<and> dual t p A B \<and> le t u \<longrightarrow> dual u p A B"
  unfolding dual_def steady_def using TI1 by blast

theorem informed_stays_informed: "steady t \<and> informed G t A B \<and> le t u \<longrightarrow> informed G u A B"
  unfolding informed_def using maturity_accumulates by blast

lemma "mature t p A \<and> le t u \<longrightarrow> mature u p A"   \<comment> \<open>maturity can be lost\<close>
  nitpick[user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 2, expect = genuine] oops
lemma "\<exists>t u p A B. le t u \<and> mature t p A \<and> \<not> mature u p A \<and> mature u p B"   \<comment> \<open>conversion: mature in one tradition, later mature in another and no longer in the first\<close>
  nitpick[satisfy, user_axioms, card person = 1, card trad = 2, card doctrine = 1, card time = 2, expect = genuine] oops
lemma "\<exists>t p A. steady t \<and> mature t p A"   \<comment> \<open>the steady case is consistent too\<close>
  nitpick[satisfy, user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, expect = genuine] oops

theorem dual_needs_history: "dual t p A B \<longrightarrow> hist t p A \<and> hist t p B"
  unfolding dual_def using LO3 by blast

section \<open>Current judgment\<close>

lemma informed_sym: "informed G t B A \<longleftrightarrow> informed G t A B"
  unfolding informed_def using dual_sym by blast

lemma judges_asym: "judges G t A B \<longrightarrow> \<not> judges G t B A"
  unfolding judges_def informed_def using LO1 dual_sym by blast

theorem split_blocks_judgment:  \<comment> \<open>no contradiction under a split, but no judgment either way\<close>
  "split G t A B \<longrightarrow> informed G t A B \<and> \<not> judges G t A B \<and> \<not> judges G t B A"
  unfolding split_def judges_def informed_def using LO1 dual_sym by blast

theorem split_excludes_convergence: "split G t A B \<longrightarrow> \<not> converge G t A B"
  unfolding split_def converge_def using LO1 by blast

theorem convergence_gives_judgment:
  "converge G t A B \<and> p \<in> G \<and> dual t p A B \<and> prefers t p A B \<longrightarrow> judges G t A B"
  unfolding converge_def judges_def informed_def by blast

theorem outvoted:  \<comment> \<open>"it's been outvoted by you": at t, some mature member of A in G cannot hold d\<close>
  "judges G t B A \<and> rival A B \<and> holds t A d \<and> \<not> holds t B d \<longrightarrow>
     (\<exists>p\<in>G. mature t p A \<and> \<not> tenable t p d) \<and> (\<forall>p\<in>G. dual t p A B \<longrightarrow> \<not> tenable t p d)"
proof (intro impI)
  assume a: "judges G t B A \<and> rival A B \<and> holds t A d \<and> \<not> holds t B d"
  have all: "\<forall>p\<in>G. dual t p A B \<longrightarrow> \<not> tenable t p d"
    using a LO4 dual_sym unfolding judges_def by blast
  from a obtain p where "p \<in> G" "dual t p A B"
    unfolding judges_def informed_def using dual_sym by blast
  hence "mature t p A \<and> \<not> tenable t p d" using all unfolding dual_def by blast
  thus "(\<exists>p\<in>G. mature t p A \<and> \<not> tenable t p d) \<and> (\<forall>p\<in>G. dual t p A B \<longrightarrow> \<not> tenable t p d)"
    using all \<open>p \<in> G\<close> by blast
qed

section \<open>The wager: "better for us"\<close>

theorem wager_shows_when_informed:  \<comment> \<open>a true wager is already the current judgment wherever the group is informed\<close>
  "better_us G t A B \<and> le t u \<and> informed G u A B \<longrightarrow> judges G u A B"
  unfolding better_us_def by blast

theorem wager_test:  \<comment> \<open>how a wager is refuted: one later dually mature member who prefers the other side\<close>
  "le t u \<and> p \<in> G \<and> dual u p A B \<and> prefers u p B A \<longrightarrow> \<not> better_us G t A B"
  unfolding better_us_def judges_def informed_def using LO1 by blast

theorem wager_asym: "better_us G t A B \<longrightarrow> \<not> better_us G t B A"
  unfolding better_us_def using judges_asym informed_sym by blast

theorem wager_persists:  \<comment> \<open>a true wager stays true on every course that can still reach a fully informed time\<close>
  "better_us G t A B \<and> le t u \<and> (\<exists>v. le u v \<and> informed G v A B) \<longrightarrow> better_us G u A B"
  unfolding better_us_def using TI2 by blast

theorem judgment_stands_iff_wager:
  \<comment> \<open>a current judgment is never superseded by a contrary one exactly when the wager is true\<close>
  "judges G t A B \<longrightarrow>
     (better_us G t A B \<longleftrightarrow> (\<forall>u. le t u \<and> informed G u A B \<longrightarrow> judges G u A B))"
  unfolding better_us_def judges_def using TI1 by blast

theorem diverging_courses_defeat_the_wager:
  \<comment> \<open>if two courses open from t end in opposite judgments, neither side is "better for us" at t\<close>
  "le t u \<and> le t v \<and> judges G u A B \<and> judges G v B A \<longrightarrow> \<not> better_us G t A B \<and> \<not> better_us G t B A"
  by (metis better_us_def judges_asym judges_def informed_sym)

theorem split_defeats_the_wager:
  "split G t A B \<longrightarrow> \<not> better_us G t A B \<and> \<not> better_us G t B A"
  by (metis TI1 better_us_def split_blocks_judgment informed_sym)

section \<open>Perceiver-relativity: "better for us" belongs to the group named\<close>

theorem subgroup_inherits:  \<comment> \<open>a subgroup that can itself become informed inherits the larger group's wager\<close>
  "better_us G t A B \<and> H \<subseteq> G \<and> (\<exists>u. le t u \<and> informed H u A B) \<longrightarrow> better_us H t A B"
  unfolding better_us_def judges_def informed_def by blast

theorem singleton_is_prefers:  \<comment> \<open>"better for me, now" is the one-member case of current judgment\<close>
  "dual t p A B \<longrightarrow> (judges {p} t A B \<longleftrightarrow> prefers t p A B)"
  unfolding judges_def informed_def by blast

lemma "better_us G t A B \<longrightarrow> better_us H t A B"   \<comment> \<open>one group's wager does not bind another group\<close>
  nitpick[user_axioms, card person = 1, card trad = 2, card doctrine = 1, card time = 1, expect = genuine] oops
lemma "\<exists>G H t A B. better_us G t A B \<and> better_us H t B A"   \<comment> \<open>two groups can hold opposite true wagers at once\<close>
  nitpick[satisfy, user_axioms, card person = 2, card trad = 2, card doctrine = 1, card time = 1, expect = genuine] oops

section \<open>Provisional judgment: a later judgment supersedes an earlier one\<close>

lemma "judges G t A B \<and> le t u \<longrightarrow> judges G u A B"   \<comment> \<open>a current judgment does not persist of itself\<close>
  nitpick[user_axioms, card person = 1, card trad = 2, card doctrine = 1, card time = 2, expect = genuine] oops
lemma "\<exists>G t u A B. le t u \<and> judges G t A B \<and> judges G u B A"   \<comment> \<open>the same group can reverse its judgment later\<close>
  nitpick[satisfy, user_axioms, card person = 1, card trad = 2, card doctrine = 1, card time = 2, expect = genuine] oops
lemma "judges G t A B \<longrightarrow> better_us G t A B"   \<comment> \<open>so a current judgment is not yet a won wager\<close>
  nitpick[user_axioms, card person = 1, card trad = 2, card doctrine = 1, card time = 2, expect = genuine] oops
lemma "\<exists>G t A B. better_us G t A B \<and> \<not> informed G t A B"
  \<comment> \<open>a wager can be true before anyone is dually mature: it is about a state not yet actual\<close>
  nitpick[satisfy, user_axioms, card person = 1, card trad = 2, card doctrine = 1, card time = 2, expect = genuine] oops
lemma "\<not> tenable t p d \<and> le t u \<longrightarrow> \<not> tenable u p d"      \<comment> \<open>an outvoted doctrine may become tenable again\<close>
  nitpick[user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 2, expect = genuine] oops
lemma "\<exists>G t u v A B. le t u \<and> le t v \<and> judges G u A B \<and> judges G v B A"
  \<comment> \<open>two courses open from one time can end in opposite judgments\<close>
  nitpick[satisfy, user_axioms, card person = 1, card trad = 2, card doctrine = 1, card time = 3, expect = genuine] oops

section \<open>The empirical question: both outcomes are consistent with the axioms\<close>

lemma "\<exists>G t A B. split G t A B"                          \<comment> \<open>order of formation may matter ...\<close>
  nitpick[satisfy, user_axioms, card person = 2, card trad = 2, card doctrine = 1, card time = 1, expect = genuine] oops
lemma "\<exists>G t A B. converge G t A B \<and> better_us G t A B"  \<comment> \<open>... or it may not\<close>
  nitpick[satisfy, user_axioms, card person = 1, card trad = 2, card doctrine = 1, card time = 1, expect = genuine] oops
lemma "converge G t A B"                                  \<comment> \<open>so convergence is not a theorem\<close>
  nitpick[user_axioms, card person = 2, card trad = 2, card doctrine = 1, card time = 1, expect = genuine] oops

section \<open>Wholeheartedness as a mark of maturity (Tom, 2026-12-10)\<close>

text \<open>LO7 settles who counts.  A divided person is not dually mature, so she is
  neither counted in a group's judgment nor able to block it.  Where maturity
  is steady, so is the wholeheartedness of the mature.\<close>

theorem divided_is_not_mature: "\<not> whole t p \<longrightarrow> \<not> mature t p A"
  using LO7 by blast

theorem dually_mature_are_wholehearted: "dual t p A B \<longrightarrow> whole t p"
  unfolding dual_def using LO7 by blast

theorem divided_are_not_counted:  \<comment> \<open>a divided member is outside the informed standpoint altogether\<close>
  "\<not> whole t p \<longrightarrow> \<not> dual t p A B"
  unfolding dual_def using LO7 by blast

theorem judgment_rests_on_the_wholehearted:
  "judges G t A B \<longrightarrow> (\<exists>p\<in>G. dual t p A B \<and> whole t p \<and> prefers t p A B)"
  unfolding judges_def informed_def dual_def using LO7 by blast

theorem the_mature_stay_wholehearted: "steady t \<and> mature t p A \<and> le t u \<longrightarrow> whole u p"
  unfolding steady_def using TI1 LO7 by blast

theorem dividing_tradition_has_no_mature_members: "dividing A \<longrightarrow> \<not> mature t p A"
  unfolding dividing_def using LO7 LO9 by blast

theorem adherents_of_a_dividing_tradition_are_fearful: "dividing A \<and> adheres t p A \<longrightarrow> fearful t p"
  unfolding dividing_def using LO8 by blast

lemma "\<exists>A t p. dividing A \<and> adheres t p A"   \<comment> \<open>a dividing tradition with adherents can exist\<close>
  nitpick[satisfy, user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, expect = genuine] oops

lemma "\<exists>t u p A. le t u \<and> \<not> whole t p \<and> \<not> mature t p A \<and> mature u p A"
  \<comment> \<open>Augustine: divided and not yet mature at one time, whole and mature at a later one\<close>
  nitpick[satisfy, user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 2, expect = genuine] oops
lemma "whole t p \<longrightarrow> mature t p A"   \<comment> \<open>wholeheartedness is a mark of maturity, not the whole of it\<close>
  nitpick[user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, expect = genuine] oops
lemma "whole t p \<and> le t u \<longrightarrow> whole u p"   \<comment> \<open>outside maturity, wholeheartedness is not guaranteed to last\<close>
  nitpick[user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 2, expect = genuine] oops

theorem tradition_of_the_divided_has_no_mature_members:
  \<comment> \<open>Tom's corollary, 2026-12-10: if everyone at t is divided, no tradition has a mature member at t\<close>
  "(\<forall>p. \<not> whole t p) \<longrightarrow> (\<forall>p A. \<not> mature t p A)"
  using LO7 by blast

lemma "\<exists>A B p t. mature t p B \<and> (\<forall>u q. \<not> mature u q A)"
  \<comment> \<open>some traditions may have no mature members at any time, while another has one\<close>
  nitpick[satisfy, user_axioms, card person = 1, card trad = 2, card doctrine = 1, card time = 1, expect = genuine] oops

section \<open>Advancement, and what endures (Tom, 2026-12-10)\<close>

theorem the_mature_are_foremost: "mature t p A \<longrightarrow> foremost t p A"
  unfolding foremost_def using LO9 LO10 by blast

theorem history_outlasts_maturity:
  \<comment> \<open>whoever was once a mature member keeps some grasp of that tradition's history ever after\<close>
  "mature t p A \<and> le t u \<and> (\<forall>v. le t v \<and> le v u \<longrightarrow> dialogic v p) \<longrightarrow> hist_some u p A"
  using LO3 LO11a LO11 by blast

theorem outside_dialogue_not_counted: "\<not> dialogic t p \<longrightarrow> \<not> dual t p A B"
  unfolding dual_def using LO12 by blast

lemma "hist_some t p A \<and> le t u \<longrightarrow> hist_some u p A"   \<comment> \<open>beyond the capability of dialogue, even a partial grasp may go\<close>
  nitpick[user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 2, expect = genuine] oops
lemma "\<exists>t A p q. p \<noteq> q \<and> adheres t p A \<and> adheres t q A \<and> (\<forall>x y. adheres t x A \<and> adheres t y A \<longrightarrow> adv_le t A x y \<or> adv_le t A y x)"
  \<comment> \<open>a single ladder is possible, though not required\<close>
  nitpick[satisfy, user_axioms, card person = 2, card trad = 1, card doctrine = 1, card time = 1, expect = genuine] oops

lemma "\<exists>t p A. foremost t p A \<and> (\<forall>u q. \<not> mature u q A)"
  \<comment> \<open>a tradition can have a most-advanced-thus-far member and no mature member at any time\<close>
  nitpick[satisfy, user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, expect = genuine] oops
lemma "foremost t p A \<longrightarrow> mature t p A"   \<comment> \<open>being furthest along is not yet maturity\<close>
  nitpick[user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, expect = genuine] oops
lemma "adheres t p A \<and> adheres t q A \<longrightarrow> adv_le t A p q \<or> adv_le t A q p"   \<comment> \<open>two adherents need not be rankable\<close>
  nitpick[user_axioms, card person = 2, card trad = 1, card doctrine = 1, card time = 1, expect = genuine] oops
lemma "hist t p A \<and> le t u \<longrightarrow> hist u p A"   \<comment> \<open>the full grasp of history can be lost\<close>
  nitpick[user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 2, expect = genuine] oops
lemma "\<exists>t u p A B. le t u \<and> mature t p A \<and> \<not> mature u p A \<and> mature u p B \<and> hist u p A"
  \<comment> \<open>... and can also survive conversion whole\<close>
  nitpick[satisfy, user_axioms, card person = 1, card trad = 2, card doctrine = 1, card time = 2, expect = genuine] oops

section \<open>H3 Observer-relative lunch (Tom's rulings, 2026-12-14)\<close>

text \<open>Loughran's resolution, stated by Tom 2026-12-14 (pending as proposal
  PROP-2026-12-14-LF1): from the all-at-once standpoint every form is free
  lunch; for some observer travelling through it, some form is agentic work
  instead.  Ruling 2: the definition goes into both this theory and
  Fields_Anthropic_FEP.thy (ObserverRelativeLunch).  Later ruling: here it is
  indexed by person and time.  The observer is a person; travelling through
  is being at a time.  The all-at-once standpoint is no person at no time, so
  it is a separate, timeless predicate, and Fields's "ob \<noteq> Whole" holds by
  type.  Forms (lform) are new and local; no bridge is asserted in this file.
  B21 (C2A2_Integration_Fields.thy) bridges it one way, to Fields's person
  case; none to Wolfram.  A definition only: nothing here assumes it.\<close>

typedecl lform   \<comment> \<open>a form (morphology, architecture, way of life)\<close>

consts
  free_at_once :: "lform \<Rightarrow> bool"                    \<comment> \<open>f needs no history, seen all at once\<close>
  free_for     :: "time \<Rightarrow> person \<Rightarrow> lform \<Rightarrow> bool"  \<comment> \<open>at t, f needs no history for p\<close>
  agentic_for  :: "time \<Rightarrow> person \<Rightarrow> lform \<Rightarrow> bool"  \<comment> \<open>at t, f is agentic work for p\<close>

definition observer_relative_lunch :: bool where
  "observer_relative_lunch \<equiv> (\<forall>f. free_at_once f) \<and>
     (\<exists>t p f. \<not> free_for t p f \<and> agentic_for t p f)"

lemma observer_relative_lunch  \<comment> \<open>consistent with Loughran's axioms ...\<close>
  nitpick[satisfy, user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, card lform = 1, expect = genuine] oops
lemma observer_relative_lunch  \<comment> \<open>... and not forced by them\<close>
  nitpick[user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, card lform = 1, expect = genuine] oops

section \<open>Shared perception and two levels of objectivity (Tom, 2026-12-16)\<close>

text \<open>Tom's view, stated 2026-12-16 (17:05 and 17:33; verbatim in HANDOFF.md),
  "probably shared by W" (Wolfram).  All stability is relative to an observer;
  any shared judgement of stability is "logically minimized at 2".  "You can
  experience privately, but you can't perceive privately."  A shared
  perception need not be veridical in the fullest sense: "they all saw the
  mirage" makes sense.  So there are two levels.

  Level 1, shared_by: a group of at least two, every member of which has the
  experience.  Level 2, holds_up: Tom, 2026-12-16 18:36: "stable against all
  comers is inter-tradition dialogue talk".  So level 2 is built on the wager
  (better_us): the comers are the rivals of the group's tradition A, and the
  test is the dually mature.  real_against G t x A B: some open course reaches
  a time fully informed about A and B, and at every such time every dually
  mature member of G still has the experience.  holds_up G t x A: shared now,
  and real against every rival of A.  The first version (shared on every open
  course of the same group) is kept in _backup_2026-12-16_CA1/.

  Limitations.  (a) Tom's level 1 has the members' probabilities of action
  causally linked to an experience "they would describe as the same in some
  sense"; plain HOL has no probabilities, so the link and the sameness are
  carried only by both members experiencing the same lthing.  (b) The
  shape of level 2 (who the comers are, that each rival must be reachable,
  that the dually mature members of G give the verdict) is Claude's build on
  Tom's one-line ruling, not yet confirmed.  A tradition with no rival has
  nothing to hold up against, so there holds_up is just shared_by.  (c) Definitions
  only: no axiom is added, so nothing here can make the theory inconsistent.
  No bridge to Wolfram's WO12 is asserted.\<close>

typedecl lthing   \<comment> \<open>what an experience is of, as the one having it would describe it\<close>

consts
  experiences :: "time \<Rightarrow> person \<Rightarrow> lthing \<Rightarrow> bool"  \<comment> \<open>at t, p has an experience p would describe as of x; may be private\<close>

definition shared_by :: "person set \<Rightarrow> time \<Rightarrow> lthing \<Rightarrow> bool" where
  \<comment> \<open>level 1: at t, x is a shared perception of G: G has at least two members and every member experiences x\<close>
  "shared_by G t x \<equiv> (\<exists>p\<in>G. \<exists>q\<in>G. p \<noteq> q) \<and> (\<forall>p\<in>G. experiences t p x)"

definition perceived :: "time \<Rightarrow> person \<Rightarrow> lthing \<Rightarrow> bool" where
  \<comment> \<open>at t, p perceives x (not merely experiences it): p belongs to some group that shares it\<close>
  "perceived t p x \<equiv> \<exists>G. p \<in> G \<and> shared_by G t x"

definition real_against :: "person set \<Rightarrow> time \<Rightarrow> lthing \<Rightarrow> trad \<Rightarrow> trad \<Rightarrow> bool" where
  \<comment> \<open>the perception wager made at t, for A against the comer B: some open course reaches a time fully informed about A and B, and on every open course every member of G who is dually mature still experiences x\<close>
  "real_against G t x A B \<equiv> (\<exists>u. le t u \<and> informed G u A B) \<and>
     (\<forall>u. le t u \<longrightarrow> (\<forall>p\<in>G. dual u p A B \<longrightarrow> experiences u p x))"

definition holds_up :: "person set \<Rightarrow> time \<Rightarrow> lthing \<Rightarrow> trad \<Rightarrow> bool" where
  \<comment> \<open>level 2: all things considered real for G, whose tradition is A: shared now, and real against all comers (every rival of A)\<close>
  "holds_up G t x A \<equiv> shared_by G t x \<and> (\<forall>B. rival A B \<longrightarrow> real_against G t x A B)"

theorem perception_is_experience: "perceived t p x \<longrightarrow> experiences t p x"
  unfolding perceived_def shared_by_def by blast

theorem no_private_perception:  \<comment> \<open>"you can't perceive privately"\<close>
  "perceived t p x \<longrightarrow> (\<exists>q. q \<noteq> p \<and> experiences t q x)"
  unfolding perceived_def shared_by_def by metis

theorem a_pair_suffices:  \<comment> \<open>"logically minimized at 2"\<close>
  "p \<noteq> q \<and> experiences t p x \<and> experiences t q x \<longrightarrow> shared_by {p, q} t x"
  unfolding shared_by_def by blast

theorem perceived_iff_one_other:
  "perceived t p x \<longleftrightarrow> experiences t p x \<and> (\<exists>q. q \<noteq> p \<and> experiences t q x)"
proof
  assume "perceived t p x"
  then show "experiences t p x \<and> (\<exists>q. q \<noteq> p \<and> experiences t q x)"
    using perception_is_experience no_private_perception by blast
next
  assume "experiences t p x \<and> (\<exists>q. q \<noteq> p \<and> experiences t q x)"
  then obtain q where "q \<noteq> p" "experiences t p x" "experiences t q x" by blast
  then have "shared_by {p, q} t x" unfolding shared_by_def by auto
  then show "perceived t p x" unfolding perceived_def by blast
qed

theorem what_holds_up_is_shared: "holds_up G t x A \<longrightarrow> shared_by G t x"
  unfolding holds_up_def by blast

theorem perception_wager_test:  \<comment> \<open>how it is refuted: one later dually mature member who no longer has the experience\<close>
  "real_against G t x A B \<and> le t u \<and> p \<in> G \<and> dual u p A B \<longrightarrow> experiences u p x"
  unfolding real_against_def by blast

theorem perception_wager_persists:  \<comment> \<open>it stays true on every course that can still reach a fully informed time\<close>
  "real_against G t x A B \<and> le t u \<and> (\<exists>v. le u v \<and> informed G v A B) \<longrightarrow> real_against G u x A B"
  unfolding real_against_def using TI2 by blast

theorem real_against_sym: "real_against G t x A B \<longleftrightarrow> real_against G t x B A"
  unfolding real_against_def using dual_sym informed_sym by simp

lemma "\<exists>t p x. experiences t p x \<and> \<not> perceived t p x"   \<comment> \<open>"you can experience privately"\<close>
  nitpick[satisfy, user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, card lthing = 1, expect = genuine] oops
lemma "\<exists>G t x A B. rival A B \<and> holds_up G t x A"   \<comment> \<open>something can hold up against a rival\<close>
  nitpick[satisfy, user_axioms, card person = 2, card trad = 2, card doctrine = 1, card time = 1, card lthing = 1, expect = genuine] oops
lemma "\<exists>G t u x A B p. shared_by G t x \<and> rival A B \<and> le t u \<and> p \<in> G \<and> dual u p A B \<and> \<not> experiences u p x"
  \<comment> \<open>"they all saw the mirage": shared now, and gone for a member who has since become dually mature\<close>
  nitpick[satisfy, user_axioms, card person = 2, card trad = 2, card doctrine = 1, card time = 2, card lthing = 1, expect = genuine] oops
lemma "shared_by G t x \<and> rival A B \<longrightarrow> real_against G t x A B"   \<comment> \<open>so the two levels differ: sharing is not yet holding up\<close>
  nitpick[user_axioms, box = false, card person = 3, card trad = 2, card doctrine = 1, card time = 1, card lthing = 1, expect = genuine] oops
lemma "real_against G t x A B \<longrightarrow> shared_by G t x"   \<comment> \<open>nor does the wager alone say it is shared now\<close>
  nitpick[user_axioms, card person = 1, card trad = 2, card doctrine = 1, card time = 1, card lthing = 1, expect = genuine] oops
lemma "shared_by G t x \<longrightarrow> shared_by H t x"   \<comment> \<open>one community's shared perception does not bind another\<close>
  nitpick[user_axioms, card person = 2, card trad = 1, card doctrine = 1, card time = 1, card lthing = 1, expect = genuine] oops
lemma "\<exists>a b c d t x r. shared_by {a, b} t x \<and> \<not> experiences t c x \<and> \<not> experiences t d x \<and> shared_by {a, b} t r \<and> shared_by {c, d} t r"
  \<comment> \<open>the fork (us and bees), at level 1: the pair a, b share x and neither c nor d experiences it; r (the physics) is shared by both pairs.  box = false is needed: with Nitpick's default boxing this scope (four persons) reports only a potential model\<close>
  nitpick[satisfy, user_axioms, box = false, card person = 4, card trad = 1, card doctrine = 1, card time = 1, card lthing = 2, expect = genuine] oops

section \<open>H4 Rivals can be met (Tom, 2026-12-16 19:29) -- a hypothesis until 2026-12-17, now axiom LO13\<close>

text \<open>Tom: "Every rival must be possibly meetable.  (Otherwise, they are no
  rival; they are no indication of how beings like us can see the world, nor
  could we ever perceive them as a rival.  So no not-possibly-meetable rival
  is possible.)"  Stated here as a definition so that its consequences can be
  seen before it is asserted.  "Met" is read as: on some course, at some time,
  somebody is dually mature in the two.  That is the only notion of meeting
  the theory has; whether it is the right one is the open question, because
  of the theorem below.\<close>

definition rivals_meetable :: bool where
  "rivals_meetable \<equiv> \<forall>A B. rival A B \<longrightarrow> (\<exists>t p. dual t p A B)"

theorem a_dividing_tradition_is_nobodys_rival:
  \<comment> \<open>if meeting means dual maturity, a tradition that keeps its own adherents divided can be met by no one, so it is no one's rival\<close>
  "rivals_meetable \<and> dividing A \<longrightarrow> \<not> rival A B"
  unfolding rivals_meetable_def dual_def using dividing_tradition_has_no_mature_members by blast

text \<open>ASSERTED 2026-12-17.  Tom, 16:23: "Every rival in the relevant,
  potentially evidentiary sense, can be met; otherwise, they are not possibly
  evidentiary."  16:37: "Evidentiary rivals are the only ones in discussion.
  There could be enemies who are not rivals, and they could destroy a
  tradition, but not by presenting a rival to it."  So rival, throughout this
  theory, means a rival that can bear evidence, and every such rival can be
  met.  "Met" is dual maturity, the same notion as a test (16:23).  Enemies
  that are not rivals are not spoken of here.\<close>

axiomatization where
  LO13: "rival A B \<longrightarrow> (\<exists>t p. dual t p A B)"
        \<comment> \<open>Every rival can be met: on some course, at some time, somebody is a mature member of both.\<close>

theorem every_rival_can_be_met: rivals_meetable
  unfolding rivals_meetable_def using LO13 by blast

theorem a_wholly_dividing_grouping_is_nobodys_rival:  \<comment> \<open>now without the "if": it can destroy, but it presents no rival\<close>
  "dividing A \<longrightarrow> \<not> rival A B"
  using a_dividing_tradition_is_nobodys_rival every_rival_can_be_met by blast

text \<open>Tom, 2026-12-16 19:45, on that theorem: a tradition is defined by what
  it holds in common.  A grouping that divides its own members is "a mere
  heap", without unity, and a tradition only in a pros hen sense: it is the
  group who agree to divide others, together with those others.  It can be
  engaged in its parts (the core, and those the core controls, "who may have
  ears to hear"), but "insofar as they are divided, they are no tradition at
  all".  So the theorem is accepted, read as: a heap is no one's rival AS A
  TRADITION.  The type trad therefore contains both traditions proper and
  heaps.  The next theorem shows how far the point reaches for a grouping
  that divides EVERY adherent, which is what dividing says.

  Tom, 20:00, corrects the identification of heap with dividing: "A genuine
  tradition can exist inside a heap.  There may be a core group who agree
  substantially ... but are mistaken about which other members do also ...
  There could even be two traditions or more inside a heap ... not every
  member of a heap need be divided, but can be whole-thus-far (the most any
  of us are) and united with some others, with the contours of that group
  just not fully recognized."  So heap is NOT dividing.  A heap is a grouping
  that lacks the unity of a tradition; a wholly dividing grouping is the
  limiting case.  unified is a new primitive with no axiom on it yet.

  CHANGED 2026-12-17 (Tom, 15:54): "unified in this sense is agreement on
  core (= MM-shared) principles, and relationships capable of sustaining
  collaboration based on those core principles.  (This characterization of
  relationships is essential, and I am remiss in not having made it explicit
  until now.)"  So unified is no longer a primitive: it is defined below,
  at a time, from agreed_on (moved up from the track-record section) and a
  new primitive, sustaining, which has no axiom.  heap follows it and is at a
  time too.  Same message: "If all members are divided, there is [no] stable
  agreement, and thus no tradition, and thus no track record.  This can seem
  to be otherwise, but the incoherence of putative MM commitments will
  fracture in contradiction."  (Claude reads the missing "no" in.)  What was
  the hypothesis wholly_dividing_is_heap is therefore now a theorem.\<close>

definition lies_within :: "trad \<Rightarrow> trad \<Rightarrow> bool" where
  \<comment> \<open>C lies within A: whoever lives by C lives by A\<close>
  "lies_within C A \<equiv> \<forall>t p. adheres t p C \<longrightarrow> adheres t p A"

theorem what_lies_within_a_wholly_dividing_grouping_is_wholly_dividing:
  \<comment> \<open>dividing says EVERY adherent is divided, so it passes to every part.  This is about the limiting case only, NOT about heaps in general (Tom, 20:00)\<close>
  "dividing A \<and> lies_within C A \<longrightarrow> dividing C"
  unfolding dividing_def lies_within_def by blast

definition agreed_on :: "time \<Rightarrow> trad \<Rightarrow> lthing \<Rightarrow> bool" where
  \<comment> \<open>at u, x is held in common by A's mature members: at least two, and every one of them experiences x.  Only their agreement is evidentiary (Tom, 2026-12-17).  What they so share is A's core\<close>
  "agreed_on u A x \<equiv> shared_by {p. mature u p A} u x"

consts
  collaborates :: "time \<Rightarrow> person \<Rightarrow> trad \<Rightarrow> bool"   \<comment> \<open>at t, p's relationships with A's mature members are capable of sustaining collaboration on what those members agree on.  A primitive with NO axiom\<close>
  rejects      :: "time \<Rightarrow> person \<Rightarrow> lthing \<Rightarrow> bool"  \<comment> \<open>at t, p disagrees with x.  Not sharing x is NOT rejecting it: p may not yet have entertained it, or be in via, thinking it through (Tom, 2026-12-17 16:23).  NO axiom\<close>

definition sustaining :: "time \<Rightarrow> trad \<Rightarrow> bool" where
  \<comment> \<open>the practical side of unity: at t every mature member of A stands in collaborative relationships with the others.  "Agreement is the theoretical side; collaboration is the practical side."  Only the relationships among the mature are evidentiary; keeping a tradition ALIVE needs more (with apprentices, students, maturing members), and "a tradition can be a tradition and still die out" (Tom, 16:23).  A primitive until 16:23; Claude's choice to define it from collaborates\<close>
  "sustaining t A \<equiv> \<forall>p. mature t p A \<longrightarrow> collaborates t p A"

axiomatization where
  LO14: "whole t p \<and> experiences t p x \<longrightarrow> \<not> rejects t p x"
        \<comment> \<open>The wholehearted do not reject what they share.  Tom, 2026-12-17 16:37: "a tautology, not a hypothesis.  To share is to mutually accept; accept and reject are antithetical, and cannot possibly be both true at once, except in a divided person".  The exception is his, so the axiom is stated for the wholehearted and not for everyone.\<close>

definition unified :: "time \<Rightarrow> trad \<Rightarrow> bool" where
  \<comment> \<open>at t, A has the unity of a tradition proper: its mature members agree on something, and their relationships can sustain collaboration on it (Tom, 2026-12-17 15:54)\<close>
  "unified t A \<equiv> (\<exists>x. agreed_on t A x) \<and> sustaining t A"

definition heap :: "time \<Rightarrow> trad \<Rightarrow> bool" where
  \<comment> \<open>at t, a grouping without the unity of a tradition: "a mere heap", a tradition only in a pros hen sense\<close>
  "heap t A \<equiv> \<not> unified t A"

definition wholly_dividing_is_heap :: bool where
  \<comment> \<open>a grouping that divides every adherent is a heap at every time.  A hypothesis until 2026-12-17; now proved, next\<close>
  "wholly_dividing_is_heap \<equiv> \<forall>A t. dividing A \<longrightarrow> heap t A"

theorem a_wholly_dividing_grouping_is_a_heap: wholly_dividing_is_heap
  \<comment> \<open>the divided are not mature (LO7), so nobody's agreement counts and there is no core\<close>
  unfolding wholly_dividing_is_heap_def heap_def unified_def agreed_on_def shared_by_def
  using dividing_tradition_has_no_mature_members by blast

lemma "\<exists>A C t p. C \<noteq> A \<and> heap t A \<and> lies_within C A \<and> unified t C \<and> mature t p C"
  \<comment> \<open>a genuine tradition inside a heap, with a mature (so wholehearted) member\<close>
  nitpick[satisfy, user_axioms, card person = 2, card trad = 2, card doctrine = 1, card time = 1, card lthing = 1, expect = genuine] oops
lemma "\<exists>A C D t. rivals_meetable \<and> heap t A \<and> lies_within C A \<and> lies_within D A \<and> unified t C \<and> unified t D \<and> rival C D"
  \<comment> \<open>two traditions inside one heap, rivals to each other and meetable: "there may be rivals in such groups"\<close>
  nitpick[satisfy, user_axioms, box = false, card person = 2, card trad = 3, card doctrine = 1, card time = 1, card lthing = 1, expect = genuine] oops
lemma "heap t A \<longrightarrow> dividing A"   \<comment> \<open>a heap need not divide every member\<close>
  nitpick[user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, card lthing = 1, expect = genuine] oops
lemma "(\<exists>x. agreed_on t A x) \<longrightarrow> unified t A"   \<comment> \<open>agreement on a core is not yet unity: the relationships are a further matter\<close>
  nitpick[user_axioms, card person = 2, card trad = 1, card doctrine = 1, card time = 1, card lthing = 1, expect = genuine] oops

text \<open>The two senses of adherent (Tom, 2026-12-16 20:11, ruled essential
  20:22; defined 2026-12-17 16:23): "adherents have no disagreements on core
  principles, plus collaborative relationships.  Seems a workable definition
  to me.  But I may not disagree because I have not yet entertained some
  principle, or am in via, thinking it through ... still an adherent."
  adheres stays as the apparent sense (lives by A).  actual_adherent is the
  second sense.  It asks for NO REJECTION of the core, not for sharing it.
  Agreed 16:37: an actual adherent is also an adherent in the apparent sense
  ("adherence is relevant to both core principles and relationships"), and
  there must be a core.  Also 16:37: a divided person "cannot be an adherent
  or (further) a mature member of any T".  Claude reads "adherent" there as
  this second sense, since dividing groupings have adherents in the first;
  so actual_adherent now requires wholeheartedness.  "Nobody rejects what he
  shares" is axiom LO14 above, stated for the wholehearted.\<close>

definition actual_adherent :: "time \<Rightarrow> person \<Rightarrow> trad \<Rightarrow> bool" where
  "actual_adherent t p A \<equiv> adheres t p A \<and> whole t p \<and> (\<exists>x. agreed_on t A x) \<and> (\<forall>x. agreed_on t A x \<longrightarrow> \<not> rejects t p x) \<and> collaborates t p A"

theorem the_mature_of_a_unified_tradition_are_actual_adherents:
  "unified t A \<and> mature t p A \<longrightarrow> actual_adherent t p A"
  unfolding unified_def sustaining_def actual_adherent_def agreed_on_def shared_by_def
  using LO7 LO9 LO14 by blast

theorem no_divided_person_is_an_actual_adherent: "\<not> whole t p \<longrightarrow> \<not> actual_adherent t p A"
  unfolding actual_adherent_def by blast

theorem a_wholly_dividing_grouping_has_no_actual_adherent: "dividing A \<longrightarrow> \<not> actual_adherent t p A"
  unfolding dividing_def actual_adherent_def by blast

lemma "\<exists>t p A x. actual_adherent t p A \<and> agreed_on t A x \<and> \<not> experiences t p x \<and> \<not> mature t p A"
  \<comment> \<open>in via: an actual adherent, not mature, who does not yet share a core principle and does not reject it\<close>
  nitpick[satisfy, user_axioms, box = false, card person = 3, card trad = 1, card doctrine = 1, card time = 1, card lthing = 1, expect = genuine] oops
lemma "adheres t p A \<longrightarrow> actual_adherent t p A"   \<comment> \<open>the two senses come apart\<close>
  nitpick[user_axioms, box = false, card person = 1, card trad = 1, card doctrine = 1, card time = 1, card lthing = 1, expect = genuine] oops
lemma "\<exists>t p x. experiences t p x \<and> rejects t p x"   \<comment> \<open>accepting and rejecting at once stays possible, for the divided only (LO14)\<close>
  nitpick[satisfy, user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, card lthing = 1, expect = genuine] oops

lemma "rivals_meetable \<and> (\<exists>A B. rival A B)"   \<comment> \<open>consistent, with a pair of rivals\<close>
  nitpick[satisfy, user_axioms, card person = 1, card trad = 2, card doctrine = 1, card time = 1, card lthing = 1, expect = genuine] oops
text \<open>(The check that rivals_meetable is not forced by the axioms was withdrawn on 2026-12-17: it is now LO13.)\<close>

section \<open>Track record: what makes a grouping a tradition (Tom, 2026-12-16 20:31; agreed 21:02)\<close>

text \<open>Tom's worry, 20:31: "haven't we required that all traditions become
  ultimately stable traditions?  That seems too strong ... just as stability
  has a frequency (stands for so long: on whose timescale?), so must surviving
  challenge have a clock, and not a precise one.  It's a spectrum ... some
  measure of survival is always present in any claim to tradition.  'Old, but
  never been tested ever' can only be characteristic of partial conditions for
  the emergence of tradition.  A team that's old but never had a game ... not
  obviously a team."

  Agreed 21:02: two things that level 2 ran together are separated.

  BEING A TRADITION looks backward and comes in degrees.  A grouping has a
  track record over a stretch of the actual past (from s to t; the past of t
  is a single line by TI4) when its mature members, at least two, agreed on
  x at every time in the stretch, and the agreement was put to a test at
  least once in it.  One stretch is at least as long as another when it contains it
  (stretch_within): an ordering, no clock.

  REAL, ALL THINGS CONSIDERED looks forward and is an ideal: the wager
  (real_against, holds_up), unchanged above.  It is no longer the test of
  whether something is a tradition.

  Limitations.  (a) [superseded 2026-12-17, see the last paragraph]
  put_to_test was a primitive with NO axiom: what a test consists of was not
  stated.
  The theorems below hold whatever a test is; the checks show only
  consistency.  (b) "Agreement" is carried by every mature member
  experiencing the same lthing, as at level 1; agreeing "axiomatically" and
  "relationally" is not expressed.  (c) Tom's two senses of adherent (20:11, ruled essential
  20:22) get no new predicate: when a core C lies within a larger grouping A,
  the adherents of C are the actual adherents and the adherents of A the
  apparent ones.  Division among persons is, for the mature, the failure of
  agreed_on; division within a person is not whole.  (d) unified / heap are left as they
  were.  Whether "has a track record" should replace unified is not ruled.
  (e) Definitions only: no axiom is added.

  Foremost (Tom, 21:02: "yes to foremost").  LO7 stands: a mature member is
  wholehearted.  The leading members of a tradition that divides its own
  adherents within themselves (Tom's case: liberalism) are therefore foremost,
  most advanced thus far, and not mature.  Nothing new is needed for this;
  the checks below show that such a tradition can still have a track
  record.

  CHANGED 2026-12-17 (Tom, 14:22): "An evidentiary record never needs the
  whole body of adherents to agree.  That would make every adherent a mature
  member, wouldn't it?  Only MM agreement is evidentiary, and thus belongs
  in an evidentiary record.  Such a record is not a complete description."
  As built on 12-16 a record needed every adherent to agree, which gave
  every adherent the standing of a mature member and let one novice's
  dissent erase a record.  agreed_on now speaks of the mature members only.
  Consequences, all checked below: (1) a record needs mature members, at
  least two (the 12-16 check that it needs none is withdrawn); (2) a
  grouping that divides EVERY adherent has no record, by LO7 and LO9; so
  (3) the leading members of such a grouping, being foremost and not mature,
  give no evidence, and the 12-16 liberalism check now needs two
  wholehearted mature members beside the divided leader; (4) the record says
  nothing of what the other adherents hold: "not a complete description".
  Consequences (2) and (3) have NOT been put to Tom.

  RULED 2026-12-17 (Tom, 15:54).  Consequences (1) to (3) accepted: "MM only
  in the evidentiary record"; a grouping all of whose members are divided has
  no stable agreement, "and thus no tradition, and thus no track record";
  liberalism "is thus not a tradition in the full sense, but can seem like
  one and have many of the marks of traditions: just not coherent MM
  agreement".  And: "tested in this sense is equivalent to dually mature
  member interactions with outcomes".  So put_to_test is now DEFINED: A's
  agreement is tested at u when somebody is at u a mature member both of A
  and of a rival of A.  The outcome is whether that person still shares x
  (test_passed).  Consequences, checked below: a record needs a rival; every
  test inside a record is passed, because the tester is one of A's mature
  members and they agree throughout; a test can be failed, and then the
  agreement, and the record, end there.  Limitation (d) is superseded too:
  unified is defined above.  NOT ruled: whether a track record should also
  require the relationships (sustaining), that is, unity throughout the
  stretch and not agreement only.  As built it requires agreement only.

  RULED 2026-12-17 (Tom, 16:23): "relationship requirement must also be met.
  These principles are both theoretical and practical: agreement is the
  theoretical side; collaboration is the practical side."  "Track record
  requires unity."  So a record now needs agreement AND sustaining at every
  time of its stretch.  Also ruled: one dually mature member is enough for a
  test; the outcome of a test is whether the tester still shares the core
  ("not trivial and not previously recognized by me"); meeting a rival and
  testing against it are one notion.  On H4 he wrote: "disagree with the
  hypothesis, I think.  Every rival in the relevant, potentially evidentiary
  sense, can be met; otherwise, they are not possibly evidentiary."  Claude
  could not tell whether this asserts H4 for every rival or only for those
  that figure in evidence, so H4 is still NOT asserted; meetable is defined
  below and every rival that figures in a test is shown to be met.\<close>

definition put_to_test :: "time \<Rightarrow> trad \<Rightarrow> lthing \<Rightarrow> bool" where
  \<comment> \<open>at u, A's agreement on x meets a challenge ("a game"): somebody is a mature member both of A and of a rival of A (Tom, 2026-12-17 15:54).  The same meeting tests everything A's mature members agree on, so x does not appear on the right\<close>
  "put_to_test u A x \<equiv> \<exists>B p. rival A B \<and> dual u p A B"

definition test_passed :: "time \<Rightarrow> trad \<Rightarrow> lthing \<Rightarrow> bool" where
  \<comment> \<open>the outcome: at u there is such a meeting, and everyone dually mature in A and a rival still shares x\<close>
  "test_passed u A x \<equiv> put_to_test u A x \<and> (\<forall>B p. rival A B \<and> dual u p A B \<longrightarrow> experiences u p x)"

definition track_record :: "trad \<Rightarrow> time \<Rightarrow> time \<Rightarrow> lthing \<Rightarrow> bool" where
  \<comment> \<open>from s to t, A's mature members agreed on x and stood in collaborative relationships throughout (unity, theoretical and practical), and the agreement was tested at least once\<close>
  "track_record A s t x \<equiv> le s t \<and> (\<forall>u. le s u \<and> le u t \<longrightarrow> agreed_on u A x \<and> sustaining u A) \<and> (\<exists>u. le s u \<and> le u t \<and> put_to_test u A x)"

definition has_record :: "time \<Rightarrow> trad \<Rightarrow> bool" where
  \<comment> \<open>at t, A has some track record reaching up to t: "some measure of survival"\<close>
  "has_record t A \<equiv> \<exists>s x. track_record A s t x"

definition stretch_within :: "time \<Rightarrow> time \<Rightarrow> time \<Rightarrow> time \<Rightarrow> bool" where
  \<comment> \<open>the stretch from s' to t' lies inside the stretch from s to t\<close>
  "stretch_within s' t' s t \<equiv> le s s' \<and> le s' t' \<and> le t' t"

theorem never_tested_no_record:  \<comment> \<open>"a team that's old but never had a game"\<close>
  "(\<forall>u. \<not> put_to_test u A x) \<longrightarrow> \<not> track_record A s t x"
  unfolding track_record_def by blast

theorem a_record_is_agreed_throughout: "track_record A s t x \<and> le s u \<and> le u t \<longrightarrow> agreed_on u A x"
  unfolding track_record_def by blast

theorem a_record_grows:  \<comment> \<open>a record lengthens for as long as the agreement goes on; this is where the single line of the past (TI4) is used\<close>
  "track_record A s t x \<and> le t v \<and> (\<forall>u. le t u \<and> le u v \<longrightarrow> agreed_on u A x \<and> sustaining u A) \<longrightarrow> track_record A s v x"
  unfolding track_record_def by (meson TI2 TI4)

theorem a_tested_part_of_a_record_is_a_record:
  "track_record A s t x \<and> stretch_within s' t' s t \<and> (\<exists>u. le s' u \<and> le u t' \<and> put_to_test u A x) \<longrightarrow> track_record A s' t' x"
  unfolding track_record_def stretch_within_def by (meson TI2)

theorem stretch_within_trans: "stretch_within a b c d \<and> stretch_within c d e f \<longrightarrow> stretch_within a b e f"
  unfolding stretch_within_def by (meson TI2)

theorem a_record_needs_mature_members:  \<comment> \<open>added 2026-12-17: only mature members' agreement is evidentiary, and it takes two to share\<close>
  "has_record t A \<longrightarrow> (\<exists>p q. p \<noteq> q \<and> mature t p A \<and> mature t q A)"
  unfolding has_record_def track_record_def agreed_on_def shared_by_def using TI1 by blast

theorem a_wholly_dividing_grouping_has_no_record:  \<comment> \<open>added 2026-12-17: whoever is divided is not mature (LO7), so a grouping that divides every adherent has no mature member and no record\<close>
  "dividing A \<longrightarrow> \<not> has_record t A"
  using a_record_needs_mature_members LO7 LO9 unfolding dividing_def by blast

theorem what_all_adherents_share_the_mature_agree_on:  \<comment> \<open>added 2026-12-17: the 12-16 notion gives today's, where there are two mature members; not the other way round (check below)\<close>
  "shared_by {p. adheres u p A} u x \<and> (\<exists>p q. p \<noteq> q \<and> mature u p A \<and> mature u q A) \<longrightarrow> agreed_on u A x"
  unfolding agreed_on_def shared_by_def using LO9 by blast

theorem a_record_passes_its_tests:  \<comment> \<open>added 2026-12-17: the tester is one of A's mature members, and they agree throughout\<close>
  "track_record A s t x \<and> le s u \<and> le u t \<and> put_to_test u A x \<longrightarrow> test_passed u A x"
  unfolding track_record_def agreed_on_def shared_by_def test_passed_def dual_def by blast

theorem a_record_needs_a_rival:  \<comment> \<open>added 2026-12-17: no rival, no game\<close>
  "has_record t A \<longrightarrow> (\<exists>B. rival A B)"
  unfolding has_record_def track_record_def put_to_test_def by blast

lemma "put_to_test u A x \<longrightarrow> test_passed u A x"   \<comment> \<open>a test can be failed\<close>
  nitpick[user_axioms, card person = 1, card trad = 2, card doctrine = 1, card time = 1, card lthing = 1, expect = genuine] oops
theorem a_record_needs_unity:  \<comment> \<open>added 2026-12-17 16:23: "track record requires unity"\<close>
  "has_record t A \<longrightarrow> unified t A"
  unfolding has_record_def track_record_def unified_def using TI1 by blast

definition meetable :: "trad \<Rightarrow> trad \<Rightarrow> bool" where
  \<comment> \<open>A and B can be met: on some course, at some time, somebody is dually mature in the two\<close>
  "meetable A B \<equiv> \<exists>t p. dual t p A B"

theorem a_test_is_against_a_rival_that_is_met:  \<comment> \<open>meeting and testing are one notion (Tom, 16:23): only a rival that can be met figures in evidence\<close>
  "put_to_test u A x \<longrightarrow> (\<exists>B. rival A B \<and> meetable A B)"
  unfolding put_to_test_def meetable_def by blast
lemma "\<exists>A s t x. track_record A s t x"   \<comment> \<open>a track record is possible\<close>
  nitpick[satisfy, user_axioms, card person = 2, card trad = 2, card doctrine = 1, card time = 1, card lthing = 1, expect = genuine] oops
lemma "\<exists>A s t x. s \<noteq> t \<and> le s t \<and> (\<forall>u. le s u \<and> le u t \<longrightarrow> agreed_on u A x) \<and> \<not> has_record t A"
  \<comment> \<open>old, agreed throughout, never tested: no record\<close>
  nitpick[satisfy, user_axioms, card person = 2, card trad = 1, card doctrine = 1, card time = 2, card lthing = 1, expect = genuine] oops
lemma "\<exists>A C t. C \<noteq> A \<and> lies_within C A \<and> has_record t C \<and> \<not> has_record t A"
  \<comment> \<open>a core with a record inside a larger grouping that has none (Tom, 20:00 and 20:22)\<close>
  nitpick[satisfy, user_axioms, box = false, card person = 3, card trad = 2, card doctrine = 1, card time = 1, card lthing = 1, expect = genuine] oops
lemma "track_record A s t x \<and> le t v \<longrightarrow> has_record v A"   \<comment> \<open>a record can end: some measure of survival, not permanence\<close>
  nitpick[user_axioms, card person = 2, card trad = 2, card doctrine = 1, card time = 2, card lthing = 1, expect = genuine] oops
lemma "track_record A s t x \<and> rival A B \<longrightarrow> real_against {p. adheres t p A} t x A B"
  \<comment> \<open>the split: a tradition with a record need not be real all things considered\<close>
  nitpick[user_axioms, card person = 2, card trad = 2, card doctrine = 1, card time = 2, card lthing = 1, expect = genuine] oops
lemma "real_against G t x A B \<longrightarrow> has_record t A"   \<comment> \<open>nor does the forward-looking ideal confer a record\<close>
  nitpick[user_axioms, card person = 2, card trad = 2, card doctrine = 1, card time = 1, card lthing = 1, expect = genuine] oops
lemma "agreed_on u A x \<longrightarrow> (\<forall>p. adheres u p A \<longrightarrow> experiences u p x)"
  \<comment> \<open>"not a complete description" (Tom, 2026-12-17): the mature can agree while another adherent does not share it\<close>
  nitpick[user_axioms, card person = 3, card trad = 1, card doctrine = 1, card time = 1, card lthing = 1, expect = genuine] oops
lemma "\<exists>A t p. foremost t p A \<and> \<not> whole t p \<and> has_record t A"
  \<comment> \<open>a record, and a leading member who is divided, so foremost and not mature: possible now only beside two wholehearted mature members (changed 2026-12-17)\<close>
  nitpick[satisfy, user_axioms, box = false, card person = 3, card trad = 2, card doctrine = 1, card time = 1, card lthing = 1, expect = genuine] oops
lemma "\<exists>A s t s' t' x. track_record A s t x \<and> track_record A s' t' x \<and> \<not> stretch_within s t s' t' \<and> \<not> stretch_within s' t' s t"
  \<comment> \<open>no precise clock: two records need not be comparable in length\<close>
  nitpick[satisfy, user_axioms, card person = 2, card trad = 2, card doctrine = 1, card time = 2, card lthing = 1, expect = genuine] oops

section \<open>Respect, and full exchange on a question (Tom, 2026-12-18)\<close>

text \<open>RESPECT.  Tom, 14:19: being united "must not entail agree about
  everything; just capable of respecting one another's position on
  everything.  To respect entails being willing to collaborate on considering
  (not necessarily on acting)."  Ruled 14:44 and 15:08: this vocabulary is
  his own and lives here ("Stump may hold them, but I've not read enough to
  know that she does").  It was built first in Stump.thy as ST11 and ST12;
  ST12 is now LO15 below, and ST11 is bridge B26 in C2A2_Integration_Stump.thy.
  Ruled 14:44: "respects" stands for "capable of respecting", and a position
  is yes or no on a question.  The word "respects" is taken by Isabelle/HOL,
  so the constant is honors.  Tom's account of WHY union gives respect (on
  the emerging view whoever is united with God is God considering under a
  limited perspective, so respect follows from wholeness) is NOT built: it
  needs the identity claim that sits in C2A2_Nested_Observation as a
  hypothesis.

  FULL EXCHANGE.  Tom, 14:44, from his informed-desire paper (not read by
  Claude): "full exchange with respect to a question (in our case, as to
  rational preferability between traditions) is sufficient exchange so that
  no further exchange would change the outcome of the exchange.  That can
  never be known, but a candidate exchange can be put forward and thought to
  be full, thus far known."  15:08: "Full exchange is my own notion."  And:
  "I take the two accounts of fully informed to be the same, but I may be
  wrong, because I can't yet pin down why."

  Built for the one question he names, which of A and B is rationally
  preferable for a group G.  The outcome of an exchange at a time is G's
  current judgment there: for A, for B, or neither.  exchange_full G t A B:
  t is fully informed in the 12-09 sense (somebody in G is dually mature),
  and at every fully informed time on every course still open from t the
  outcome is the same as at t.  full_thus_far G s t A B is the candidate:
  informed at s, and no fully informed time from s up to t has changed the
  outcome.  It speaks of the actual past only (a single line, TI4).

  What the build shows about his "the same".  The 12-09 account had split
  his one notion in two.  informed gives the CONTENT of a full exchange;
  the wager's second clause gives its STABILITY.  The first theorem below
  says so exactly: an exchange that is full and has a verdict for A is the
  same thing as a fully informed time at which the wager for A is true.
  informed alone is not a full exchange (countermodel below), because
  maturity can be lost and members can convert.  One difference remains:
  a full exchange may have NO verdict (a stand-off that no further exchange
  would move); the wager does not cover that case.

  Limitations.  (a) Only the rational-preferability question is treated;
  lquestion, the type of things one can take a position on, is not yet
  connected to it.  (b) "Can never be known": the theory has no knowledge
  operator.  What is shown is that being full thus far does not give being
  full.  (c) Stump's ST10 keeps her plain disclosure (told); no link between
  that and exchange_full is asserted (Tom's option (a), 15:08).  (d) No link
  yet from will_consider to collaborates.  Definitions, and ONE axiom, LO15.\<close>

typedecl lquestion   \<comment> \<open>anything a person can take a position on\<close>

consts
  affirms       :: "time \<Rightarrow> person \<Rightarrow> lquestion \<Rightarrow> bool"            \<comment> \<open>at t, a's position on m is yes\<close>
  honors        :: "time \<Rightarrow> person \<Rightarrow> person \<Rightarrow> lquestion \<Rightarrow> bool"  \<comment> \<open>at t, a respects b's position on m\<close>
  will_consider :: "time \<Rightarrow> person \<Rightarrow> person \<Rightarrow> lquestion \<Rightarrow> bool"  \<comment> \<open>at t, a is willing to think m through together with b\<close>
  will_act      :: "time \<Rightarrow> person \<Rightarrow> person \<Rightarrow> lquestion \<Rightarrow> bool"  \<comment> \<open>at t, a is willing to act together with b on m\<close>

definition agree_on :: "time \<Rightarrow> person \<Rightarrow> person \<Rightarrow> lquestion \<Rightarrow> bool" where
  "agree_on t a b m \<equiv> (affirms t a m \<longleftrightarrow> affirms t b m)"

axiomatization where
  LO15: "honors t a b m \<longrightarrow> will_consider t a b m"
        \<comment> \<open>To respect is to be willing to consider together (Tom, 2026-12-18 14:19).  Was Stump ST12; moved here on his ruling.\<close>

lemma True nitpick[satisfy, user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, card lthing = 1, card lquestion = 1, expect = genuine] oops
lemma "\<exists>t a b m. a \<noteq> b \<and> honors t a b m \<and> honors t b a m \<and> \<not> agree_on t a b m"
  \<comment> \<open>respect without agreement: two who respect each other's position and differ\<close>
  nitpick[satisfy, user_axioms, card person = 2, card trad = 1, card doctrine = 1, card time = 1, card lthing = 1, card lquestion = 1, expect = genuine] oops
lemma "honors t a b m \<longrightarrow> will_act t a b m"   \<comment> \<open>respect is willingness to consider together, not yet to act together\<close>
  nitpick[user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, card lthing = 1, card lquestion = 1, expect = genuine] oops
lemma "will_consider t a b m \<longrightarrow> honors t a b m"   \<comment> \<open>willingness to consider together is not yet respect\<close>
  nitpick[user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, card lthing = 1, card lquestion = 1, expect = genuine] oops
lemma "honors t a b m \<longrightarrow> honors t b a m"   \<comment> \<open>respect need not be returned\<close>
  nitpick[user_axioms, card person = 2, card trad = 1, card doctrine = 1, card time = 1, card lthing = 1, card lquestion = 1, expect = genuine] oops

definition same_outcome :: "person set \<Rightarrow> time \<Rightarrow> time \<Rightarrow> trad \<Rightarrow> trad \<Rightarrow> bool" where
  \<comment> \<open>G's current judgment between A and B is the same at u as at t: for A, for B, or neither\<close>
  "same_outcome G t u A B \<equiv> (judges G u A B \<longleftrightarrow> judges G t A B) \<and> (judges G u B A \<longleftrightarrow> judges G t B A)"

definition exchange_full :: "person set \<Rightarrow> time \<Rightarrow> trad \<Rightarrow> trad \<Rightarrow> bool" where
  \<comment> \<open>at t, G's exchange on "A or B" is full: t is fully informed, and no further exchange, on any course still open, would change the outcome\<close>
  "exchange_full G t A B \<equiv> informed G t A B \<and> (\<forall>u. le t u \<and> informed G u A B \<longrightarrow> same_outcome G t u A B)"

definition full_thus_far :: "person set \<Rightarrow> time \<Rightarrow> time \<Rightarrow> trad \<Rightarrow> trad \<Rightarrow> bool" where
  \<comment> \<open>the candidate: the exchange at s has not been overturned by anything up to t ("thought to be full, thus far known")\<close>
  "full_thus_far G s t A B \<equiv> le s t \<and> informed G s A B \<and> (\<forall>u. le s u \<and> le u t \<and> informed G u A B \<longrightarrow> same_outcome G s u A B)"

theorem a_full_exchange_with_a_verdict_is_a_won_wager:
  \<comment> \<open>Tom's two accounts of "fully informed" meet here: full exchange with a verdict = informed now (content) and the wager true (stability)\<close>
  "exchange_full G t A B \<and> judges G t A B \<longleftrightarrow> informed G t A B \<and> better_us G t A B"
proof
  assume a: "exchange_full G t A B \<and> judges G t A B"
  hence "\<forall>u. le t u \<and> informed G u A B \<longrightarrow> judges G u A B"
    unfolding exchange_full_def same_outcome_def by blast
  moreover have "informed G t A B" using a unfolding exchange_full_def by blast
  ultimately show "informed G t A B \<and> better_us G t A B"
    unfolding better_us_def using TI1 by blast
next
  assume b: "informed G t A B \<and> better_us G t A B"
  hence all: "\<forall>u. le t u \<and> informed G u A B \<longrightarrow> judges G u A B"
    unfolding better_us_def by blast
  hence jt: "judges G t A B" using b TI1 by blast
  have "\<forall>u. le t u \<and> informed G u A B \<longrightarrow> same_outcome G t u A B"
    unfolding same_outcome_def using all jt judges_asym by blast
  thus "exchange_full G t A B \<and> judges G t A B"
    unfolding exchange_full_def using b jt by blast
qed

theorem a_full_exchange_stays_full:
  \<comment> \<open>"no further exchange would change the outcome": so it is still full at every later fully informed time\<close>
  "exchange_full G t A B \<and> le t u \<and> informed G u A B \<longrightarrow> exchange_full G u A B"
proof (intro impI)
  assume a: "exchange_full G t A B \<and> le t u \<and> informed G u A B"
  have "\<forall>v. le u v \<and> informed G v A B \<longrightarrow> same_outcome G u v A B"
  proof (intro allI impI)
    fix v assume v: "le u v \<and> informed G v A B"
    hence "le t v" using a TI2 by blast
    hence "same_outcome G t v A B" using a v unfolding exchange_full_def by blast
    moreover have "same_outcome G t u A B" using a unfolding exchange_full_def by blast
    ultimately show "same_outcome G u v A B" unfolding same_outcome_def by blast
  qed
  thus "exchange_full G u A B" using a unfolding exchange_full_def by blast
qed

theorem what_is_full_is_full_thus_far: "exchange_full G s A B \<and> le s t \<longrightarrow> full_thus_far G s t A B"
  unfolding exchange_full_def full_thus_far_def by blast

theorem a_later_contrary_judgment_shows_it_was_not_full:
  \<comment> \<open>how a candidate is refuted\<close>
  "judges G t A B \<and> le t u \<and> judges G u B A \<longrightarrow> \<not> exchange_full G t A B"
  by (metis exchange_full_def same_outcome_def judges_asym judges_def informed_sym)

lemma "\<exists>G t A B. exchange_full G t A B \<and> judges G t A B"   \<comment> \<open>a full exchange with a verdict is possible; the present may be one, and nothing in the theory says so\<close>
  nitpick[satisfy, user_axioms, card person = 1, card trad = 2, card doctrine = 1, card time = 1, card lthing = 1, card lquestion = 1, expect = genuine] oops
lemma "\<exists>G t A B. exchange_full G t A B \<and> \<not> judges G t A B \<and> \<not> judges G t B A"
  \<comment> \<open>a full exchange with NO verdict is possible too: a stand-off that nothing further would move.  The wager does not cover this case\<close>
  nitpick[satisfy, user_axioms, card person = 1, card trad = 2, card doctrine = 1, card time = 1, card lthing = 1, card lquestion = 1, expect = genuine] oops
lemma "full_thus_far G s t A B \<longrightarrow> exchange_full G s A B"
  \<comment> \<open>"that can never be known": unrefuted so far is not yet full\<close>
  nitpick[user_axioms, card person = 1, card trad = 2, card doctrine = 1, card time = 2, card lthing = 1, card lquestion = 1, expect = genuine] oops
lemma "informed G t A B \<longrightarrow> exchange_full G t A B"
  \<comment> \<open>dual maturity alone is the content of a full exchange, not its stability\<close>
  nitpick[user_axioms, card person = 1, card trad = 2, card doctrine = 1, card time = 2, card lthing = 1, card lquestion = 1, expect = genuine] oops

section \<open>The five outcomes of a meeting, tester by tester (Tom, 2026-12-18 15:57)\<close>

text \<open>Step 17 of the inter-tradition dialogue algorithm sorts an interaction
  into exactly one of five types: intractable disagreement, conversion,
  complementary, transformative, incomplete (definitions in
  wiki/intertradition-readout.html, from the Four Models paper).  Tom, 15:57:
  "yes, add those 5", and: "these outcomes may be mutually exclusive for any
  individual, but not across multiple evidentiary testers."  So a bin
  belongs to ONE tester, and a meeting with several testers has a profile of
  bins, which may be mixed (his example: "a transformation into some new T
  for some, and a dissolved old T for others").

  A tester here is a mature member p of A facing B.  Each bin is read from
  A's side, as put_to_test is.  The same person is also a tester of B facing
  A, and may sit in a different bin there (first theorem after the two on
  exactly one bin).

    incomplete      p has not reached maturity in B: the meeting is not yet
                    thorough.
    intractable     p is dually mature and still prefers A: fully informed,
                    his disagreement with B stands.
    conversion      p is dually mature and prefers B.
    transformative  p is dually mature, prefers neither, and prefers to both
                    some third tradition that continues both.
    complementary   p is dually mature, prefers neither, and there is no such
                    third.

  Limitations.  (a) complementary is the remainder: "none of the other four".
  Nothing positive says the two ways "both seem true"; a tester drawn to an
  unrelated third tradition falls here too (check below).  (b) continues has
  no axiom: what makes a new tradition "just as much a continuation from one
  rival tradition as the other" is not stated.  (c) "Intractable", read per
  tester, is standing firm when fully informed; the readout's sense (no agreed
  resolution between the sides) appears at the level of the profile, as
  testers in opposite bins, which is split.  (d) same_outcome, and so
  exchange_full, still compare verdicts only, not profiles.  Definitions
  only; NO axiom.\<close>

consts
  continues :: "trad \<Rightarrow> trad \<Rightarrow> bool"   \<comment> \<open>continues C A: C carries A's inquiry forward\<close>

definition new_from_both :: "time \<Rightarrow> person \<Rightarrow> trad \<Rightarrow> trad \<Rightarrow> trad \<Rightarrow> bool" where
  \<comment> \<open>at t, p prefers to both A and B a third tradition C that continues each of them\<close>
  "new_from_both t p C A B \<equiv> C \<noteq> A \<and> C \<noteq> B \<and> continues C A \<and> continues C B \<and> prefers t p C A \<and> prefers t p C B"

definition bin_incomplete :: "time \<Rightarrow> person \<Rightarrow> trad \<Rightarrow> trad \<Rightarrow> bool" where
  "bin_incomplete t p A B \<equiv> mature t p A \<and> \<not> mature t p B"

definition bin_intractable :: "time \<Rightarrow> person \<Rightarrow> trad \<Rightarrow> trad \<Rightarrow> bool" where
  "bin_intractable t p A B \<equiv> dual t p A B \<and> prefers t p A B"

definition bin_conversion :: "time \<Rightarrow> person \<Rightarrow> trad \<Rightarrow> trad \<Rightarrow> bool" where
  "bin_conversion t p A B \<equiv> dual t p A B \<and> prefers t p B A"

definition bin_transformative :: "time \<Rightarrow> person \<Rightarrow> trad \<Rightarrow> trad \<Rightarrow> bool" where
  "bin_transformative t p A B \<equiv> dual t p A B \<and> \<not> prefers t p A B \<and> \<not> prefers t p B A \<and> (\<exists>C. new_from_both t p C A B)"

definition bin_complementary :: "time \<Rightarrow> person \<Rightarrow> trad \<Rightarrow> trad \<Rightarrow> bool" where
  "bin_complementary t p A B \<equiv> dual t p A B \<and> \<not> prefers t p A B \<and> \<not> prefers t p B A \<and> \<not> (\<exists>C. new_from_both t p C A B)"

theorem every_tester_is_in_a_bin:
  "mature t p A \<and> A \<noteq> B \<longrightarrow>
     bin_incomplete t p A B \<or> bin_intractable t p A B \<or> bin_conversion t p A B \<or> bin_transformative t p A B \<or> bin_complementary t p A B"
  unfolding bin_incomplete_def bin_intractable_def bin_conversion_def bin_transformative_def bin_complementary_def dual_def by blast

theorem no_tester_is_in_two_bins:  \<comment> \<open>"mutually exclusive for any individual"\<close>
  "\<not> (bin_incomplete t p A B \<and> (bin_intractable t p A B \<or> bin_conversion t p A B \<or> bin_transformative t p A B \<or> bin_complementary t p A B))
   \<and> \<not> (bin_intractable t p A B \<and> (bin_conversion t p A B \<or> bin_transformative t p A B \<or> bin_complementary t p A B))
   \<and> \<not> (bin_conversion t p A B \<and> (bin_transformative t p A B \<or> bin_complementary t p A B))
   \<and> \<not> (bin_transformative t p A B \<and> bin_complementary t p A B)"
  unfolding bin_incomplete_def bin_intractable_def bin_conversion_def bin_transformative_def bin_complementary_def dual_def using LO1 by blast

theorem conversion_seen_from_one_side_is_standing_firm_seen_from_the_other:
  "bin_conversion t p A B \<longleftrightarrow> bin_intractable t p B A"
  unfolding bin_conversion_def bin_intractable_def using dual_sym by blast

theorem a_judgment_is_every_tester_in_one_bin:
  "judges G t A B \<longleftrightarrow> informed G t A B \<and> (\<forall>p\<in>G. dual t p A B \<longrightarrow> bin_intractable t p A B)"
  unfolding judges_def bin_intractable_def by blast

theorem a_split_is_two_testers_in_opposite_bins:  \<comment> \<open>the readout's "intractable disagreement", as a profile\<close>
  "split G t A B \<longleftrightarrow> (\<exists>p\<in>G. \<exists>q\<in>G. bin_intractable t p A B \<and> bin_conversion t q A B)"
  unfolding split_def bin_intractable_def bin_conversion_def by blast

theorem a_mixed_profile_has_no_verdict:
  \<comment> \<open>Tom's complex outcome: one tester stands with A, another prefers neither; then G judges for neither side\<close>
  "p \<in> G \<and> q \<in> G \<and> bin_intractable t p A B \<and> (bin_transformative t q A B \<or> bin_complementary t q A B) \<longrightarrow>
     \<not> judges G t A B \<and> \<not> judges G t B A"
  unfolding judges_def bin_intractable_def bin_transformative_def bin_complementary_def using LO1 dual_sym by blast

lemma "\<exists>t p A B. bin_transformative t p A B"   \<comment> \<open>a transformative outcome is possible; it needs a third tradition\<close>
  nitpick[satisfy, user_axioms, card person = 1, card trad = 3, card doctrine = 1, card time = 1, card lthing = 1, card lquestion = 1, expect = genuine] oops
lemma "\<exists>G t p q A B. p \<in> G \<and> q \<in> G \<and> bin_intractable t p A B \<and> bin_transformative t q A B \<and> \<not> split G t A B"
  \<comment> \<open>the complex outcome is possible, and it is not a split: no verdict without opposite sides\<close>
  nitpick[satisfy, user_axioms, box = false, card person = 2, card trad = 3, card doctrine = 1, card time = 1, card lthing = 1, card lquestion = 1, expect = genuine] oops
lemma "dual t p A B \<and> \<not> prefers t p A B \<and> \<not> prefers t p B A \<longrightarrow> bin_transformative t p A B"
  \<comment> \<open>"prefers neither" does not by itself show transformation\<close>
  nitpick[user_axioms, card person = 1, card trad = 2, card doctrine = 1, card time = 1, card lthing = 1, card lquestion = 1, expect = genuine] oops
lemma "bin_complementary t p A B \<longrightarrow> \<not> (\<exists>D. prefers t p D A \<and> prefers t p D B)"
  \<comment> \<open>limitation (a): a tester drawn to an unrelated third tradition is binned complementary\<close>
  nitpick[user_axioms, card person = 1, card trad = 3, card doctrine = 1, card time = 1, card lthing = 1, card lquestion = 1, expect = genuine] oops

section \<open>Founding, and recognizing maturity (Tom, 2026-12-18 16:32)\<close>

text \<open>FOUNDING.  Tom, 16:32: "A single individual founds a tradition only
  when a 2nd person is shown to be able to enter it fully.  Otherwise, there
  is only a potential tradition with ... a leading adherent.  It takes 2 to
  tango.  But the 2nd person in is a cofounder: prior to that, there is no
  repeatable way of thought and practice in evidence.  Seem right?"  The
  phrase he asks for is foremost ("most advanced thus far", 12-10).

  Built as a HYPOTHESIS, never_mature_alone, NOT an axiom: nobody is a mature
  member of A unless, by then, somebody else has been one.  Claude's reading
  of "shown": at that time or EARLIER, so a second who has since died or left
  still counts (the stairway case of 15:08 needs this).  Under it the first
  mature members of a tradition arrive together (founders_come_in_pairs), and
  a lone leader whom nobody has ever joined is not yet mature.  Asserting it
  would touch every check in every importing theory that has one person
  dually mature; that is a build for a fresh session, on his word.

  RECOGNIZING MATURITY.  Ruled 16:32, per Claude's recommendation: one bare
  relation, accepts_mature, with NO axiom making it accurate.  It has to be
  fallible: the intruder of 12-16 is someone accepted as mature who is not.
  It is not yet used; the interpreter test of 15:20 will use it.\<close>

consts
  accepts_mature :: "time \<Rightarrow> person \<Rightarrow> person \<Rightarrow> trad \<Rightarrow> bool"   \<comment> \<open>at t, p takes q to be a mature member of A\<close>

definition never_mature_alone :: bool where
  \<comment> \<open>HYPOTHESIS: maturity in A requires that somebody else has been mature in A, then or earlier\<close>
  "never_mature_alone \<equiv> \<forall>t p A. mature t p A \<longrightarrow> (\<exists>s q. le s t \<and> q \<noteq> p \<and> mature s q A)"

definition first_maturity :: "time \<Rightarrow> trad \<Rightarrow> bool" where
  \<comment> \<open>t is a first time at which anyone is a mature member of A\<close>
  "first_maturity t A \<equiv> (\<exists>p. mature t p A) \<and> (\<forall>s q. le s t \<and> s \<noteq> t \<longrightarrow> \<not> mature s q A)"

theorem founders_come_in_pairs:  \<comment> \<open>"the 2nd person in is a cofounder"\<close>
  "never_mature_alone \<and> first_maturity t A \<and> mature t p A \<longrightarrow> (\<exists>q. q \<noteq> p \<and> mature t q A)"
  unfolding never_mature_alone_def first_maturity_def by metis

theorem a_lone_leader_is_not_yet_mature:
  "never_mature_alone \<and> (\<forall>s q. le s t \<and> mature s q A \<longrightarrow> q = p) \<longrightarrow> \<not> mature t p A"
  unfolding never_mature_alone_def by blast

lemma "never_mature_alone \<and> (\<exists>t p A. mature t p A)"   \<comment> \<open>the hypothesis is consistent with there being mature members\<close>
  nitpick[satisfy, user_axioms, box = false, card person = 2, card trad = 1, card doctrine = 1, card time = 1, card lthing = 1, card lquestion = 1, expect = genuine] oops
lemma never_mature_alone   \<comment> \<open>... and it is not forced: as the axioms stand, one person can be mature alone\<close>
  nitpick[user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, card lthing = 1, card lquestion = 1, expect = genuine] oops
lemma "\<exists>t p A. never_mature_alone \<and> foremost t p A \<and> (\<forall>u q. \<not> mature u q A)"
  \<comment> \<open>a potential tradition: a leading adherent, and no mature member yet\<close>
  nitpick[satisfy, user_axioms, box = false, card person = 1, card trad = 1, card doctrine = 1, card time = 1, card lthing = 1, card lquestion = 1, expect = genuine] oops
lemma "\<exists>t p q A. accepts_mature t p q A \<and> \<not> mature t q A"   \<comment> \<open>acceptance can be mistaken: the intruder\<close>
  nitpick[satisfy, user_axioms, card person = 2, card trad = 1, card doctrine = 1, card time = 1, card lthing = 1, card lquestion = 1, expect = genuine] oops
lemma "mature t q A \<longrightarrow> accepts_mature t p q A"   \<comment> \<open>and a mature member can go unrecognized\<close>
  nitpick[user_axioms, card person = 2, card trad = 1, card doctrine = 1, card time = 1, card lthing = 1, card lquestion = 1, expect = genuine] oops

section \<open>Engagement, mutual collaboration, and health (Tom, 2026-12-18 15:12, 15:20; ruled 2026-12-19)\<close>

text \<open>THE DEAD.  Tom, 15:12: "members can be mature in a tradition while
  dead.  You can collaborate with them: in unity with them, you take their
  ends (knowable after their death) and advance them."  15:20: "One-way
  collab is enough to sustain, but not enough for health, which is being
  such as to be able to propagate itself through time."  Answering through
  artifacts counts as dialogue, so the dead are capable of dialogue (LO12
  needs no change).  Nothing here ties maturity to being alive.

  ENGAGEMENT.  engages t p q A: at t, p takes up q's ends in A and advances
  them.  One way: q need not do the same, and q may be dead.  Ruled 12-19
  (a): collaborates stays a primitive, and LO16 says that engaging another
  mature member of A, living or dead, gives collaborates.  So one-way
  collaboration sustains.  The converse is not asserted: collaborates may
  have other sources.

  HEALTH.  Ruled 12-19 (b): healthy = sustaining, plus at least one pair of
  living mature members who engage each other (mutual collaboration).
  Apprentices are left out for now (cf. 12-17: a tradition can die through
  bad relationships with its apprentices).

  QUESTIONS WITHIN A TRADITION.  Ruled 12-19 (c), option O2 plus will_act:
  one new bare primitive, concerns m A (m is a question within A's inquiry;
  no axiom), and LO17: engaging q, on a question within A, gives both
  willingness to consider it together (will_consider) and willingness to act
  together on it (will_act).  Respect (LO15) gives only will_consider; union
  (B26) gives respect on every question; engagement is narrower in scope
  (A's questions only) and wider in what it gives (acting too).

  THE INTERPRETER TEST.  Tom, 15:20: someone else "is accepted by the first
  interpreter of that dead person as mature in his/her tradition, and then
  disagrees about how the dead person would rule".  Built as: what A's mature
  members agree on (agreed_on) cannot be rejected by a mature member (LO7
  and LO14), so an accepted interpreter who rejects it shows the acceptance
  was mistaken.  Limitation: "how the dead would rule" is not modelled; the
  test speaks of rejecting what is agreed, not of a ruling on a new question.

  Ruled 12-19 (d): same_outcome still compares verdicts, not profiles.\<close>

consts
  alive_at :: "time \<Rightarrow> person \<Rightarrow> bool"                 \<comment> \<open>at t, p is alive.  NO axiom\<close>
  engages  :: "time \<Rightarrow> person \<Rightarrow> person \<Rightarrow> trad \<Rightarrow> bool"  \<comment> \<open>at t, p takes up q's ends in A and advances them; one way; q may be dead\<close>
  concerns :: "lquestion \<Rightarrow> trad \<Rightarrow> bool"              \<comment> \<open>m is a question within A's inquiry.  NO axiom\<close>

axiomatization where
  LO16: "True" and
        \<comment> \<open>one-way collaboration sustains: engaging another mature member of A, living or dead, is collaborating in A (Tom, 15:20; ruled 2026-12-19 (a))\<close>
  LO17: "engages t p q A \<and> concerns m A \<longrightarrow> will_consider t p q m \<and> will_act t p q m"
        \<comment> \<open>engaging q, on a question within A, gives willingness to consider it together and to act together on it (ruled 2026-12-19 (c))\<close>

definition collaborate_mutually :: "time \<Rightarrow> person \<Rightarrow> person \<Rightarrow> trad \<Rightarrow> bool" where
  \<comment> \<open>back and forth: two living persons each take up the other's ends in A\<close>
  "collaborate_mutually t p q A \<equiv> engages t p q A \<and> engages t q p A \<and> alive_at t p \<and> alive_at t q"

definition healthy :: "time \<Rightarrow> trad \<Rightarrow> bool" where
  \<comment> \<open>able to propagate itself: sustaining, and some pair of living mature members collaborate mutually (ruled 2026-12-19 (b))\<close>
  "healthy t A \<equiv> sustaining t A \<and> (\<exists>p q. p \<noteq> q \<and> mature t p A \<and> mature t q A \<and> collaborate_mutually t p q A)"

lemma  \<comment> \<open>one-way collaboration is enough to sustain\<close>
  "(\<forall>p. mature t p A \<longrightarrow> (\<exists>q. q \<noteq> p \<and> mature t q A \<and> engages t p q A)) \<longrightarrow> sustaining t A"
  nitpick[user_axioms, card person = 2, card trad = 1, card doctrine = 1, card time = 1, card lthing = 1, card lquestion = 1, expect = genuine] oops

theorem a_healthy_tradition_is_sustained: "healthy t A \<longrightarrow> sustaining t A"
  unfolding healthy_def by blast

theorem a_healthy_tradition_has_two_living_mature_members:
  "healthy t A \<longrightarrow> (\<exists>p q. p \<noteq> q \<and> mature t p A \<and> mature t q A \<and> alive_at t p \<and> alive_at t q)"
  unfolding healthy_def collaborate_mutually_def by blast

lemma
  "collaborate_mutually t p q A \<and> p \<noteq> q \<and> mature t p A \<and> mature t q A \<longrightarrow> collaborates t p A \<and> collaborates t q A"
  nitpick[user_axioms, card person = 2, card trad = 1, card doctrine = 1, card time = 1, card lthing = 1, card lquestion = 1, expect = genuine] oops

theorem engagement_gives_consideration_and_action_within_A:
  "engages t p q A \<and> concerns m A \<longrightarrow> will_consider t p q m \<and> will_act t p q m"
  using LO17 by blast

theorem the_mature_do_not_reject_what_is_agreed:
  "agreed_on t A x \<and> mature t r A \<longrightarrow> \<not> rejects t r x"
  unfolding agreed_on_def shared_by_def using LO7 LO14 by blast

theorem the_interpreter_test:  \<comment> \<open>an accepted interpreter who rejects what A's mature members agree on was wrongly accepted\<close>
  "agreed_on t A x \<and> accepts_mature t q r A \<and> rejects t r x \<longrightarrow> \<not> mature t r A"
  using the_mature_do_not_reject_what_is_agreed by blast

lemma "\<exists>t p q A m. collaborate_mutually t p q A \<and> concerns m A \<and> p \<noteq> q \<and> mature t p A \<and> mature t q A"
  nitpick[satisfy, user_axioms, box = false, card person = 2, card trad = 1, card doctrine = 1, card time = 1, card lthing = 1, card lquestion = 1, expect = genuine] oops
lemma "\<exists>t p A. mature t p A \<and> \<not> alive_at t p"   \<comment> \<open>a dead mature member\<close>
  nitpick[satisfy, user_axioms, box = false, card person = 1, card trad = 1, card doctrine = 1, card time = 1, card lthing = 1, card lquestion = 1, expect = genuine] oops
lemma "\<exists>t A p q. sustaining t A \<and> \<not> healthy t A \<and> mature t p A \<and> mature t q A \<and> p \<noteq> q \<and> \<not> alive_at t q \<and> engages t p q A"
  \<comment> \<open>one-way collaboration with the dead sustains without health\<close>
  nitpick[satisfy, user_axioms, box = false, card person = 2, card trad = 1, card doctrine = 1, card time = 1, card lthing = 1, card lquestion = 1, expect = genuine] oops
lemma "\<exists>t A. healthy t A"   \<comment> \<open>health is possible\<close>
  nitpick[satisfy, user_axioms, box = false, card person = 2, card trad = 1, card doctrine = 1, card time = 1, card lthing = 1, card lquestion = 1, expect = genuine] oops
lemma "engages t p q A \<longrightarrow> engages t q p A"   \<comment> \<open>engagement need not be returned\<close>
  nitpick[user_axioms, card person = 2, card trad = 1, card doctrine = 1, card time = 1, card lthing = 1, card lquestion = 1, expect = genuine] oops
lemma "collaborates t p A \<longrightarrow> (\<exists>q. engages t p q A)"   \<comment> \<open>collaborates may have other sources\<close>
  nitpick[user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, card lthing = 1, card lquestion = 1, expect = genuine] oops
lemma "engages t p q A \<longrightarrow> will_consider t p q m"   \<comment> \<open>no willingness given on questions outside A\<close>
  nitpick[user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, card lthing = 1, card lquestion = 1, expect = genuine] oops
lemma "will_consider t p q m \<and> will_act t p q m \<longrightarrow> engages t p q A"   \<comment> \<open>willingness is not yet engagement\<close>
  nitpick[user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, card lthing = 1, card lquestion = 1, expect = genuine] oops
lemma "sustaining t A \<longrightarrow> healthy t A"   \<comment> \<open>sustaining is not yet healthy\<close>
  nitpick[user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, card lthing = 1, card lquestion = 1, expect = genuine] oops

end
