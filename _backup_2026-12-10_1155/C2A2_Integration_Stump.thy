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

  Limits.  Stump's theory has no time, so "integrated" is undated while
  Loughran's maturity and preference are dated.  B10 therefore says: whoever is
  dually mature and prefers, at any time, is wholehearted.  A dated account of
  wholeheartedness in the dually mature is still owed (Tom: "doable").\<close>

consts
  ps :: "person \<Rightarrow> sp"   \<comment> \<open>a Loughran person, as a Stump person\<close>
  ts :: "trad \<Rightarrow> sp"     \<comment> \<open>a tradition, as something personal that one can be close to\<close>

axiomatization where
  B9:  "mature t p A \<longrightarrow> close (ps p) (ts A)" and
       \<comment> \<open>Bridge (a): mature membership is closeness to the tradition.\<close>
  B10: "dual t p A B \<and> prefers t p A B \<longrightarrow> integrated (ps p)"
       \<comment> \<open>Bridge (b): an informed preference between two traditions requires wholeheartedness.\<close>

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

theorem divided_dual_has_no_preference:
  "dual t p A B \<and> \<not> integrated (ps p) \<longrightarrow> \<not> prefers t p A B \<and> \<not> prefers t p B A"
  using B10 dual_sym by blast

theorem judgment_needs_a_wholehearted_member:
  "judges G t A B \<longrightarrow> (\<exists>p\<in>G. dual t p A B \<and> integrated (ps p))"
  unfolding judges_def informed_def using B10 by blast

theorem one_divided_member_blocks_judgment:
  \<comment> \<open>WARNING, for Tom: as "judges" is defined, a divided dually mature member does not drop out of the count.  She blocks the judgment, and so defeats the wager on that course.\<close>
  "p \<in> G \<and> dual t p A B \<and> \<not> integrated (ps p) \<longrightarrow> \<not> judges G t A B \<and> \<not> better_us G t A B"
proof (intro impI)
  assume a: "p \<in> G \<and> dual t p A B \<and> \<not> integrated (ps p)"
  hence np: "\<not> prefers t p A B" using B10 by blast
  hence nj: "\<not> judges G t A B" unfolding judges_def using a by blast
  have "informed G t A B" unfolding informed_def using a by blast
  hence "better_us G t A B \<longrightarrow> judges G t A B" unfolding better_us_def using TI1 by blast
  thus "\<not> judges G t A B \<and> \<not> better_us G t A B" using nj by blast
qed

section \<open>What does NOT follow (nitpick must find a countermodel)\<close>

lemma "dual t p A B \<longrightarrow> integrated (ps p)"   \<comment> \<open>dual maturity does not of itself make a person wholehearted\<close>
  nitpick[user_axioms, card person = 1, card trad = 2, card doctrine = 1, card time = 1, card sp = 2, card ill = 1, expect = genuine] oops
lemma "mature t p A \<longrightarrow> close (ts A) (ps p)"   \<comment> \<open>closeness to a tradition need not be returned: maturity is not yet union\<close>
  nitpick[user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, card sp = 2, card ill = 1, expect = genuine] oops
lemma "mature t p A \<longrightarrow> flourishes (ps p)"   \<comment> \<open>mature membership is not union with God\<close>
  nitpick[user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, card sp = 2, card ill = 1, expect = genuine] oops

end
