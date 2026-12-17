theory Kastrup
  imports Main
begin

text \<open>C2A2 v0.3 -- Bernardo Kastrup: analytic idealism.  DRAFT by Claude,
  2026-12-10.  LogiKEy style: plain HOL, axioms stated openly, nitpick for
  consistency and for countermodels.
  Sources: the C2A2 vault's Kastrup tradition wiki (overview, research
  questions 2, 3, 7, 11, 16, 18; PRS-01, PRS-02, PRS-14, PRS-42, PRS-46,
  PRS-55, PRS-63).  "The Idea of the World" (2019) was not re-read for this
  draft.  Every axiom is my reading of Kastrup, not his wording, and none has
  been checked with him.

  Scope.  One universal consciousness as the only fundamental thing; alters
  as its dissociated segments; no alter inside an alter; the physical as
  extrinsic appearance of mental activity; living bodies as what alters look
  like.  NOT formalized: why Mind-at-Large dissociates (PRS-04, question 9);
  the ending of a dissociation (question 12); the ego as an action and a
  gradable boundary (PRS-55, question 11); archetypes; the Daimon; quantum
  mechanics; ethics and politics; the Markov-blanket comparison (PRS-63:
  that belongs to a later integration with Friston).  No time, no causation.

  Limitation.  Dissociation is yes-or-no here.  PRS-55 suggests it may come
  in degrees; nothing below depends on its being sharp except KA3.

  Limitation (added 2026-12-16, second pass; comment only).  The axioms state
  analytic idealism flatly.  Kastrup is reported to hold it as provisional:
  "a step in the right direction", not a full account of reality (PRS-94, a
  host's paraphrase, marked speculative in the vault), and as "the pointing
  finger", to be given up if certain named findings came in (PRS-107).
  Nothing below marks the axioms as provisional: that is a fact about how he
  holds them, not a further axiom.\<close>

typedecl kob   \<comment> \<open>anything Kastrup's theory speaks of: the universal mind, its alters, and what appears\<close>

consts
  mal           :: kob                   \<comment> \<open>Mind-at-Large: the one universal consciousness\<close>
  kbasic        :: "kob \<Rightarrow> bool"          \<comment> \<open>x is fundamental\<close>
  kconscious    :: "kob \<Rightarrow> bool"          \<comment> \<open>x has an inner life of its own\<close>
  dissoc        :: "kob \<Rightarrow> kob \<Rightarrow> bool"  \<comment> \<open>x is a dissociated segment of y\<close>
  physical      :: "kob \<Rightarrow> bool"          \<comment> \<open>x is a physical thing: a rock, a body, a datacentre\<close>
  appearance_of :: "kob \<Rightarrow> kob \<Rightarrow> bool"  \<comment> \<open>x is what y's mental activity looks like from outside\<close>
  living        :: "kob \<Rightarrow> bool"          \<comment> \<open>x is a metabolising organism\<close>

definition alter :: "kob \<Rightarrow> bool" where
  \<comment> \<open>an alter is a dissociated segment of Mind-at-Large\<close>
  "alter x \<equiv> dissoc x mal"

axiomatization where
  KA1: "kbasic x \<longleftrightarrow> x = mal" and
       \<comment> \<open>Monism: exactly one thing is fundamental, the universal consciousness.\<close>
  KA2: "kconscious x \<longleftrightarrow> (x = mal \<or> alter x)" and
       \<comment> \<open>What has an inner life of its own: Mind-at-Large and its alters, nothing else.\<close>
  KA3: "dissoc x y \<longrightarrow> y = mal \<and> x \<noteq> mal" and
       \<comment> \<open>Only Mind-at-Large dissociates, and never into itself (PRS-42: no perspective nested in another).\<close>
  KA4: "physical x \<longleftrightarrow> (\<exists>y. appearance_of x y)" and
       \<comment> \<open>To be physical is to be the extrinsic appearance of something.\<close>
  KA5: "appearance_of x y \<longrightarrow> kconscious y \<and> \<not> kconscious x" and
       \<comment> \<open>What appears is a mind's activity; the appearance has no inner life of its own.\<close>
  KA6: "living x \<longleftrightarrow> (\<exists>a. alter a \<and> appearance_of x a)"
       \<comment> \<open>Life is what an alter looks like: all and only living bodies are appearances of alters (PRS-46).\<close>

section \<open>Consistency (nitpick must find a model, or the build fails)\<close>

lemma True nitpick[satisfy, user_axioms, card kob = 1, expect = genuine] oops
lemma "\<exists>x. physical x \<and> \<not> living x"   \<comment> \<open>a world with an inanimate thing in it\<close>
  nitpick[satisfy, user_axioms, card kob = 2, expect = genuine] oops
lemma "\<exists>x a. alter a \<and> living x \<and> appearance_of x a"   \<comment> \<open>an alter and its living body\<close>
  nitpick[satisfy, user_axioms, card kob = 3, expect = genuine] oops
lemma "\<exists>a b. alter a \<and> alter b \<and> a \<noteq> b"   \<comment> \<open>many alters of the one mind\<close>
  nitpick[satisfy, user_axioms, card kob = 3, expect = genuine] oops

section \<open>What follows\<close>

theorem one_fundamental_thing: "kbasic x \<and> kbasic y \<longrightarrow> x = y"
  by (metis KA1)

theorem the_fundamental_is_conscious: "kbasic x \<longrightarrow> kconscious x"
  by (metis KA1 KA2)

theorem alters_are_conscious_but_not_fundamental: "alter x \<longrightarrow> kconscious x \<and> \<not> kbasic x"
  by (metis KA1 KA2 KA3 alter_def)

theorem nothing_physical_is_fundamental_or_conscious:
  \<comment> \<open>a brain, as a physical thing, is neither the ground of mind nor what is conscious\<close>
  "physical x \<longrightarrow> \<not> kbasic x \<and> \<not> kconscious x"
  by (metis KA1 KA2 KA4 KA5)

theorem every_physical_thing_shows_a_mind:
  "physical x \<longrightarrow> (\<exists>y. kconscious y \<and> appearance_of x y)"
  using KA4 KA5 by blast

theorem no_alter_inside_an_alter: "alter a \<longrightarrow> \<not> dissoc x a"
  by (metis KA3 alter_def)

theorem the_inanimate_shows_only_mind_at_large:
  \<comment> \<open>a rock or a datacentre is what Mind-at-Large looks like, and is no alter's body\<close>
  "physical x \<and> \<not> living x \<longrightarrow> appearance_of x mal \<and> \<not> (\<exists>a. alter a \<and> appearance_of x a)"
  by (metis KA2 KA4 KA5 KA6)

section \<open>What does NOT follow (nitpick must find a countermodel)\<close>

lemma "\<exists>a. alter a"   \<comment> \<open>nothing here says Mind-at-Large must dissociate at all (PRS-04, question 9)\<close>
  nitpick[user_axioms, card kob = 1, expect = genuine] oops
lemma "kconscious x \<longrightarrow> kbasic x"   \<comment> \<open>an alter is conscious without being fundamental\<close>
  nitpick[user_axioms, card kob = 2, expect = genuine] oops
lemma "physical x \<longrightarrow> living x"   \<comment> \<open>not everything physical is alive\<close>
  nitpick[user_axioms, card kob = 2, expect = genuine] oops
lemma "alter a \<longrightarrow> (\<exists>x. appearance_of x a)"   \<comment> \<open>left open: an alter with no body\<close>
  nitpick[user_axioms, card kob = 2, expect = genuine] oops
lemma "appearance_of x y \<and> appearance_of x z \<longrightarrow> y = z"   \<comment> \<open>left open: a living body may show both its alter and Mind-at-Large\<close>
  nitpick[user_axioms, card kob = 3, expect = genuine] oops

end
