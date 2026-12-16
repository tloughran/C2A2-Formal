theory Stump
  imports Main
begin

text \<open>C2A2 v0.2 -- Eleonore Stump: love, union and the defeat of suffering.
  DRAFT by Claude, 2026-12-09.  LogiKEy style: plain HOL, axioms stated openly,
  nitpick for consistency and for countermodels.  Sources: the C2A2 vault's
  Stump tradition wiki (PRS-05, PRS-18, PRS-34 to PRS-36) and the account of
  love and union in "Wandering in Darkness" (2010) and "Aquinas" (2003), which
  I have not re-read for this draft.  Every axiom is my reading of Stump, not
  her wording, and none has been checked with her.

  Scope.  Only the love-union-suffering core is here.  NOT formalized:
  hylomorphism, final causality in biology, tradition vitality, forgiveness,
  eternity and foreknowledge.  ST5 states her DEFENSE of divine permission of
  suffering.  A defense claims only that the story is possible; as an axiom it
  describes the world of the defense, not a proved fact about this one.\<close>

typedecl sp    \<comment> \<open>persons, divine and human\<close>
typedecl ill   \<comment> \<open>particular sufferings\<close>

consts
  God           :: "sp"
  wills_good    :: "sp \<Rightarrow> sp \<Rightarrow> bool"    \<comment> \<open>a desires the good of b\<close>
  desires_union :: "sp \<Rightarrow> sp \<Rightarrow> bool"    \<comment> \<open>a desires union with b\<close>
  close         :: "sp \<Rightarrow> sp \<Rightarrow> bool"    \<comment> \<open>a is close to b: shares what matters, is present to b\<close>
  knows2        :: "sp \<Rightarrow> sp \<Rightarrow> bool"    \<comment> \<open>a knows b second-personally, as a "you", not only facts about b\<close>
  integrated    :: "sp \<Rightarrow> bool"          \<comment> \<open>a is wholehearted: not divided against itself in will\<close>
  suffers       :: "sp \<Rightarrow> ill \<Rightarrow> bool"   \<comment> \<open>p undergoes x\<close>
  serves_union  :: "sp \<Rightarrow> ill \<Rightarrow> bool"   \<comment> \<open>x is, in p's circumstances, a means toward p's OWN union with God\<close>
  heart         :: "sp \<Rightarrow> ill \<Rightarrow> bool"   \<comment> \<open>x costs p a desire of the heart\<close>
  mournable     :: "sp \<Rightarrow> ill \<Rightarrow> bool"   \<comment> \<open>p's mourning over x is fitting\<close>

definition loves :: "sp \<Rightarrow> sp \<Rightarrow> bool" where
  \<comment> \<open>Aquinas's two desires: for the good of the beloved, and for union with the beloved\<close>
  "loves a b \<equiv> wills_good a b \<and> desires_union a b"

definition united :: "sp \<Rightarrow> sp \<Rightarrow> bool" where
  \<comment> \<open>union is mutual closeness\<close>
  "united a b \<equiv> close a b \<and> close b a"

definition flourishes :: "sp \<Rightarrow> bool" where
  \<comment> \<open>the best thing for a person is union with God\<close>
  "flourishes p \<equiv> united p God"

axiomatization where
  ST1: "close a b \<longrightarrow> knows2 a b" and
       \<comment> \<open>No closeness without second-personal knowledge.\<close>
  ST2: "united a b \<longrightarrow> integrated a \<and> integrated b" and
       \<comment> \<open>A person divided against herself cannot be united with anyone.\<close>
  ST3: "loves God p" and
       \<comment> \<open>God loves every person: wills each one's good and desires union with each.\<close>
  ST4: "united p God \<longrightarrow> desires_union p God" and
       \<comment> \<open>Union with God is not imposed: it needs the person's own desire for it.\<close>
  ST5: "suffers p x \<longrightarrow> serves_union p x" and
       \<comment> \<open>The defense: suffering is permitted only where it serves the sufferer's own union with God.\<close>
  ST6: "suffers p x \<and> heart p x \<longrightarrow> mournable p x"
       \<comment> \<open>The problem of mourning: what costs a desire of the heart is fitly mourned.\<close>

section \<open>Consistency (nitpick must find a model, or the build fails)\<close>

lemma True nitpick[satisfy, user_axioms, card sp = 1, card ill = 1, expect = genuine] oops
lemma "\<exists>p. p \<noteq> God \<and> flourishes p"   \<comment> \<open>a human person united with God can exist\<close>
  nitpick[satisfy, user_axioms, card sp = 2, card ill = 1, expect = genuine] oops
lemma "\<exists>p. p \<noteq> God \<and> \<not> flourishes p"   \<comment> \<open>and so can one who is loved by God and not united\<close>
  nitpick[satisfy, user_axioms, card sp = 2, card ill = 1, expect = genuine] oops

section \<open>What follows\<close>

theorem God_seeks_union_with_all: "wills_good God p \<and> desires_union God p"
  using ST3 unfolding loves_def by blast

theorem what_flourishing_takes:
  "flourishes p \<longrightarrow> integrated p \<and> desires_union p God \<and> knows2 p God \<and> knows2 God p"
  unfolding flourishes_def using ST1 ST2 ST4 unfolding united_def by blast

theorem divided_cannot_flourish: "\<not> integrated p \<longrightarrow> \<not> flourishes p"
  unfolding flourishes_def using ST2 by blast

theorem unwilling_not_united: "\<not> desires_union p God \<longrightarrow> \<not> flourishes p"
  unfolding flourishes_def using ST4 by blast

theorem defeat_leaves_mourning:
  \<comment> \<open>a suffering can serve the sufferer's union and still be fitly mourned\<close>
  "suffers p x \<and> heart p x \<longrightarrow> serves_union p x \<and> mournable p x"
  using ST5 ST6 by blast

section \<open>What does NOT follow (nitpick must find a countermodel)\<close>

lemma "flourishes p"   \<comment> \<open>God's love for all does not make all united: universal salvation is not derivable\<close>
  nitpick[user_axioms, card sp = 1, card ill = 1, expect = genuine] oops
lemma "loves a b \<longrightarrow> united a b"   \<comment> \<open>love can go unanswered\<close>
  nitpick[user_axioms, card sp = 1, card ill = 1, expect = genuine] oops
lemma "serves_union p x \<longrightarrow> flourishes p"   \<comment> \<open>a suffering that serves union does not guarantee it\<close>
  nitpick[user_axioms, card sp = 1, card ill = 1, expect = genuine] oops
lemma "serves_union p x \<longrightarrow> \<not> mournable p x"   \<comment> \<open>defeat does not cancel mourning\<close>
  nitpick[user_axioms, card sp = 1, card ill = 1, expect = genuine] oops
lemma "knows2 a b \<longrightarrow> close a b"   \<comment> \<open>knowing someone is not yet being close to them\<close>
  nitpick[user_axioms, card sp = 1, card ill = 1, expect = genuine] oops
lemma "integrated p \<longrightarrow> flourishes p"   \<comment> \<open>wholeheartedness alone is not union\<close>
  nitpick[user_axioms, card sp = 1, card ill = 1, expect = genuine] oops

section \<open>Left open (satisfiable, and refutable above)\<close>

lemma "(\<exists>p. p \<noteq> God) \<and> (\<forall>p. flourishes p)"   \<comment> \<open>universal union is consistent with the axioms, though not delivered by them\<close>
  nitpick[satisfy, user_axioms, card sp = 2, card ill = 1, expect = genuine] oops

end
