theory Friston
  imports Main
begin

text \<open>C2A2 v0.1 -- Karl Friston: the free energy principle.  DRAFT by Claude, 2026-12-09.
  LogiKEy style: plain HOL, axioms stated openly, nitpick for consistency and
  for countermodels.  Sources: the C2A2 vault's Friston tradition wiki; "The free
  energy principle made simpler but not too simple" (2023); Ramstead,
  Sakthivadivel and Friston, "On Bayesian mechanics" and the map-territory paper
  (vault PRS-41 to PRS-43).  Every axiom is my reading of Friston, not his
  wording, and none has been checked with him.

  Plain HOL has no probabilities.  "Free energy", "surprise" and "conditional
  independence" are therefore not computed here; they appear only as yes-or-no
  predicates.  That coarsening is the main limitation of this file.

  Limitation (Tom's ruling, 2026-12-16).  The theory takes its stock of things
  (type sys) as fixed in advance.  Friston treats the carving of the world
  into things, selves and other agents as itself inferred and revisable
  (PRS-88).  So the theory cannot express a self that is a hypothesis, or a
  boundary that is one coarse-graining among several.  On the reading of
  PRS-43 the axioms say how lasting things must be modelled (a condition on
  maps), not what is out there; the theory does not choose between that
  reading and the plain physical one.  A proper build would make boundaries
  relative to an observer's model; it waits on the nested-observation work
  (C2A2_Nested_Observation, NO1-NO8).\<close>

typedecl sys  \<comment> \<open>things at any scale: particle, cell, brain, organism, community.  No substrate is mentioned anywhere: that is how substrate-independence is encoded.\<close>
typedecl st   \<comment> \<open>states a thing could be found in; read widely: a state or a recurring course of states (a cycle, an orbit).  Tom's ruling 2026-12-16; PRS-75, 82, 95\<close>

consts
  blanket     :: "sys \<Rightarrow> bool"         \<comment> \<open>s has a Markov blanket: a boundary that screens inside from outside.  How strictly the screening must hold is left open (vault FINDING-062).\<close>
  persists    :: "sys \<Rightarrow> bool"         \<comment> \<open>s lasts: it keeps returning to a bounded set of states\<close>
  conforms    :: "sys \<Rightarrow> bool"         \<comment> \<open>s can be DESCRIBED as minimising free energy, "as if" it were inferring\<close>
  infers      :: "sys \<Rightarrow> bool"         \<comment> \<open>s LITERALLY infers: the model is its own, not only the modeller's\<close>
  active      :: "sys \<Rightarrow> bool"         \<comment> \<open>s's blanket has active states: s can change what it senses\<close>
  expects     :: "sys \<Rightarrow> st \<Rightarrow> bool"   \<comment> \<open>c belongs to s's characteristic states (its "prior preference")\<close>
  settles     :: "sys \<Rightarrow> st \<Rightarrow> bool"   \<comment> \<open>s keeps to c over the long run (not a passing excursion); coming to rest is one case, cycling through c forever is another\<close>
  acts_toward :: "sys \<Rightarrow> st \<Rightarrow> bool"   \<comment> \<open>s acts so as to bring c about\<close>
  senses      :: "sys \<Rightarrow> sys \<Rightarrow> bool"  \<comment> \<open>e influences s through s's sensory states\<close>
  tracks      :: "sys \<Rightarrow> sys \<Rightarrow> bool"  \<comment> \<open>s's internal states carry (as-if) beliefs about e\<close>
  subsys      :: "sys \<Rightarrow> sys \<Rightarrow> bool"  \<comment> \<open>a is a proper part of w (blankets within blankets)\<close>

axiomatization where
  FR1: "blanket s \<and> persists s \<longrightarrow> conforms s" and
       \<comment> \<open>The free energy principle: whatever has a boundary and lasts can be described as minimising free energy.\<close>
  FR2: "persists s \<longrightarrow> blanket s" and
       \<comment> \<open>Nothing lasts as a thing without a boundary that marks it off.\<close>
  FR3: "infers s \<longrightarrow> conforms s" and
       \<comment> \<open>Literal inference is one way of conforming.  The converse is NOT assumed (PRS-42).\<close>
  FR4: "persists s \<and> settles s c \<longrightarrow> expects s c" and
       \<comment> \<open>Surprise is kept low: a lasting thing settles only in its characteristic states.  Idealised: really "with high probability".  With st and settles read widely (2026-12-16) this covers a thing that never comes to rest; the theory still cannot tell a resting point from a cycle, and says nothing of time-irreversibility.\<close>
  FR5: "conforms s \<and> active s \<and> expects s c \<longrightarrow> acts_toward s c" and
       \<comment> \<open>Active inference: a thing that can act, acts to make its expectations come true.\<close>
  FR6: "conforms s \<and> senses s e \<longrightarrow> tracks s e" and
       \<comment> \<open>Perceptual inference: what a conforming thing senses, its internal states come to track.\<close>
  FR7a: "\<not> subsys x x" and
  FR7b: "subsys x y \<and> subsys y z \<longrightarrow> subsys x z" and
       \<comment> \<open>Blankets nest.\<close>
  FR8: "a \<noteq> b \<and> persists a \<and> persists b \<and> tracks a b \<and> tracks b a
          \<longrightarrow> (\<exists>w. subsys a w \<and> subsys b w \<and> blanket w \<and> persists w)"
       \<comment> \<open>Mutual modelling makes a whole: two lasting things that track each other are parts of a larger lasting thing (PRS-06).  The weakest of my readings.\<close>

section \<open>Consistency (nitpick must find a model, or the build fails)\<close>

lemma True nitpick[satisfy, user_axioms, card sys = 1, card st = 1, expect = genuine] oops
lemma "\<exists>a b. a \<noteq> b \<and> persists a \<and> persists b \<and> tracks a b \<and> tracks b a"  \<comment> \<open>a duet can exist; it needs a third thing, the whole\<close>
  nitpick[satisfy, user_axioms, card sys = 3, card st = 1, expect = genuine] oops

section \<open>What follows\<close>

theorem lasting_things_conform:
  "persists s \<longrightarrow> conforms s"
  using FR1 FR2 by blast

theorem prediction_fulfilled:  \<comment> \<open>a lasting, active thing works toward every state it expects\<close>
  "persists s \<and> active s \<and> expects s c \<longrightarrow> acts_toward s c"
  using FR1 FR2 FR5 by blast

theorem sensing_is_tracking:
  "persists s \<and> senses s e \<longrightarrow> tracks s e"
  using FR1 FR2 FR6 by blast

theorem duet:  \<comment> \<open>mutual trackers belong to a whole that the principle describes in turn\<close>
  "a \<noteq> b \<and> persists a \<and> persists b \<and> tracks a b \<and> tracks b a
     \<longrightarrow> (\<exists>w. subsys a w \<and> subsys b w \<and> conforms w)"
  by (metis FR1 FR8)

theorem any_two_that_sense_each_other:
  \<comment> \<open>WARNING, possibly too strong: any two lasting things that merely sense each other (earth and moon) come out as parts of one FEP-describable thing.  It follows from FR6 with FR8; if it is wrong, one of them is.\<close>
  "a \<noteq> b \<and> persists a \<and> persists b \<and> senses a b \<and> senses b a
     \<longrightarrow> (\<exists>w. subsys a w \<and> subsys b w \<and> conforms w)"
  by (metis FR1 FR2 FR6 FR8)

section \<open>What does NOT follow (nitpick must find a countermodel)\<close>

lemma "conforms s \<longrightarrow> infers s"   \<comment> \<open>the "as if" deflation: describable as inferring is not inferring (PRS-42)\<close>
  nitpick[user_axioms, card sys = 1, card st = 1, expect = genuine] oops
lemma "conforms s \<longrightarrow> active s"   \<comment> \<open>inert things conform too: the "rocks" objection, which Friston accepts\<close>
  nitpick[user_axioms, card sys = 1, card st = 1, expect = genuine] oops
lemma "blanket s \<longrightarrow> persists s"  \<comment> \<open>a boundary alone does not make a thing last\<close>
  nitpick[user_axioms, card sys = 1, card st = 1, expect = genuine] oops
lemma "tracks a b \<longrightarrow> tracks b a"  \<comment> \<open>modelling need not be mutual\<close>
  nitpick[user_axioms, card sys = 2, card st = 1, expect = genuine] oops

section \<open>Left open (satisfiable, and refutable)\<close>

lemma "(\<exists>s. conforms s) \<and> (\<forall>s. conforms s \<longrightarrow> infers s)"  \<comment> \<open>the literal reading is consistent with the principle ...\<close>
  nitpick[satisfy, user_axioms, card sys = 1, card st = 1, expect = genuine] oops
lemma "conforms s \<longrightarrow> persists s"  \<comment> \<open>... and whether everything describable this way lasts is not settled either.  PRS-79 states the principle for any multidimensional random dynamical system, wider than FR1's bounded and lasting things; FR1 is left as it is and this gap left open (Tom's ruling, 2026-12-16)\<close>
  nitpick[user_axioms, card sys = 1, card st = 1, expect = genuine] oops
lemma "(\<exists>s. conforms s) \<and> (\<forall>s. conforms s \<longrightarrow> persists s)"
  nitpick[satisfy, user_axioms, card sys = 1, card st = 1, expect = genuine] oops

end
