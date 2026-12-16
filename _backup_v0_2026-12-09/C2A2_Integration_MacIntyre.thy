theory C2A2_Integration_MacIntyre
  imports MacIntyre C2A2_Integration
begin

text \<open>C2A2 v0 -- MacIntyre joined to Loughran (and, by import, to Levin).
  DRAFT by Claude, 2026-12-09.  Bridges are hypotheses.\<close>

consts
  tm :: "trad \<Rightarrow> mtrad"
  pm :: "person \<Rightarrow> mperson"

axiomatization where
  B2: "mature p A \<longleftrightarrow> fluent (pm p) (tm A)" and
      \<comment> \<open>Bridge: mature membership is second-first-language fluency.\<close>
  B3: "dual p A B \<and> superior (tm B) (tm A) \<and> \<not> superior (tm A) (tm B) \<longrightarrow> prefers p B A"
      \<comment> \<open>Bridge: where superiority runs one way, the dually mature prefer the superior tradition.\<close>

section \<open>Joint consistency of all three thinkers and all bridges\<close>

lemma "\<exists>p A B. dual p A B \<and> superior (tm B) (tm A) \<and> \<not> superior (tm A) (tm B)"
      \<comment> \<open>Scope given explicitly: with eight types Nitpick's own scope search does not terminate in useful time, and oversized scopes yield only "potentially spurious" results.\<close>
  nitpick[satisfy, user_axioms, card person = 1, card trad = 2, card doctrine = 1, card ag = 2, card goal = 2, card mtrad = 2, card mperson = 1, card problem = 1, expect = genuine] oops

section \<open>What the integration yields\<close>

theorem dually_mature_acknowledge:
  "dual p A B \<and> superior (tm B) (tm A) \<longrightarrow> acknowledges (pm p) (tm B) (tm A)"
  unfolding dual_def using B2 MA3 by blast

theorem superiority_settles:  \<comment> \<open>one-way superiority gives Loughran's verdict and convergence\<close>
  assumes "superior (tm B) (tm A)" and "\<not> superior (tm A) (tm B)" and "dual p A B"
  shows "better B A \<and> converge A B"
proof -
  have all: "\<forall>q. dual q A B \<longrightarrow> prefers q B A" using assms B3 by blast
  have sym: "\<forall>q. dual q B A \<longleftrightarrow> dual q A B" unfolding dual_def by auto
  show ?thesis unfolding better_def converge_def using all sym assms(3) LO1 by metis
qed

theorem split_excludes_one_way_superiority:
  "split A B \<longrightarrow> \<not> (superior (tm B) (tm A) \<and> \<not> superior (tm A) (tm B))"
  unfolding split_def using B3 LO1 by blast

section \<open>What does not follow\<close>

lemma "better B A \<longrightarrow> superior (tm B) (tm A)"
  \<comment> \<open>informed preference can outrun MacIntyre's crisis criterion\<close>
      nitpick[user_axioms, card person = 1, card trad = 2, card doctrine = 1, card ag = 2, card goal = 2, card mtrad = 2, card mperson = 1, card problem = 1, expect = genuine] oops

end
