theory C2A2_Loughran_Rulings_1223
  imports Loughran
begin

text \<open>C2A2 -- Tom's rulings 45 to 48 of 2026-12-23, against Loughran.thy.
  Drafted by Claude.  Checked in Isabelle, 2026-12-23.  No axiom here, and
  Loughran.thy is unchanged.

  45 (holds up): it must hold after full exchange as well, and not just today.  No
  change needed: holds_up already asks both, shared now, and real_against
  every rival at every fully informed time on every open course.
  46 (full exchange): afterwards, the informed judge the two traditions the same
  way from then on; other things may still change.  No change needed:
  exchange_full already says exactly that (same_outcome).
  47 (the bins): changes bin_complementary, below.
  48 (never mature alone): agreed without exception.
  never_mature_alone would become an axiom; it is not one yet.  Two things to
  know first.  founders_come_in_pairs (proved) then gives a first discloser a
  companion.  And maturity here is always at a time, so a discloser outside
  time cannot be described yet.\<close>

consts
  common_appeal :: "trad \<Rightarrow> trad \<Rightarrow> bool"   \<comment> \<open>something draws people to both A and B; their ends may differ\<close>

definition both_survive :: "trad \<Rightarrow> trad \<Rightarrow> bool" where
  \<comment> \<open>nobody fully formed in both, at any time, prefers either to the other\<close>
  "both_survive A B \<equiv> \<forall>t p. dual t p A B \<longrightarrow> \<not> prefers t p A B \<and> \<not> prefers t p B A"

definition complementary_1223 :: "time \<Rightarrow> person \<Rightarrow> trad \<Rightarrow> trad \<Rightarrow> bool" where
  \<comment> \<open>ruling 47: two crafts with something that draws people to both, neither of which gives way, held together by one person\<close>
  "complementary_1223 t p A B \<equiv> dual t p A B \<and> common_appeal A B \<and> both_survive A B"

lemma "\<exists>t p A B. never_mature_alone \<and> rival A B \<and> complementary_1223 t p A B"
  \<comment> \<open>L1: one person fully trained in two different crafts is possible, with ruling 48 in force\<close>
  nitpick[satisfy, user_axioms, card time = 1, card person = 2, card trad = 2, expect = genuine] oops

theorem complementary_prefers_neither:   \<comment> \<open>L2\<close>
  "complementary_1223 t p A B \<longrightarrow> \<not> bin_incomplete t p A B \<and> \<not> bin_intractable t p A B \<and> \<not> bin_conversion t p A B"
  unfolding complementary_1223_def both_survive_def bin_incomplete_def bin_intractable_def bin_conversion_def dual_def by meson

lemma "mature t p A \<and> A \<noteq> B \<longrightarrow> bin_incomplete t p A B \<or> bin_intractable t p A B \<or> bin_conversion t p A B \<or> bin_transformative t p A B \<or> complementary_1223 t p A B"
  \<comment> \<open>L3: the five no longer cover every tester.  Someone mature in both, who prefers neither and has no new tradition to offer, need not be looking at complementary crafts\<close>
  nitpick[user_axioms, card time = 1, card person = 1, card trad = 2, expect = genuine] oops

lemma "\<exists>t p A B. bin_transformative t p A B \<and> complementary_1223 t p A B"
  \<comment> \<open>L4: and two can now overlap: both survive, and a third that continues both is preferred\<close>
  nitpick[satisfy, user_axioms, card time = 1, card person = 1, card trad = 3, expect = genuine] oops

end
