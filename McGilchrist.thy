theory McGilchrist
  imports Main
begin

text \<open>C2A2 -- Iain McGilchrist: the two ways of attending.  DRAFT, 10th of the 15
  thinkers.  First drafted 2026-12-13 in a cloud session without Isabelle
  (McGilchrist_draft.thy, kept unchanged beside this file); names matched to
  the house vocabulary and checked by Isabelle on the Mini the same day.
  LogiKEy style: plain HOL, axioms stated openly, nitpick for consistency and
  for countermodels.  Sources: his C2A2 wiki page and prs_triplets.md (PRS
  ids in the comments below are the draft's; the PRS-Formal links map has
  NOT been updated for this file).  Every axiom is a reading of him, not his
  wording, and none has been checked with him.

  Modes.  Both hemispheres take part in everything; mgmode records which one
  LEADS an act of attention (RH: the living whole in its context; LH: known
  parts re-presented for use).

  Not formalized: paradox as depth (PRS-08); synthesis as union at a higher
  level (PRS-07, 84) beyond MG3; purpose without determinism (PRS-59, 95);
  valence.  No time index.

  Optional hypotheses, stated as definitions and never assumed: MGH1
  ai_disembodied, MGH2 matter_phase.  (The draft called them H1 and H2;
  renamed because H1-H4 are Hoffman's named assumptions.)\<close>

typedecl mgag   \<comment> \<open>anyone who attends: persons, and any system that may attend, AI included\<close>
typedecl mgob   \<comment> \<open>anything that can be attended to or disclosed\<close>

datatype mgmode = RH | LH   \<comment> \<open>which hemisphere leads an act of attention\<close>

consts
  attends        :: "mgag \<Rightarrow> mgmode \<Rightarrow> mgob \<Rightarrow> bool"  \<comment> \<open>a attends to x, m leading\<close>
  disclosed      :: "mgag \<Rightarrow> mgmode \<Rightarrow> mgob \<Rightarrow> bool"  \<comment> \<open>x shows up for a, m leading\<close>
  represents     :: "mgag \<Rightarrow> mgob \<Rightarrow> mgob \<Rightarrow> bool"   \<comment> \<open>a's re-presentation r is of x\<close>
  mgvalue        :: "mgob \<Rightarrow> bool"                   \<comment> \<open>x is a value: the good, the beautiful, the true\<close>
  mgreal         :: "mgob \<Rightarrow> bool"                   \<comment> \<open>x is real, part of the world\<close>
  living_whole   :: "mgob \<Rightarrow> bool"                   \<comment> \<open>x is a living whole (not Kastrup's living, a metabolising organism)\<close>
  novel_to       :: "mgag \<Rightarrow> mgob \<Rightarrow> bool"           \<comment> \<open>x is genuinely new to a\<close>
  self_referring :: "mgag \<Rightarrow> bool"                   \<comment> \<open>a is a self-referring system\<close>
  embodied       :: "mgag \<Rightarrow> bool"
  participates   :: "mgag \<Rightarrow> mgob \<Rightarrow> bool"           \<comment> \<open>a takes part in x, bodily\<close>
  understands    :: "mgag \<Rightarrow> mgob \<Rightarrow> bool"
  can_attend     :: "mgag \<Rightarrow> mgob \<Rightarrow> bool"
  thinkable      :: "mgag \<Rightarrow> mgob \<Rightarrow> bool"           \<comment> \<open>a can think x\<close>
  ai_system      :: "mgag \<Rightarrow> bool"
  material       :: "mgob \<Rightarrow> bool"
  consciousness  :: "mgob \<Rightarrow> bool"                   \<comment> \<open>x is consciousness (not "x is conscious")\<close>
  phase_of       :: "mgob \<Rightarrow> mgob \<Rightarrow> bool"           \<comment> \<open>x is a phase of c\<close>

axiomatization where
  MG1: "disclosed a m x \<longrightarrow> attends a m x" and
       \<comment> \<open>Nothing is disclosed except through attention.  PRS-05, 44\<close>
  MG2: "represents a r x \<longrightarrow> (\<exists>b. disclosed b RH x)" and
       \<comment> \<open>Primacy: every re-presentation is of something the right hemisphere first disclosed to someone.  PRS-01, 02, 53\<close>
  MG3: "living_whole w \<and> disclosed a m w \<longrightarrow> m = RH" and
       \<comment> \<open>Living wholes show up only under RH.  PRS-01, 07\<close>
  MG4a: "mgvalue x \<longrightarrow> mgreal x" and
       \<comment> \<open>Value realism: value is part of the world, not derived from it.  PRS-42, 58, 93\<close>
  MG4b: "\<exists>x. mgvalue x" and
  MG5: "mgvalue x \<and> disclosed a m x \<longrightarrow> m = RH" and
       \<comment> \<open>Value is disclosed only under RH; made explicit it is lost.  PRS-42, 43, 93\<close>
  MG6: "novel_to a x \<and> disclosed a m x \<longrightarrow> m = RH" and
       \<comment> \<open>The genuinely new is disclosed only under RH: method is bookkeeping.  PRS-53, 91\<close>
  MG7: "self_referring a \<and> disclosed a m x \<longrightarrow> m = LH" and
       \<comment> \<open>A self-referring system attends only in LH, to its own re-presentations.  PRS-55\<close>
  MG8: "understands a x \<longrightarrow> embodied a \<and> participates a x" and
       \<comment> \<open>Understanding needs embodied participation.  PRS-61, 62\<close>
  MG9a: "thinkable a x \<longrightarrow> can_attend a x" and
       \<comment> \<open>Freedom as attention: what cannot be attended to cannot be thought.  PRS-64, 65\<close>
  MG9b: "attends a m x \<longrightarrow> can_attend a x"

section \<open>Optional hypotheses (premises, not axioms)\<close>

definition ai_disembodied :: bool where   \<comment> \<open>MGH1.  PRS-52, 55; kept optional (FLAG-026), as LV1 was\<close>
  "ai_disembodied \<equiv> \<forall>a. ai_system a \<longrightarrow> \<not> embodied a"

definition matter_phase :: bool where     \<comment> \<open>MGH2.  PRS-51, 54, 94; optional (his wiki, open question 9)\<close>
  "matter_phase \<equiv> \<forall>x. material x \<longrightarrow> (\<exists>c. consciousness c \<and> phase_of x c)"

section \<open>Consistency (nitpick must find a model, or the build fails)\<close>

lemma True   \<comment> \<open>M1\<close>
  nitpick[satisfy, user_axioms, card mgag = 2, card mgob = 3, expect = genuine] oops

section \<open>What follows\<close>

theorem no_value_for_the_self_referring: "self_referring a \<and> mgvalue x \<longrightarrow> \<not> disclosed a m x"
  using MG5 MG7 by (metis mgmode.distinct(1))

theorem nothing_new_for_the_self_referring: "self_referring a \<and> novel_to a x \<longrightarrow> \<not> disclosed a m x"
  using MG6 MG7 by (metis mgmode.distinct(1))

theorem the_self_referring_live_on_others_attention:   \<comment> \<open>PRS-34, 81\<close>
  "self_referring a \<and> represents a r x \<longrightarrow> (\<exists>b. b \<noteq> a \<and> disclosed b RH x)"
  using MG2 MG7 by (metis mgmode.distinct(1))

theorem ai_does_not_understand_given_MGH1: "ai_disembodied \<and> ai_system a \<longrightarrow> \<not> understands a x"
  using MG8 unfolding ai_disembodied_def by blast

theorem the_unattendable_is_unthinkable: "\<not> can_attend a x \<longrightarrow> \<not> thinkable a x"
  using MG9a by blast

theorem no_living_whole_for_the_self_referring: "self_referring a \<and> living_whole w \<longrightarrow> \<not> disclosed a m w"
  using MG3 MG7 by (metis mgmode.distinct(1))

theorem something_real_is_never_disclosed_in_LH:   \<comment> \<open>second pass 2026-12-15 (MG-T1).  PRS-67; also 83, 99.  Reading "reality exceeds computation" this way needs computation = the LH mode, which is a Wolfram-bridge assumption, not this theory's\<close>
  "\<exists>x. mgreal x \<and> (\<forall>a. \<not> disclosed a LH x)"
  using MG4a MG4b MG5 by (metis mgmode.distinct(1))

section \<open>What does NOT follow (nitpick must find a countermodel)\<close>

lemma "ai_system a \<longrightarrow> \<not> understands a x"   \<comment> \<open>M2: without MGH1 the AI limit does not follow\<close>
  nitpick[user_axioms, card mgag = 2, card mgob = 2, expect = genuine] oops
lemma "embodied a \<and> participates a x \<longrightarrow> understands a x"   \<comment> \<open>M3: embodied participation is necessary, not sufficient\<close>
  nitpick[user_axioms, card mgag = 2, card mgob = 2, expect = genuine] oops
lemma "matter_phase"   \<comment> \<open>M4: the axioms do not force MGH2\<close>
  nitpick[user_axioms, card mgag = 1, card mgob = 3, expect = genuine] oops
lemma "\<exists>a x. disclosed a LH x"   \<comment> \<open>M5: nothing forces an LH disclosure\<close>
  nitpick[user_axioms, card mgag = 1, card mgob = 2, expect = genuine] oops

end
