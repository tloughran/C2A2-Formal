theory Carroll
  imports Main
begin

text \<open>C2A2 v0.3 -- Sean Carroll: poetic naturalism and the completeness of the
  Core Theory.  DRAFT by Claude, 2026-12-10.  LogiKEy style: plain HOL, axioms
  stated openly, nitpick for consistency and for countermodels.  Sources: the
  C2A2 vault's Carroll tradition wiki (PRS-01 to PRS-07 and the track-record
  table); "The Big Picture" (2016), which I have not re-read for this draft.
  Every axiom is my reading of Carroll, not his wording, and none has been
  checked with him.

  Scope.  Poetic naturalism, emergence, causal closure, consciousness as
  emergent, and his standard for accepting a new theory.  NOT formalized: the
  Many-Worlds Interpretation (it needs the quantum formalism, which plain HOL
  does not have here), the Bayesian arithmetic behind his standard, and his
  2026 engagement with observer-centric quantum gravity.

  Revised 2026-12-16 (Tom's ruling, CA1 split).  On Carroll's Many-Worlds view
  only the wave function is fundamental and the Core Theory is an effective
  description.  So CA1 now speaks of fund, the fundamental theory whatever
  it is; the Core Theory keeps CA2; CA1b says the fundamental theory is itself
  a useful vocabulary.  Whether core = fund is left open (both checked).

  Limitation.  "Useful", "real" and "fixed by" are yes-or-no predicates.
  Carroll's own account is in terms of domains of applicability and degrees of
  credence; none of that is computed.

  Limitation (Tom's ruling, 2026-12-16).  "Real" is real in the
  poetic-naturalist sense: an emergent pattern that a useful vocabulary picks
  out.  It does NOT mean objective or stance-independent, and the theory has
  no predicate for that.  So CA3 makes the objects of a useful moral
  vocabulary real only in the sense in which constructed things (money, an
  ethics) are real; it does not assert moral realism, which Carroll no longer
  holds (PRS-111).\<close>

typedecl ent      \<comment> \<open>things spoken of in some vocabulary: fields, atoms, cells, persons, purposes\<close>
typedecl voc      \<comment> \<open>vocabularies: ways of talking about the world\<close>
typedecl ptheory  \<comment> \<open>proposed physical theories\<close>

consts
  core        :: "voc"                    \<comment> \<open>the Core Theory: quantum field theory with general relativity, in the everyday regime\<close>
  fund        :: "voc"                    \<comment> \<open>the fundamental theory, whatever it turns out to be (on Many-Worlds: the wave function's own description)\<close>
  speaks_of   :: "voc \<Rightarrow> ent \<Rightarrow> bool"  \<comment> \<open>v has x among the things it talks about\<close>
  useful      :: "voc \<Rightarrow> bool"          \<comment> \<open>v is accurate and predictive within its domain\<close>
  fundamental :: "ent \<Rightarrow> bool"
  real        :: "ent \<Rightarrow> bool"
  fixed_by    :: "ent \<Rightarrow> ent \<Rightarrow> bool"  \<comment> \<open>x is a pattern in y: settle y and x is settled\<close>
  causes      :: "ent \<Rightarrow> ent \<Rightarrow> bool"  \<comment> \<open>x makes a difference to y\<close>
  conscious   :: "ent \<Rightarrow> bool"
  gains       :: "ptheory \<Rightarrow> bool"       \<comment> \<open>T shows tangible explanatory gains over established physics\<close>
  elegant     :: "ptheory \<Rightarrow> bool"
  warranted   :: "ptheory \<Rightarrow> bool"       \<comment> \<open>T deserves acceptance\<close>

axiomatization where
  CA1: "speaks_of fund x \<longleftrightarrow> fundamental x" and
       \<comment> \<open>The fundamental things are exactly those the fundamental theory speaks of.\<close>
  CA1b: "useful fund" and
       \<comment> \<open>The fundamental theory is itself a useful vocabulary (Tom's ruling, 2026-12-16).\<close>
  CA2: "useful core" and
       \<comment> \<open>The Core Theory is accurate throughout the everyday regime.\<close>
  CA3: "useful v \<and> speaks_of v x \<longrightarrow> real x" and
       \<comment> \<open>Poetic naturalism: whatever a useful vocabulary speaks of is real.\<close>
  CA4: "real x \<and> \<not> fundamental x \<longrightarrow> (\<exists>y. fundamental y \<and> fixed_by x y)" and
       \<comment> \<open>Emergence: every real thing that is not fundamental is fixed by something fundamental.\<close>
  CA5: "causes x y \<and> fundamental y \<and> \<not> fundamental x
          \<longrightarrow> (\<exists>z. fundamental z \<and> fixed_by x z \<and> causes z y)" and
       \<comment> \<open>Causal closure: a higher-level thing makes a difference to a fundamental one only through a fundamental base that fixes it.  No added causal ingredient.\<close>
  CA6: "conscious x \<longrightarrow> \<not> fundamental x" and
       \<comment> \<open>Consciousness is not fundamental.\<close>
  CA7: "warranted T \<longrightarrow> gains T" and
       \<comment> \<open>A new theory is warranted only by tangible explanatory gains.\<close>
  CA8: "real x \<longrightarrow> (\<exists>v. useful v \<and> speaks_of v x)"
       \<comment> \<open>Nothing is real that no useful vocabulary speaks of (Tom's reading of Carroll, 2026-12-10: "I think so").\<close>

section \<open>Consistency (nitpick must find a model, or the build fails)\<close>

lemma True nitpick[satisfy, user_axioms, card ent = 1, card voc = 1, card ptheory = 1, expect = genuine] oops
lemma "\<exists>x. conscious x \<and> real x"   \<comment> \<open>a real conscious thing can exist: this is not eliminativism\<close>
  nitpick[satisfy, user_axioms, card ent = 2, card voc = 2, card ptheory = 1, expect = genuine] oops

section \<open>What follows\<close>

theorem fundamental_things_are_real: "fundamental x \<longrightarrow> real x"
  using CA1 CA1b CA3 by blast

theorem higher_levels_are_real_and_emergent:
  "useful v \<and> speaks_of v x \<and> \<not> fundamental x \<longrightarrow> real x \<and> (\<exists>y. fundamental y \<and> fixed_by x y)"
  using CA3 CA4 by blast

theorem real_consciousness_is_emergent:
  "conscious x \<and> real x \<longrightarrow> (\<exists>y. fundamental y \<and> fixed_by x y)"
  using CA4 CA6 by blast

theorem no_new_causal_powers:
  \<comment> \<open>a conscious thing affects the fundamental level only through its own fundamental base\<close>
  "conscious x \<and> causes x y \<and> fundamental y \<longrightarrow> (\<exists>z. fundamental z \<and> fixed_by x z \<and> causes z y)"
  using CA5 CA6 by blast

theorem unwarranted_without_gains: "\<not> gains T \<longrightarrow> \<not> warranted T"
  using CA7 by blast

section \<open>What does NOT follow (nitpick must find a countermodel)\<close>

lemma "real x \<longrightarrow> fundamental x"   \<comment> \<open>not reductive eliminativism: there are real things that are not fundamental\<close>
  nitpick[user_axioms, card ent = 2, card voc = 2, card ptheory = 1, expect = genuine] oops
lemma "conscious x \<longrightarrow> \<not> real x"   \<comment> \<open>consciousness is not declared unreal\<close>
  nitpick[user_axioms, card ent = 2, card voc = 2, card ptheory = 1, expect = genuine] oops
lemma "causes x y \<longrightarrow> fundamental x"   \<comment> \<open>higher-level things do cause higher-level things\<close>
  nitpick[user_axioms, card ent = 1, card voc = 1, card ptheory = 1, expect = genuine] oops
lemma "elegant T \<longrightarrow> warranted T"   \<comment> \<open>elegance alone does not warrant a theory\<close>
  nitpick[user_axioms, card ent = 1, card voc = 1, card ptheory = 1, expect = genuine] oops
lemma "gains T \<longrightarrow> warranted T"   \<comment> \<open>gains are necessary; the axioms do not say they are enough\<close>
  nitpick[user_axioms, card ent = 1, card voc = 1, card ptheory = 1, expect = genuine] oops
lemma "useful v \<longrightarrow> v = core"   \<comment> \<open>the Core Theory is not the only useful way of talking\<close>
  nitpick[user_axioms, card ent = 1, card voc = 2, card ptheory = 1, expect = genuine] oops
lemma "speaks_of core x \<longrightarrow> fundamental x"   \<comment> \<open>CA1 split: what the Core Theory speaks of need not be fundamental (the Many-Worlds reading)\<close>
  nitpick[user_axioms, card ent = 2, card voc = 2, card ptheory = 1, expect = genuine] oops

section \<open>The CA1 split leaves both readings open (nitpick must find a model of each)\<close>

lemma "core = fund"   \<comment> \<open>the Core Theory is the fundamental theory: the reading CA1 had before 2026-12-16\<close>
  nitpick[satisfy, user_axioms, card ent = 1, card voc = 1, card ptheory = 1, expect = genuine] oops
lemma "core \<noteq> fund \<and> (\<exists>x. speaks_of core x \<and> \<not> fundamental x)"   \<comment> \<open>the Core Theory is effective only: it speaks of something that is not fundamental\<close>
  nitpick[satisfy, user_axioms, card ent = 2, card voc = 2, card ptheory = 1, expect = genuine] oops

section \<open>Reality and useful talk coincide (from CA3 with CA8)\<close>

theorem real_iff_usefully_spoken_of: "real x \<longleftrightarrow> (\<exists>v. useful v \<and> speaks_of v x)"
  using CA3 CA8 by blast

end
