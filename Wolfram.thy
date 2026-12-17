theory Wolfram
  imports Main
begin

text \<open>C2A2 v0.3 -- Stephen Wolfram: the ruliad and observer theory.  DRAFT by
  Claude, 2026-12-10.  LogiKEy style: plain HOL, axioms stated openly, nitpick
  for consistency and for countermodels.
  Sources: the C2A2 vault's Wolfram tradition (wiki.md overview; in
  prs_triplets.md: PRS-04, PRS-05, PRS-06, PRS-50, PRS-51, PRS-59, PRS-60,
  PRS-61, PRS-62).  No writing of Wolfram's was re-read for this draft.  Every
  axiom is my reading of Wolfram, not his wording, and none has been checked
  with him.

  Built around the observer, at Tom's word (2026-12-10, 18:50): Wolfram
  "describes agents like us with identity through time and limited
  computational resources, as giving rise to S-T, characterized by QM and R.
  So it's his observer theory that brings him close to a temporally-equipped
  K and H."  So this file carries a before-and-after from the start.  The
  times are stages in an observer's thread of experience, not positions in
  physical spacetime.

  NEW CONVENTION (Tom, 2026-12-10, 19:14): each axiom ends with "Sources:" and
  the ids of the PRS narratives in the vault that it compresses, so that the
  formal diagram and the Narrative Connectome can be joined on those ids.

  Scope.  The ruliad as the one fundamental thing; observers as embedded,
  bounded and single-threaded; spacetime items as constructs of observers like
  us; computational irreducibility; the felt passage of time; nearness of
  observers and the objective world as their consensus.  NOT formalized:
  hypergraph rewriting; the derivations of relativity and quantum mechanics;
  branchial against rulial space (one "near" stands for both); the Principle
  of Computational Equivalence beyond "irreducible things need not be
  observers"; ruliology, AI, mathematics and science policy (PRS-48 onward,
  apart from those listed).

  Limitation.  Boundedness, irreducibility and nearness are yes-or-no here.
  For Wolfram each comes in degrees (a computational budget, a rulial
  distance).\<close>

typedecl wob     \<comment> \<open>anything Wolfram's theory speaks of: the ruliad, computations within it, observers, and what observers make of their samples\<close>
typedecl wtime   \<comment> \<open>a stage in an observer's thread of experience\<close>

consts
  ruliad          :: wob                             \<comment> \<open>the entangled limit of all possible computations\<close>
  wbasic          :: "wob \<Rightarrow> bool"                  \<comment> \<open>x is fundamental\<close>
  observer        :: "wob \<Rightarrow> bool"                  \<comment> \<open>x is an observer\<close>
  bounded         :: "wob \<Rightarrow> bool"                  \<comment> \<open>x has limited computational resources\<close>
  single_thread   :: "wob \<Rightarrow> bool"                  \<comment> \<open>x takes itself to be one thing persisting through time: a single thread of experience\<close>
  wspatiotemporal :: "wob \<Rightarrow> bool"                  \<comment> \<open>x is an item in space and time: a place, a particle, a rock\<close>
  construct_of    :: "wob \<Rightarrow> wob \<Rightarrow> bool"          \<comment> \<open>x is what the observer a makes of its sample: a coarse-grained item for a\<close>
  irreducible     :: "wob \<Rightarrow> bool"                  \<comment> \<open>there is no way to find out what x does except by running it\<close>
  shortcuts       :: "wob \<Rightarrow> wob \<Rightarrow> bool"          \<comment> \<open>a can tell what x will do faster than x does it\<close>
  feels_time_pass :: "wob \<Rightarrow> bool"                  \<comment> \<open>a experiences time as passing\<close>
  wle             :: "wtime \<Rightarrow> wtime \<Rightarrow> bool"       \<comment> \<open>t is no later than u\<close>
  samples         :: "wtime \<Rightarrow> wob \<Rightarrow> wob \<Rightarrow> bool" \<comment> \<open>at t, the observer a has x in its sample of the ruliad\<close>
  near            :: "wtime \<Rightarrow> wob \<Rightarrow> wob \<Rightarrow> bool" \<comment> \<open>at t, a and b are close together in rulial (or branchial) space\<close>
  objective_for   :: "wtime \<Rightarrow> wob \<Rightarrow> wob \<Rightarrow> bool" \<comment> \<open>at t, a takes x to belong to the one objective world\<close>

