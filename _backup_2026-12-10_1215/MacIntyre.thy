theory MacIntyre
  imports Main
begin

text \<open>C2A2 v0.1 -- Alasdair MacIntyre: rational superiority between traditions.
  DRAFT by Claude, 2026-12-09.  Sources: "Epistemological Crises, Dramatic
  Narrative and the Philosophy of Science" (1977); Whose Justice? Which
  Rationality? (1988), ch. 18.  My reading, for Tom to correct.

  v0.1 change: problems, solutions, explanations and therefore superiority are
  indexed by a time (mtime).  Claude's choice, made so that bridge B3 can carry
  the temporal distinction Tom asked for on 2026-12-09.  v0.2: stages are ordered (mle), and fluency is indexed by stage, because Loughran maturity now is.\<close>

typedecl mtrad
typedecl mperson
typedecl problem
typedecl mtime   \<comment> \<open>stages of inquiry, ordered by mle\<close>

consts
  mle      :: "mtime \<Rightarrow> mtime \<Rightarrow> bool"   \<comment> \<open>mle s r: r is s itself, or a later stage\<close>
  faces    :: "mtime \<Rightarrow> mtrad \<Rightarrow> problem \<Rightarrow> bool"   \<comment> \<open>at s, x is a problem for A by A's own standards\<close>
  solves   :: "mtime \<Rightarrow> mtrad \<Rightarrow> problem \<Rightarrow> bool"   \<comment> \<open>at s, A's resources resolve x\<close>
  explains :: "mtime \<Rightarrow> mtrad \<Rightarrow> mtrad \<Rightarrow> problem \<Rightarrow> bool"
              \<comment> \<open>at s, B explains, in terms A's adherents can recognize, why A could not solve x\<close>
  fluent   :: "mtime \<Rightarrow> mperson \<Rightarrow> mtrad \<Rightarrow> bool"   \<comment> \<open>at s, p has A as a first, or second first, language\<close>
  acknowledges :: "mtime \<Rightarrow> mperson \<Rightarrow> mtrad \<Rightarrow> mtrad \<Rightarrow> bool"
              \<comment> \<open>at s, p judges, with warrant, that B is rationally superior to A\<close>

definition crisis :: "mtime \<Rightarrow> mtrad \<Rightarrow> bool" where
  "crisis s A \<equiv> \<exists>x. faces s A x \<and> \<not> solves s A x"

definition superior :: "mtime \<Rightarrow> mtrad \<Rightarrow> mtrad \<Rightarrow> bool" where
  "superior s B A \<equiv> A \<noteq> B \<and> (\<exists>x. explains s B A x)"

axiomatization where
  MT1: "mle s s" and
  MT2: "mle s r \<and> mle r w \<longrightarrow> mle s w" and
       \<comment> \<open>Stages of inquiry are ordered.\<close>
  MA1: "explains s B A x \<longrightarrow> faces s A x \<and> \<not> solves s A x \<and> solves s B x" and
       \<comment> \<open>To explain a rival's failure you must solve what it could not.\<close>
  MA2: "acknowledges s p B A \<longrightarrow> fluent s p A \<and> fluent s p B" and
       \<comment> \<open>No neutral standpoint: only those at home in both can judge.\<close>
  MA3: "fluent s p A \<and> fluent s p B \<and> superior s B A \<longrightarrow> acknowledges s p B A" and
       \<comment> \<open>Those at home in both are compelled, by A's own standards, to acknowledge it.\<close>
  MA4: "acknowledges s p B A \<longrightarrow> superior s B A"

section \<open>Consistency\<close>

lemma "\<exists>s A B. superior s B A"
  nitpick[satisfy, user_axioms, card mtrad = 2, card mperson = 1, card problem = 1, card mtime = 1, expect = genuine] oops

section \<open>What follows\<close>

theorem superiority_needs_crisis: "superior s B A \<longrightarrow> crisis s A"
  unfolding superior_def crisis_def using MA1 by blast

theorem monolinguals_cannot_judge: "\<not> fluent s p B \<longrightarrow> \<not> acknowledges s p B A"
  using MA2 by blast

theorem bilingual_judgment_tracks_superiority:
  "fluent s p A \<and> fluent s p B \<longrightarrow> (acknowledges s p B A \<longleftrightarrow> superior s B A)"
  using MA3 MA4 by blast

section \<open>What does not follow\<close>

lemma "\<exists>s A B. superior s B A \<and> superior s A B"  \<comment> \<open>the criterion alone permits mutual superiority\<close>
  nitpick[satisfy, user_axioms, card mtrad = 2, card mperson = 1, card problem = 2, card mtime = 1, expect = genuine] oops
lemma "crisis s A \<longrightarrow> (\<exists>B. superior s B A)"       \<comment> \<open>a crisis does not guarantee a rescuer\<close>
  nitpick[user_axioms, card mtrad = 1, card mperson = 1, card problem = 1, card mtime = 1, expect = genuine] oops
lemma "superior s B A \<and> mle s s' \<longrightarrow> superior s' B A"         \<comment> \<open>superiority at one stage does not persist of itself\<close>
  nitpick[user_axioms, card mtrad = 2, card mperson = 1, card problem = 1, card mtime = 2, expect = genuine] oops

end
