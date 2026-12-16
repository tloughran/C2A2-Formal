theory C2A2_Integration_MacIntyre
  imports MacIntyre C2A2_Integration
begin

text \<open>C2A2 v0.2 -- MacIntyre joined to Loughran (and, by import, to Levin).
  DRAFT by Claude, 2026-12-09.  Bridges are hypotheses.  Tom ruled B2 and B3
  correct on 2026-12-09, with B3 carrying the same temporal distinction as LO4.

  v0.2: maturity is now as of a time, so B2 equates maturity at t with fluency
  at the matching stage; B7 makes the match between the two kinds of time keep
  their order (Tom, 2026-12-09: "per your rec").\<close>

consts
  tm :: "trad \<Rightarrow> mtrad"
  pm :: "person \<Rightarrow> mperson"
  tt :: "time \<Rightarrow> mtime"   \<comment> \<open>a Loughran time, seen as a MacIntyre stage of inquiry\<close>

axiomatization where
  B2: "mature t p A \<longleftrightarrow> fluent (tt t) (pm p) (tm A)" and
      \<comment> \<open>Bridge: mature membership is second-first-language fluency, time for stage.\<close>
  B3: "dual t p A B \<and> superior (tt t) (tm B) (tm A) \<and> \<not> superior (tt t) (tm A) (tm B) \<longrightarrow> prefers t p B A" and
      \<comment> \<open>Bridge, at a time: while superiority runs one way, the dually mature prefer the superior tradition.  Either condition may change.\<close>
  B7: "le t u \<longrightarrow> mle (tt t) (tt u)"
      \<comment> \<open>Bridge: later in Loughran time is later, or the same, in MacIntyre's stages.\<close>

section \<open>Joint consistency of all three thinkers and all bridges\<close>

lemma "\<exists>t p A B. dual t p A B \<and> superior (tt t) (tm B) (tm A) \<and> \<not> superior (tt t) (tm A) (tm B)"
      \<comment> \<open>Scope given explicitly: Nitpick's own scope search does not terminate in useful time with this many types, and oversized scopes yield only "potentially spurious" results.\<close>
  nitpick[satisfy, user_axioms, card person = 1, card trad = 2, card doctrine = 1, card time = 1, card ag = 2, card goal = 2, card mtrad = 2, card mperson = 1, card problem = 1, card mtime = 1, expect = genuine] oops

section \<open>What the integration yields\<close>

theorem dually_mature_acknowledge:
  "dual t p A B \<and> superior (tt t) (tm B) (tm A) \<longrightarrow> acknowledges (tt t) (pm p) (tm B) (tm A)"
  unfolding dual_def using B2 MA3 by blast

theorem fluency_needs_wholeheartedness:
  \<comment> \<open>second-first-language competence is not available to a divided heart (LO7 with B2)\<close>
  "fluent (tt t) (pm p) (tm A) \<longrightarrow> whole t p"
  using B2 LO7 by blast

theorem superiority_settles:  \<comment> \<open>at t, one-way superiority gives the group's current judgment and its convergence\<close>
  assumes "superior (tt t) (tm B) (tm A)" and "\<not> superior (tt t) (tm A) (tm B)"
      and "p \<in> G" and "dual t p A B"
  shows "judges G t B A \<and> converge G t A B"
proof -
  have all: "\<forall>q. dual t q A B \<longrightarrow> prefers t q B A" using assms B3 by blast
  have none: "\<forall>q. dual t q A B \<longrightarrow> \<not> prefers t q A B" using all LO1 by blast
  show ?thesis unfolding judges_def informed_def converge_def using all none dual_sym assms(3,4) by blast
qed

theorem lasting_superiority_wins_the_wager:
  \<comment> \<open>if superiority runs one way at every time on every course open from t, and the group can become informed, the wager at t is true\<close>
  assumes "\<forall>u. le t u \<longrightarrow> superior (tt u) (tm B) (tm A) \<and> \<not> superior (tt u) (tm A) (tm B)"
      and "\<exists>u. le t u \<and> informed G u B A"
  shows "better_us G t B A"
proof -
  have "\<forall>u. le t u \<and> informed G u B A \<longrightarrow> judges G u B A"
    unfolding judges_def informed_def using assms(1) B3 dual_sym by blast
  thus ?thesis unfolding better_us_def using assms(2) by blast
qed

theorem split_excludes_one_way_superiority:
  "split G t A B \<longrightarrow> \<not> (superior (tt t) (tm B) (tm A) \<and> \<not> superior (tt t) (tm A) (tm B))"
  unfolding split_def using B3 LO1 by blast

section \<open>What does not follow\<close>

lemma "judges G t B A \<longrightarrow> superior (tt t) (tm B) (tm A)"
  \<comment> \<open>informed preference can outrun MacIntyre's crisis criterion\<close>
      nitpick[user_axioms, card person = 1, card trad = 2, card doctrine = 1, card time = 1, card ag = 2, card goal = 2, card mtrad = 2, card mperson = 1, card problem = 1, card mtime = 1, expect = genuine] oops

end
