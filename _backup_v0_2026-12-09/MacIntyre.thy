theory MacIntyre
  imports Main
begin

text \<open>C2A2 v0 -- Alasdair MacIntyre: rational superiority between traditions.
  DRAFT by Claude, 2026-12-09.  Sources: "Epistemological Crises, Dramatic
  Narrative and the Philosophy of Science" (1977); Whose Justice? Which
  Rationality? (1988), ch. 18.  My reading, for Tom to correct.\<close>

typedecl mtrad
typedecl mperson
typedecl problem

consts
  faces    :: "mtrad \<Rightarrow> problem \<Rightarrow> bool"   \<comment> \<open>x is a problem for A by A's own standards\<close>
  solves   :: "mtrad \<Rightarrow> problem \<Rightarrow> bool"   \<comment> \<open>A's resources resolve x\<close>
  explains :: "mtrad \<Rightarrow> mtrad \<Rightarrow> problem \<Rightarrow> bool"
              \<comment> \<open>B explains, in terms A's adherents can recognize, why A could not solve x\<close>
  fluent   :: "mperson \<Rightarrow> mtrad \<Rightarrow> bool"   \<comment> \<open>p has A as a first, or second first, language\<close>
  acknowledges :: "mperson \<Rightarrow> mtrad \<Rightarrow> mtrad \<Rightarrow> bool"
              \<comment> \<open>p judges, with warrant, that B is rationally superior to A\<close>

definition crisis :: "mtrad \<Rightarrow> bool" where
  "crisis A \<equiv> \<exists>x. faces A x \<and> \<not> solves A x"

definition superior :: "mtrad \<Rightarrow> mtrad \<Rightarrow> bool" where
  "superior B A \<equiv> A \<noteq> B \<and> (\<exists>x. explains B A x)"

axiomatization where
  MA1: "explains B A x \<longrightarrow> faces A x \<and> \<not> solves A x \<and> solves B x" and
       \<comment> \<open>To explain a rival's failure you must solve what it could not.\<close>
  MA2: "acknowledges p B A \<longrightarrow> fluent p A \<and> fluent p B" and
       \<comment> \<open>No neutral standpoint: only those at home in both can judge.\<close>
  MA3: "fluent p A \<and> fluent p B \<and> superior B A \<longrightarrow> acknowledges p B A" and
       \<comment> \<open>Those at home in both are compelled, by A's own standards, to acknowledge it.\<close>
  MA4: "acknowledges p B A \<longrightarrow> superior B A"

section \<open>Consistency\<close>

lemma "\<exists>A B. superior B A"
  nitpick[satisfy, user_axioms, expect = genuine] oops

section \<open>What follows\<close>

theorem superiority_needs_crisis: "superior B A \<longrightarrow> crisis A"
  unfolding superior_def crisis_def using MA1 by blast

theorem monolinguals_cannot_judge: "\<not> fluent p B \<longrightarrow> \<not> acknowledges p B A"
  using MA2 by blast

theorem bilingual_judgment_tracks_superiority:
  "fluent p A \<and> fluent p B \<longrightarrow> (acknowledges p B A \<longleftrightarrow> superior B A)"
  using MA3 MA4 by blast

section \<open>What does not follow\<close>

lemma "\<exists>A B. superior B A \<and> superior A B"  \<comment> \<open>the criterion alone permits mutual superiority\<close>
  nitpick[satisfy, user_axioms, expect = genuine] oops
lemma "crisis A \<longrightarrow> (\<exists>B. superior B A)"       \<comment> \<open>a crisis does not guarantee a rescuer\<close>
  nitpick[user_axioms, expect = genuine] oops

end
