theory Wr_B7
  imports Main
begin

text \<open>C2A2 -- N.T. Wright: critical realism, faithful improvisation, and
  inaugurated eschatology.  DRAFT, 14th of the 15 thinkers.  Drafted and
  checked by Isabelle on the Mini on 2026-12-14, in house style from the
  start (no separate cloud draft; plain-language companion: Wright_notes.md).
  LogiKEy style: plain HOL, axioms stated openly, nitpick for consistency and
  for countermodels.  Sources: his C2A2 wiki page and prs_triplets.md (100
  PRS, vault commit 0fe6592c; the PRS-Formal links map has NOT been updated
  for this file).  Every axiom is a reading of him, not his wording.  Most
  of his recent PRS rest on episode descriptions, not audio (wiki caveat);
  the axioms below lean on the book-sourced, High-confidence ones.

  Not formalized: the five acts as an ordered sequence (only "fits the
  trajectory" is kept); the corporate person (PRS-08, 40, 45); justification
  as covenant membership (PRS-34, 71, 75); the intermediate state (PRS-49,
  50); whether the resurrection happened (PRS-04: WR5 is conditional only,
  and the question is Carroll's dispute); open versus closed naturalism
  (PRS-06).  No time index: "already / not yet" is stated as inaugurated
  without consummated.

  Optional hypothesis, stated as a definition and never assumed: WRH1
  narrative_adjudicates.\<close>

typedecl wrag     \<comment> \<open>a knower: a person, or a community that reads and acts together\<close>
typedecl wrclaim  \<comment> \<open>a claim, a reading of a text, or an act offered as the next line of the story\<close>

consts
  knows           :: "wrag \<Rightarrow> wrclaim \<Rightarrow> bool"
  wrtrue          :: "wrclaim \<Rightarrow> bool"            \<comment> \<open>c holds of reality, whoever knows it\<close>
  framed          :: "wrag \<Rightarrow> wrclaim \<Rightarrow> bool"   \<comment> \<open>a's grasp of c is from within a story (no view from nowhere)\<close>
  self_disclosing :: "wrclaim \<Rightarrow> bool"            \<comment> \<open>c's object discloses itself only to engagement (persons, God)\<close>
  invested        :: "wrag \<Rightarrow> wrclaim \<Rightarrow> bool"   \<comment> \<open>a is invested in c's object (love)\<close>
  improvises      :: "wrag \<Rightarrow> wrclaim \<Rightarrow> bool"   \<comment> \<open>a offers c as the next line of the unfinished last act\<close>
  fits            :: "wrclaim \<Rightarrow> bool"            \<comment> \<open>c fits the trajectory of the earlier acts\<close>
  novel           :: "wrclaim \<Rightarrow> bool"            \<comment> \<open>c is not a repetition of anything in the earlier acts\<close>
  preserved       :: "wrclaim \<Rightarrow> bool"            \<comment> \<open>c is taken up into new creation\<close>
  correct         :: "wrclaim \<Rightarrow> bool"            \<comment> \<open>c is a correct reading\<close>
  in_context      :: "wrclaim \<Rightarrow> bool"            \<comment> \<open>c fits the text's own (second-temple) setting and the whole story\<close>
  resurrection    :: bool                          \<comment> \<open>the resurrection of Jesus happened\<close>
  inaugurated     :: bool                          \<comment> \<open>new creation has begun (already)\<close>
  consummated     :: bool                          \<comment> \<open>new creation is complete (not yet)\<close>

definition faithful_improv :: "wrag \<Rightarrow> wrclaim \<Rightarrow> bool" where
  \<comment> \<open>Faithful improvisation: neither repetition nor blank slate.  PRS-02, 03\<close>
  "faithful_improv a c \<equiv> improvises a c \<and> fits c \<and> novel c"

axiomatization where
  WR1: "knows a c \<longrightarrow> wrtrue c" and
       \<comment> \<open>Realism: what is known is so; stories can be tested against reality.  PRS-01, 55\<close>
  WR2: "knows a c \<longrightarrow> framed a c" and
       \<comment> \<open>Perspectivism: all knowing is from within a story.  PRS-01, 26\<close>
  WR3: "knows a c \<and> self_disclosing c \<longrightarrow> invested a c" and
       \<comment> \<open>Love as the ultimate form of knowledge: investment is a condition of access, not a criterion of truth.  PRS-54\<close>
  WR4: "correct c \<longrightarrow> in_context c" and
       \<comment> \<open>A correct reading fits the text's own setting and the whole story, prior to the reader's posture.  PRS-15, 19, 43, 76\<close>
  WR5: "resurrection \<longrightarrow> inaugurated" and
       \<comment> \<open>The decisive event inaugurates new creation.  PRS-03, 09, 37\<close>
  WR6: "consummated \<longrightarrow> inaugurated" and
       \<comment> \<open>No consummation without inauguration.  PRS-03, 09\<close>
  WR7: "faithful_improv a c \<and> consummated \<longrightarrow> preserved c" and
  WR8: "in_context c \<longrightarrow> correct c"
       \<comment> \<open>Present faithful work is not wasted: it is taken up into new creation.  PRS-35, 82, 96\<close>

section \<open>Optional hypothesis (premise, not axiom)\<close>

definition narrative_adjudicates :: bool where   \<comment> \<open>WRH1.  PRS-41 (Speculative); wiki question 9\<close>
  "narrative_adjudicates \<equiv> \<forall>c. in_context c \<longrightarrow> correct c"

section \<open>Consistency (nitpick must find a model, or the build fails)\<close>

lemma True   \<comment> \<open>M1\<close>
  nitpick[satisfy, user_axioms, card wrag = 2, card wrclaim = 2, expect = genuine] oops

section \<open>What follows\<close>

theorem knowledge_is_true_and_framed: "knows a c \<longrightarrow> wrtrue c \<and> framed a c"
  by (simp add: WR1 WR2)

theorem loving_knowledge_still_answers_to_its_object:
  "knows a c \<and> self_disclosing c \<longrightarrow> invested a c \<and> wrtrue c"
  using WR1 WR3 by meson

theorem faithful_improvisation_neither_repeats_nor_departs: "faithful_improv a c \<longrightarrow> fits c \<and> novel c"
  \<comment> \<open>Pins the definition: without this, dropping either clause broke nothing (broken copy B9).  PRS-02, 03\<close>
  by (simp add: faithful_improv_def)

theorem faithful_work_is_kept:
  "faithful_improv a c \<and> consummated \<longrightarrow> preserved c \<and> inaugurated"
  using WR6 WR7 by meson

theorem the_resurrection_inaugurates: "resurrection \<longrightarrow> inaugurated"
  by (simp add: WR5)

theorem correct_means_in_context_given_WRH1: "narrative_adjudicates \<longrightarrow> (correct c \<longleftrightarrow> in_context c)"
  by (auto simp add: narrative_adjudicates_def WR4)

section \<open>What does NOT follow (nitpick must find a countermodel)\<close>

lemma "framed a c \<longrightarrow> wrtrue c"   \<comment> \<open>M2: not relativism; a story-framed belief can be false\<close>
  nitpick[user_axioms, card wrag = 1, card wrclaim = 1, expect = genuine] oops
lemma "wrtrue c \<longrightarrow> (\<exists>a. knows a c)"   \<comment> \<open>M3: realism; reality is not exhausted by what is known\<close>
  nitpick[user_axioms, card wrag = 1, card wrclaim = 1, expect = genuine] oops
lemma "invested a c \<longrightarrow> wrtrue c"   \<comment> \<open>M4: investment is access, not a criterion of truth (the line against Rohr PRS-42)\<close>
  nitpick[user_axioms, card wrag = 1, card wrclaim = 1, expect = genuine] oops
lemma "fits c \<longrightarrow> \<not> novel c"   \<comment> \<open>M5: fidelity is not repetition\<close>
  nitpick[user_axioms, card wrag = 1, card wrclaim = 1, expect = genuine] oops
lemma "(\<exists>a c. faithful_improv a c) \<longrightarrow> consummated"   \<comment> \<open>M6: human work does not bring the consummation (PRS-96)\<close>
  nitpick[user_axioms, card wrag = 1, card wrclaim = 1, expect = genuine] oops
lemma "narrative_adjudicates"   \<comment> \<open>M7: the axioms do not force WRH1\<close>
  nitpick[user_axioms, card wrag = 1, card wrclaim = 1, expect = genuine] oops
lemma "inaugurated \<longrightarrow> consummated"   \<comment> \<open>M8: already is not yet\<close>
  nitpick[user_axioms, card wrag = 1, card wrclaim = 1, expect = genuine] oops

end
