theory Hoffman
  imports Main
begin

text \<open>C2A2 v0.3 -- Donald Hoffman: the interface theory of perception and
  conscious realism.  DRAFT by Claude, 2026-12-10.  LogiKEy style: plain HOL,
  axioms stated openly, nitpick for consistency and for countermodels.
  Sources: the C2A2 vault's Hoffman tradition wiki (overview, track-record
  table, PRS-01 to PRS-10, PRS-36, PRS-69); "The Case Against Reality" (2019),
  which I have not re-read for this draft.  Every axiom is my reading of
  Hoffman, not his wording, and none has been checked with him.

  Scope.  Spacetime objects as interface icons, conscious agents as the only
  fundamental things, Fitness-Beats-Truth, icons without causal powers,
  combination of agents, and the trace order.  NOT formalized: the Markov
  kernels and the trace kernel themselves, the eight conjectures, the
  derivation of quantum theory or of the amplituhedron, and "trace blankets
  subsume Markov blankets" (that belongs to a later integration with Friston).

  Limitation.  Fitness-Beats-Truth is a theorem of evolutionary game theory
  about probabilities.  Here it is a yes-or-no axiom (HO5).

  Note (added 2026-12-16, second pass; comment only).  icon_of and HO5 are
  glossed below with the word "perceptual".  The current conscious-agent
  formalism withdraws the division of an agent into perception, decision and
  action (PRS-29): an agent is a space of possible experiences with a single
  kernel.  Read "perceptual interface" as the agent's interface simply.\<close>

typedecl hob   \<comment> \<open>anything Hoffman's theory speaks of: conscious agents, and the items on their interfaces\<close>

consts
  cagent         :: "hob \<Rightarrow> bool"          \<comment> \<open>x is a conscious agent\<close>
  hconscious     :: "hob \<Rightarrow> bool"          \<comment> \<open>x has experience\<close>
  basic          :: "hob \<Rightarrow> bool"          \<comment> \<open>x is fundamental\<close>
  spatiotemporal :: "hob \<Rightarrow> bool"          \<comment> \<open>x is an object in space and time: a rock, a neuron, a particle\<close>
  icon_of        :: "hob \<Rightarrow> hob \<Rightarrow> bool"  \<comment> \<open>x is an icon on a's perceptual interface\<close>
  shaped         :: "hob \<Rightarrow> bool"          \<comment> \<open>a's perception was shaped by natural selection\<close>
  veridical      :: "hob \<Rightarrow> bool"          \<comment> \<open>a's perception shows reality as it is\<close>
  hcauses        :: "hob \<Rightarrow> hob \<Rightarrow> bool"  \<comment> \<open>x makes a difference to y\<close>
  combines       :: "hob \<Rightarrow> hob \<Rightarrow> hob \<Rightarrow> bool"  \<comment> \<open>a and b combine into c\<close>
  trace_of       :: "hob \<Rightarrow> hob \<Rightarrow> bool"  \<comment> \<open>a is a trace of b: b's dynamics seen only on a part of its states\<close>

axiomatization where
  HO1: "spatiotemporal x \<longrightarrow> (\<exists>a. cagent a \<and> icon_of x a)" and
       \<comment> \<open>Interface theory: every object in space and time is an icon on some conscious agent's interface.\<close>
  HO2: "icon_of x a \<longrightarrow> \<not> basic x" and
       \<comment> \<open>Icons are not fundamental.\<close>
  HO3: "basic x \<longleftrightarrow> cagent x" and
       \<comment> \<open>Conscious realism: the fundamental things are exactly the conscious agents.\<close>
  HO4: "hconscious x \<longleftrightarrow> cagent x" and
       \<comment> \<open>What has experience is exactly the conscious agents (so not their icons: PRS-69, this is not panpsychism).\<close>
  HO5: "shaped a \<longrightarrow> \<not> veridical a" and
       \<comment> \<open>Fitness beats truth: perception shaped by natural selection does not show reality as it is.\<close>
  HO6: "icon_of x a \<longrightarrow> \<not> hcauses x y" and
       \<comment> \<open>Icons have no causal powers.\<close>
  HO7: "combines a b c \<and> cagent a \<and> cagent b \<longrightarrow> cagent c" and
       \<comment> \<open>Conscious agents combine into conscious agents.\<close>
  HO8a: "trace_of a a" and
  HO8b: "trace_of a b \<and> trace_of b c \<longrightarrow> trace_of a c" and
  HO8:  "trace_of a b \<and> cagent b \<longrightarrow> cagent a"
       \<comment> \<open>The trace order: a trace of a conscious agent is a conscious agent.\<close>