definition like_us :: "wob \<Rightarrow> bool" where
  \<comment> \<open>an observer of our kind: bounded, and a single thread through time (PRS-50, PRS-62)\<close>
  "like_us a \<equiv> observer a \<and> bounded a \<and> single_thread a"

axiomatization where
  WT1: "wle t t" and
  WT2: "wle t u \<and> wle u v \<longrightarrow> wle t v" and
  WO1: "wbasic x \<longleftrightarrow> x = ruliad" and
       \<comment> \<open>Exactly one thing is fundamental: the ruliad.  Sources: PRS-06.\<close>
  WO2: "observer a \<longrightarrow> a \<noteq> ruliad" and
       \<comment> \<open>Observers are embedded within the ruliad; none is the whole of it.  Sources: PRS-50, PRS-60.\<close>
  WO3: "wspatiotemporal x \<longrightarrow> (\<exists>a. like_us a \<and> construct_of x a)" and
       \<comment> \<open>Every item in space and time is what some observer like us makes of its sample.  Sources: PRS-06, PRS-62; Tom's ruling of 18:50.\<close>
  WO4: "construct_of x a \<longrightarrow> observer a \<and> x \<noteq> ruliad" and
       \<comment> \<open>Only observers make constructs, and no construct is the whole.  Sources: PRS-06.\<close>
  WO5: "irreducible x \<longrightarrow> \<not> shortcuts a x" and
       \<comment> \<open>Nobody jumps ahead of an irreducible computation.  Sources: PRS-04.\<close>
  WO6: "like_us a \<longrightarrow> irreducible a" and
       \<comment> \<open>An observer like us is itself an irreducible computation.  A conjecture of the program: irreducibility is unproven for any specific simple rule (PRS-85).  Sources: PRS-04, PRS-61.\<close>
  WO7: "observer a \<longrightarrow> \<not> shortcuts a ruliad" and
       \<comment> \<open>"You can't out-predict the universe from inside the universe."  Sources: PRS-60.\<close>
  WO8: "feels_time_pass a \<longleftrightarrow> like_us a" and
       \<comment> \<open>The felt passage of time belongs to observers like us (bounded, and a single thread), and to all of them.  Tom's ruling of 2026-12-11, 13:33: the single thread is required.  Sources: PRS-12, PRS-41, PRS-59, PRS-62.\<close>
  WO9: "samples t a x \<longrightarrow> observer a" and
       \<comment> \<open>Sampling is what observers do.  Sources: PRS-05, PRS-06.\<close>
  WO10: "bounded a \<longrightarrow> \<not> samples t a ruliad" and
       \<comment> \<open>A limited perspective: a bounded observer never has the whole in its sample.  Sources: PRS-50, PRS-62.\<close>
  WO11: "near t a b \<longrightarrow> observer a \<and> observer b \<and> near t b a" and
       \<comment> \<open>Nearness holds between observers, and is mutual.  Sources: PRS-51.\<close>
  WO12: "objective_for t a x \<longrightarrow> samples t a x \<and> (\<exists>b. b \<noteq> a \<and> near t a b \<and> samples t b x)"
       \<comment> \<open>The objective world is a consensus: what a takes as objective, a samples, and so does another observer near a.  One other is the floor, kept on Tom's ruling of 2026-12-16 (a shared judgement is logically minimized at two); Wolfram himself stresses a community, "lots of us" (PRS-51, PRS-100).  Sources: PRS-51.\<close>

definition wreach :: "wtime \<Rightarrow> wob \<Rightarrow> wob \<Rightarrow> bool" where
  \<comment> \<open>a's limited perspective at t, as far as other observers go: those near it\<close>
  "wreach t a b \<equiv> near t a b"

definition moved :: "wtime \<Rightarrow> wtime \<Rightarrow> wob \<Rightarrow> bool" where
  \<comment> \<open>between t and u, a came near an observer it was not near before: a move in rulial space\<close>
  "moved t u a \<equiv> wle t u \<and> (\<exists>b. near u a b \<and> \<not> near t a b)"

section \<open>Consistency (nitpick must find a model, or the build fails)\<close>

