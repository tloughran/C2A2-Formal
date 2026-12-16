theory C2A2_Integration
  imports Levin Loughran
begin

text \<open>C2A2 v0.2 -- an integration of Levin and Loughran, tried for size.
  DRAFT by Claude, 2026-12-09.  The bridge is a hypothesis, stated as an axiom
  so that everything resting on it is visible.\<close>

consts
  pa :: "person \<Rightarrow> ag"  \<comment> \<open>a person, seen as a Levin agent\<close>
  ta :: "trad \<Rightarrow> ag"    \<comment> \<open>a tradition, seen as a Levin collective\<close>

axiomatization where
  B1: "mature t p A \<longrightarrow> joined (pa p) (ta A)"
      \<comment> \<open>Bridge: mature membership is coupling into the tradition.\<close>

section \<open>Joint consistency\<close>

lemma "\<exists>t p A B. dual t p A B \<and> rival A B"
  nitpick[satisfy, user_axioms, card person = 1, card trad = 2, card doctrine = 1, card time = 1, card ag = 2, card goal = 1, expect = genuine] oops

section \<open>What the integration yields\<close>

theorem good_beyond_the_member:
  \<comment> \<open>Tom's premise that the good outstrips any individual, derived from Levin plus B1\<close>
  "mature t p A \<longrightarrow> (\<exists>g. pursues (ta A) g \<and> serves (pa p) g \<and> \<not> within g (pa p))"
  by (metis B1 LV4 LV4a LV5 collective_def)

theorem dual_member_serves_both:
  "dual t p A B \<longrightarrow> (\<exists>g h. pursues (ta A) g \<and> pursues (ta B) h \<and> serves (pa p) g \<and> serves (pa p) h
                      \<and> \<not> within g (pa p) \<and> \<not> within h (pa p))"
  unfolding dual_def by (metis B1 LV4 LV4a LV5 collective_def)

section \<open>Left open by the joint theory (satisfiable, and refutable)\<close>

lemma "\<exists>A h. joined (ta A) h"  \<comment> \<open>a tradition coupled into something larger: the trace from outside\<close>
  nitpick[satisfy, user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, card ag = 2, card goal = 1, expect = genuine] oops
lemma "\<exists>A h. joined (ta A) h"
  nitpick[user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, card ag = 1, card goal = 1, expect = genuine] oops

lemma "\<exists>A q. ta A = pa q"     \<comment> \<open>the community is itself a person\<close>
  nitpick[satisfy, user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, card ag = 1, card goal = 1, expect = genuine] oops
lemma "\<exists>A q. ta A = pa q"
  nitpick[user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, card ag = 2, card goal = 1, expect = genuine] oops

end
