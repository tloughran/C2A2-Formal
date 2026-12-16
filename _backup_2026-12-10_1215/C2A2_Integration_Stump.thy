theory C2A2_Integration_Stump
  imports Stump Loughran
begin

text \<open>C2A2 v0.2 -- Stump joined to Loughran.  DRAFT by Claude, 2026-12-10.
  Bridges are hypotheses, stated as axioms.  Tom ruled on 2026-12-10 that both
  are true: (a) mature membership is closeness to the tradition; (b) a dually
  mature person's preference requires wholeheartedness.  He pointed to his
  "Christian Theological and Humanitarian Foundations of BOSCO-Uganda" for the
  link: a community is a network of persons united in love, and that network
  is itself personal.  So a tradition is treated here as something one can be
  close to (ts).

  REVISED 2026-12-10, after Tom's further ruling that wholeheartedness is a
  mark of maturity.  That is now Loughran's own axiom LO7, dated.  It replaces
  the earlier bridge B10 (a dually mature preference requires wholeheartedness),
  which LO7 makes redundant on Loughran's side.  B10 is withdrawn, not kept,
  because Stump's theory has no time: tying Loughran's dated "whole" to her
  undated "integrated" would make Augustine wholehearted before the garden.
  Dating Stump's theory is the open step.\<close>

consts
  ps :: "person \<Rightarrow> sp"   \<comment> \<open>a Loughran person, as a Stump person\<close>
  ts :: "trad \<Rightarrow> sp"     \<comment> \<open>a tradition, as something personal that one can be close to\<close>

axiomatization where
  B9:  "mature t p A \<longrightarrow> close (ps p) (ts A)"
       \<comment> \<open>Bridge (a): mature membership is closeness to the tradition.\<close>

section \<open>Joint consistency\<close>

lemma "\<exists>t p A B. dual t p A B \<and> prefers t p A B"
  nitpick[satisfy, user_axioms, card person = 1, card trad = 2, card doctrine = 1, card time = 1, card sp = 1, card ill = 1, expect = genuine] oops

section \<open>What the integration yields\<close>

theorem maturity_is_second_personal:
  \<comment> \<open>a mature member knows the tradition as a "you", not only facts about it\<close>
  "mature t p A \<longrightarrow> knows2 (ps p) (ts A)"
  using B9 ST1 by blast

theorem no_maturity_in_a_divided_tradition:
  \<comment> \<open>from B9 and the sharper ST2: a tradition divided against itself has no mature members\<close>
  "mature t p A \<longrightarrow> integrated (ts A)"
  using B9 ST2 by blast

section \<open>What does NOT follow (nitpick must find a countermodel)\<close>

lemma "whole t p \<longrightarrow> integrated (ps p)"   \<comment> \<open>the missing link: Loughran's dated wholeheartedness is not yet tied to Stump's undated one\<close>
  nitpick[user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, card sp = 1, card ill = 1, expect = genuine] oops
lemma "mature t p A \<longrightarrow> close (ts A) (ps p)"   \<comment> \<open>closeness to a tradition need not be returned: maturity is not yet union\<close>
  nitpick[user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, card sp = 2, card ill = 1, expect = genuine] oops
lemma "mature t p A \<longrightarrow> flourishes (ps p)"   \<comment> \<open>mature membership is not union with God\<close>
  nitpick[user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, card sp = 2, card ill = 1, expect = genuine] oops

end
