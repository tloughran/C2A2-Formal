theory C2A2_Integration_Stump
  imports Stump Loughran
begin

text \<open>C2A2 v0.3 -- Stump joined to Loughran.  DRAFT by Claude, 2026-12-10.
  Bridges are hypotheses, stated as axioms.  Source for the link: Tom's
  "Christian Theological and Humanitarian Foundations of BOSCO-Uganda": a
  community is a network of persons united in love, and that network is itself
  personal.  So a tradition is treated as something one can be close to (ts).

  Stump's theory is now dated, so the bridges go time for time (st).
  B9  (Tom: true)  mature membership is closeness to the tradition.
  B11 Loughran's wholeheartedness IS Stump's, time for time.  This replaces
      the withdrawn B10.
  B12 (Tom: fear does further work)  a fearful person is close to no one.
      The direction is Claude's reading: fear stops the fearful from drawing
      close.  ST2 already stops others from being close to the divided.
  B13 the match between the two kinds of time keeps their order.\<close>

consts
  ps :: "person \<Rightarrow> sp"
  ts :: "trad \<Rightarrow> sp"
  st :: "time \<Rightarrow> stime"

axiomatization where
  B9:  "mature t p A \<longrightarrow> close (st t) (ps p) (ts A)" and
  B11: "whole t p \<longleftrightarrow> integrated (st t) (ps p)" and
  B12: "fearful t p \<longrightarrow> \<not> close (st t) (ps p) b" and
  B13: "le t u \<longrightarrow> sle (st t) (st u)"

section \<open>Joint consistency\<close>

lemma "\<exists>t p A B. dual t p A B \<and> prefers t p A B"
  nitpick[satisfy, user_axioms, card person = 1, card trad = 2, card doctrine = 1, card time = 1, card sp = 1, card ill = 1, card stime = 1, expect = genuine] oops
lemma "\<exists>t u p A. le t u \<and> \<not> integrated (st t) (ps p) \<and> fearful t p \<and> mature u p A"
  \<comment> \<open>Augustine, in the joint theory: divided and fearful, then later a mature member\<close>
  nitpick[satisfy, user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 2, card sp = 2, card ill = 1, card stime = 2, expect = genuine] oops

section \<open>What the integration yields\<close>

theorem maturity_is_second_personal:
  "mature t p A \<longrightarrow> knows2 (st t) (ps p) (ts A)"
  using B9 ST1 by blast

theorem no_maturity_in_a_divided_tradition:
  "mature t p A \<longrightarrow> integrated (st t) (ts A)"
  using B9 ST2 by blast

theorem the_fearful_are_not_mature: "fearful t p \<longrightarrow> \<not> mature t p A"
  using B9 B12 by blast

theorem the_divided_are_isolated:
  \<comment> \<open>WARNING, for Tom: strong.  A divided person is close to no one (fear, B12) and no one is close to her (ST2), God included.\<close>
  "\<not> whole t p \<longrightarrow> \<not> close (st t) (ps p) b \<and> \<not> close (st t) b (ps p)"
  using LO8 B11 B12 ST2 by blast

theorem the_divided_do_not_flourish: "\<not> whole t p \<longrightarrow> \<not> flourishes (st t) (ps p)"
  using B11 divided_cannot_flourish by blast

theorem wholehearted_love_of_God_casts_out_fear:
  \<comment> \<open>New with ST8 (2026-12-18), found when a check failed: whoever is whole and loves God is close to God (ST8), and the fearful are close to no one (B12).\<close>
  "whole t p \<and> loves (st t) (ps p) God \<longrightarrow> \<not> fearful t p"
  using B11 B12 ST8 unfolding united_def by blast

section \<open>What does NOT follow (nitpick must find a countermodel)\<close>

lemma "mature t p A \<longrightarrow> close (st t) (ts A) (ps p)"   \<comment> \<open>closeness to a tradition need not be returned: maturity is not yet union\<close>
  nitpick[user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, card sp = 2, card ill = 1, card stime = 1, expect = genuine] oops
lemma "mature t p A \<longrightarrow> flourishes (st t) (ps p)"   \<comment> \<open>mature membership is not union with God\<close>
  nitpick[user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, card sp = 2, card ill = 1, card stime = 1, expect = genuine] oops
lemma "whole t p \<longrightarrow> \<not> fearful t p"   \<comment> \<open>the wholehearted are not thereby shown to be fearless (2 Stump persons since ST8: a whole person who does not love God)\<close>
  nitpick[user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, card sp = 2, card ill = 1, card stime = 1, expect = genuine] oops

end