lemma True nitpick[satisfy, user_axioms, card wob = 1, card wtime = 1, expect = genuine] oops
lemma "\<exists>x. wspatiotemporal x"   \<comment> \<open>a world with an item in space and time, and so with an observer like us\<close>
  nitpick[satisfy, user_axioms, card wob = 3, card wtime = 1, expect = genuine] oops
lemma "\<exists>t a x. objective_for t a x"   \<comment> \<open>two nearby observers and something they hold in common\<close>
  nitpick[satisfy, user_axioms, card wob = 3, card wtime = 1, expect = genuine] oops
lemma "\<exists>t u a b. wle t u \<and> \<not> wreach t a b \<and> wreach u a b"   \<comment> \<open>an episode: someone out of reach before, within reach after\<close>
  nitpick[satisfy, user_axioms, card wob = 3, card wtime = 2, expect = genuine] oops

section \<open>What follows\<close>

theorem spacetime_is_not_fundamental: "wspatiotemporal x \<longrightarrow> \<not> wbasic x"
  using WO1 WO3 WO4 by blast

theorem no_spacetime_without_observers_like_us: "(\<exists>x. wspatiotemporal x) \<longrightarrow> (\<exists>a. like_us a)"
  using WO3 by blast

theorem observers_are_not_fundamental: "observer a \<longrightarrow> \<not> wbasic a"
  using WO1 WO2 by blast

theorem nobody_outruns_an_observer_like_us:  \<comment> \<open>not another observer, and not the observer itself\<close>
  "like_us a \<longrightarrow> \<not> shortcuts b a"
  using WO5 WO6 by blast

theorem observers_like_us_feel_time_pass: "like_us a \<longrightarrow> feels_time_pass a"
  using WO8 by blast

theorem felt_time_needs_the_single_thread: "feels_time_pass a \<longrightarrow> single_thread a"
  unfolding like_us_def using WO8 like_us_def by blast

theorem a_lone_observer_has_no_objective_world:
  "(\<forall>b. near t a b \<longrightarrow> b = a) \<longrightarrow> \<not> objective_for t a x"
  using WO12 by blast

theorem the_whole_is_objective_for_no_bounded_observer: "bounded a \<longrightarrow> \<not> objective_for t a ruliad"
  using WO10 WO12 by blast

theorem only_observers_reach_and_reach_is_mutual: "wreach t a b \<longrightarrow> observer a \<and> observer b \<and> wreach t b a"
  unfolding wreach_def using WO11 by blast

theorem new_reach_is_a_move: "wle t u \<and> wreach u a b \<and> \<not> wreach t a b \<longrightarrow> moved t u a"
  unfolding wreach_def moved_def by blast

section \<open>What does NOT follow (nitpick must find a countermodel)\<close>

lemma "observer a \<longrightarrow> bounded a"   \<comment> \<open>left open: an observer with unlimited resources (though it could not be the ruliad)\<close>
  nitpick[user_axioms, card wob = 2, card wtime = 1, expect = genuine] oops
lemma "irreducible x \<longrightarrow> observer x"   \<comment> \<open>the weather is irreducible and is no observer (PRS-50)\<close>
  nitpick[user_axioms, card wob = 2, card wtime = 1, expect = genuine] oops
lemma "observer a \<and> bounded a \<longrightarrow> feels_time_pass a"   \<comment> \<open>a bounded observer with no single thread does not feel time pass (ruling of 2026-12-11)\<close>
  nitpick[user_axioms, card wob = 2, card wtime = 1, expect = genuine] oops
lemma "samples t a x \<longrightarrow> objective_for t a x"   \<comment> \<open>not everything sampled is held in common\<close>
  nitpick[user_axioms, card wob = 2, card wtime = 1, expect = genuine] oops
lemma "near t a b \<and> samples t a x \<longrightarrow> samples t b x"   \<comment> \<open>near observers need not sample the same things\<close>
  nitpick[user_axioms, card wob = 3, card wtime = 1, expect = genuine] oops
lemma "wle t u \<and> near t a b \<longrightarrow> near u a b"   \<comment> \<open>observers can drift apart\<close>
  nitpick[user_axioms, card wob = 3, card wtime = 2, expect = genuine] oops

end