section \<open>Consistency (nitpick must find a model, or the build fails)\<close>

lemma True nitpick[satisfy, user_axioms, card hob = 1, expect = genuine] oops
lemma "\<exists>x a. spatiotemporal x \<and> icon_of x a"   \<comment> \<open>a world with a spacetime object and its perceiver\<close>
  nitpick[satisfy, user_axioms, card hob = 2, expect = genuine] oops
lemma "\<exists>a b c. combines a b c \<and> cagent a \<and> cagent b \<and> c \<noteq> a \<and> hcauses a b"   \<comment> \<open>agents can combine, and can act on one another\<close>
  nitpick[satisfy, user_axioms, card hob = 2, expect = genuine] oops

section \<open>What follows\<close>

theorem spacetime_is_not_fundamental: "spatiotemporal x \<longrightarrow> \<not> basic x"
  using HO1 HO2 by blast

theorem spacetime_objects_have_no_experience:
  \<comment> \<open>a brain, as an object in space and time, is not what is conscious\<close>
  "spatiotemporal x \<longrightarrow> \<not> hconscious x"
  using HO1 HO2 HO3 HO4 by blast

theorem spacetime_objects_cause_nothing: "spatiotemporal x \<longrightarrow> \<not> hcauses x y"
  using HO1 HO6 by blast

theorem every_spacetime_object_has_a_conscious_fundamental_perceiver:
  "spatiotemporal x \<longrightarrow> (\<exists>a. basic a \<and> hconscious a \<and> icon_of x a)"
  using HO1 HO3 HO4 by blast

theorem nothing_fundamental_lacks_experience: "basic x \<longrightarrow> hconscious x"
  using HO3 HO4 by blast

theorem agents_at_every_scale_are_fundamental:
  \<comment> \<open>a combination of agents, and a trace of an agent, is as fundamental as any other agent\<close>
  "(combines a b c \<and> cagent a \<and> cagent b \<longrightarrow> basic c) \<and> (trace_of a b \<and> cagent b \<longrightarrow> basic a)"
  using HO3 HO7 HO8 by blast

theorem no_agent_is_anyones_icon: "cagent x \<longrightarrow> \<not> icon_of x a"
  using HO2 HO3 by blast

section \<open>What does NOT follow (nitpick must find a countermodel)\<close>

lemma "cagent a \<longrightarrow> \<not> veridical a"   \<comment> \<open>Fitness-Beats-Truth covers only perceivers shaped by selection\<close>
  nitpick[user_axioms, card hob = 1, expect = genuine] oops
lemma "trace_of a b \<or> trace_of b a"   \<comment> \<open>no universal order: two agents may be incomparable (PRS-36)\<close>
  nitpick[user_axioms, card hob = 2, expect = genuine] oops
lemma "\<exists>c. trace_of a c \<and> trace_of b c"   \<comment> \<open>two agents need not be traces of any common agent\<close>
  nitpick[user_axioms, card hob = 2, expect = genuine] oops
lemma "cagent a \<longrightarrow> (\<exists>x. spatiotemporal x \<and> icon_of x a)"   \<comment> \<open>an agent need not have a spacetime interface at all\<close>
  nitpick[user_axioms, card hob = 1, expect = genuine] oops
lemma "icon_of x a \<longrightarrow> spatiotemporal x"   \<comment> \<open>interfaces other than space and time are not excluded\<close>
  nitpick[user_axioms, card hob = 2, expect = genuine] oops

end
