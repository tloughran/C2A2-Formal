theory C2A2_Integration_Carroll
  imports Levin Carroll
begin

text \<open>C2A2 v0.3 -- Carroll against Levin.  DRAFT by Claude, 2026-12-10.
  The bridges are hypotheses, stated as axioms so that everything resting on
  them is visible.  Numbered on from B13 (B10 is withdrawn and not reused).
  Tom accepted B14-B16 on 2026-12-10 (15:19).

  The point of this file: Levin says a coupled whole harnesses its parts
  toward goals no part can grasp.  Carroll says there is no downward causation
  that adds anything to the fundamental story (CA5).  Do they collide?

  Scope.  Levin's agents are mapped into Carroll's things from the start;
  Levin's goals only in the last section (B17-B19).  Cognitive light cones
  are NOT mapped: Carroll's theory, as formalized, has no counterpart.\<close>

consts
  ae :: "ag \<Rightarrow> ent"    \<comment> \<open>a Levin agent, seen as one of the things Carroll's vocabularies speak of\<close>

axiomatization where
  B14: "real (ae a)" and
       \<comment> \<open>Bridge: every Levin agent is real in Carroll's sense.\<close>
  B15: "part b a \<longrightarrow> \<not> fundamental (ae a)" and
       \<comment> \<open>Bridge: nothing that has an agent as a proper part is fundamental.\<close>
  B16: "joined b a \<longrightarrow> causes (ae a) (ae b)"
       \<comment> \<open>Bridge: harnessing is causal.  The whole makes a difference to each part coupled into it.\<close>

section \<open>Joint consistency\<close>

lemma "\<exists>a b. joined b a"   \<comment> \<open>a Levin collective can exist in Carroll's world\<close>
  nitpick[satisfy, user_axioms, card ag = 2, card goal = 1, card ent = 2, card voc = 2, card ptheory = 1, expect = genuine] oops

section \<open>What the integration yields\<close>

theorem agents_are_usefully_spoken_of:
  \<comment> \<open>by CA8, Carroll owes every Levin agent a useful vocabulary that speaks of it\<close>
  "\<exists>v. useful v \<and> speaks_of v (ae a)"
  using B14 CA8 by blast

theorem wholes_are_emergent:
  "part b a \<longrightarrow> real (ae a) \<and> \<not> fundamental (ae a) \<and> (\<exists>y. fundamental y \<and> fixed_by (ae a) y)"
  using B14 B15 CA4 by blast

theorem fundamental_agents_are_not_collectives:
  \<comment> \<open>if anything fundamental is an agent, it is not a collective agent\<close>
  "fundamental (ae a) \<longrightarrow> \<not> collective a"
  unfolding collective_def using B15 LV4a by blast

theorem top_down_causation_is_real:
  \<comment> \<open>the whole is a real, non-fundamental thing that makes a difference to its part\<close>
  "joined b a \<longrightarrow> real (ae a) \<and> \<not> fundamental (ae a) \<and> causes (ae a) (ae b)"
  using B14 B15 B16 LV4a by blast

theorem harnessing_a_fundamental_part_runs_through_the_base:
  \<comment> \<open>where the harnessed part is fundamental, the whole acts on it only through the whole's own fundamental base\<close>
  "joined b a \<and> fundamental (ae b)
     \<longrightarrow> (\<exists>z. fundamental z \<and> fixed_by (ae a) z \<and> causes z (ae b))"
  using B15 B16 LV4a CA5 by blast

section \<open>The main finding: CA5 is silent where the part is not fundamental\<close>

text \<open>Levin's own cases are wholes harnessing cells, and a cell is not
  fundamental.  CA5 restricts only what a higher-level thing does to a
  FUNDAMENTAL thing.  So, as Carroll is formalized here, a tissue may make a
  difference to a cell with nothing said about the fundamental level.\<close>

lemma "joined b a \<longrightarrow> (\<exists>z. fundamental z \<and> fixed_by (ae a) z \<and> causes z (ae b))"
  nitpick[user_axioms, card ag = 2, card goal = 1, card ent = 2, card voc = 2, card ptheory = 1, expect = genuine] oops

section \<open>A stronger closure, tested as an unassumed hypothesis\<close>

text \<open>"Closed everywhere": whenever a non-fundamental thing x makes a
  difference to y, a fundamental base of x makes a difference to y itself (if
  y is fundamental) or to a fundamental base of y.  This is NOT an axiom of
  Carroll.thy.  The checks show the joint theory neither delivers it nor
  excludes it, and the theorem shows what it would add.\<close>

definition closed_everywhere :: bool where
  "closed_everywhere \<equiv> \<forall>x y. causes x y \<and> \<not> fundamental x \<longrightarrow>
     (\<exists>z w. fundamental z \<and> fixed_by x z \<and> fundamental w \<and> (w = y \<or> fixed_by y w) \<and> causes z w)"

lemma "closed_everywhere \<and> (\<exists>a b. joined b a)"   \<comment> \<open>Levin's harnessing is compatible with the stronger closure\<close>
  nitpick[satisfy, user_axioms, card ag = 2, card goal = 1, card ent = 2, card voc = 2, card ptheory = 1, expect = genuine] oops
lemma "closed_everywhere"   \<comment> \<open>... but the stronger closure does not follow\<close>
  nitpick[user_axioms, card ag = 2, card goal = 1, card ent = 2, card voc = 2, card ptheory = 1, expect = genuine] oops

theorem under_strong_closure_all_harnessing_has_a_base_story:
  "closed_everywhere \<and> joined b a \<longrightarrow>
     (\<exists>z w. fundamental z \<and> fixed_by (ae a) z \<and> fundamental w
            \<and> (w = ae b \<or> fixed_by (ae b) w) \<and> causes z w)"
  unfolding closed_everywhere_def using B15 B16 LV4a by blast

section \<open>The two-perspectives reading: mirrored, not caused (Tom, 2026-12-10)\<close>

text \<open>Tom: in conscious realist monism the stronger rule could hold with no
  causation implied.  Physics as an activity and agentic goal achievement as
  an activity would be two perspectives that correlate, each enduring in a
  stable history.  So the base-level relation is stated here as a separate,
  non-causal one.  Nothing links "accompanies" to "causes" except the one
  conditional theorem below.  Still Carroll's, and not yet examined from the
  monist side: "fixed_by".\<close>

consts
  accompanies :: "ent \<Rightarrow> ent \<Rightarrow> bool"
    \<comment> \<open>physics records a regular succession from z to w; no claim that z makes a difference to w\<close>

definition mirrored_everywhere :: bool where
  "mirrored_everywhere \<equiv> \<forall>x y. causes x y \<and> \<not> fundamental x \<longrightarrow>
     (\<exists>z w. fundamental z \<and> fixed_by x z \<and> fundamental w \<and> (w = y \<or> fixed_by y w) \<and> accompanies z w)"

lemma "mirrored_everywhere \<and> \<not> closed_everywhere \<and> (\<exists>a b. joined b a)"
  \<comment> \<open>harnessing can be mirrored at the base without being caused at the base\<close>
  nitpick[satisfy, user_axioms, card ag = 2, card goal = 1, card ent = 2, card voc = 2, card ptheory = 1, expect = genuine] oops

theorem causal_closure_is_one_way_of_being_mirrored:
  \<comment> \<open>IF every causal link is also a regular succession, Carroll's stronger closure is a special case of mirroring\<close>
  "closed_everywhere \<and> (\<forall>z w. causes z w \<longrightarrow> accompanies z w) \<longrightarrow> mirrored_everywhere"
  unfolding closed_everywhere_def mirrored_everywhere_def by blast

section \<open>Left open: goal-pursuit at the fundamental level\<close>

text \<open>Levin's LV1 ("no agent sits at zero") is not assumed.  Carroll's CA6 says
  consciousness is not fundamental but says nothing about pursuing goals.  So
  the joint theory neither forbids nor requires a fundamental goal-pursuer.\<close>

lemma "pursues a g \<longrightarrow> \<not> fundamental (ae a)"   \<comment> \<open>not derivable: a fundamental goal-pursuer is not excluded\<close>
  nitpick[user_axioms, card ag = 1, card goal = 1, card ent = 1, card voc = 1, card ptheory = 1, expect = genuine] oops
lemma "(\<exists>a b. joined b a) \<and> (\<forall>a g. pursues a g \<longrightarrow> \<not> fundamental (ae a))"   \<comment> \<open>... and excluding one is consistent\<close>
  nitpick[satisfy, user_axioms, card ag = 2, card goal = 1, card ent = 2, card voc = 2, card ptheory = 1, expect = genuine] oops

section \<open>Why is agential talk so effective?  (Tom's challenge, 2026-12-10)\<close>

text \<open>Tom: Carroll owes an explanation for the otherwise unreasonable
  effectiveness of Levin-like research programs.  Carroll's theory says that
  what useful talk speaks of is real; it does not say why a way of talking is
  useful.  This section maps Levin's goals into Carroll's world, names Levin's
  way of talking as one of Carroll's vocabularies (bridges B17-B19, agreed by
  Tom as worded, 2026-12-10 17:42), and then states the dispute as NAMED ASSUMPTIONS (E1-E4),
  none of them an axiom.  Everything above this line was checked without
  B17-B19.\<close>

consts
  ge        :: "goal \<Rightarrow> ent"   \<comment> \<open>a Levin goal, seen as one of the things Carroll's vocabularies speak of\<close>
  agential  :: "voc"             \<comment> \<open>Levin's way of talking: agents, goals, pursuit, harnessing\<close>
  reduction :: "ptheory"         \<comment> \<open>the proposal that the Core Theory accounts for the success of agential talk\<close>
  accounted_from :: "voc \<Rightarrow> voc \<Rightarrow> bool"
    \<comment> \<open>IN PRINCIPLE: v's successes could be derived from w\<close>
  delivered_from :: "voc \<Rightarrow> voc \<Rightarrow> bool"
    \<comment> \<open>IN PRACTICE: v's predictions and interventions have actually been obtained from w\<close>

axiomatization where
  B17: "useful agential" and
       \<comment> \<open>Bridge: Levin's way of talking is accurate and predictive in its domain.\<close>
  B18: "speaks_of agential (ae a)" and
       \<comment> \<open>Bridge: it speaks of every Levin agent.\<close>
  B19: "pursues a g \<longrightarrow> speaks_of agential (ge g)"
       \<comment> \<open>Bridge: it speaks of every goal that some agent pursues.\<close>

lemma "\<exists>a b. joined b a"   \<comment> \<open>still jointly consistent, with a collective\<close>
  nitpick[satisfy, user_axioms, card ag = 2, card goal = 1, card ent = 2, card voc = 2, card ptheory = 1, expect = genuine] oops

theorem pursued_goals_are_real:
  \<comment> \<open>on Carroll's own terms, a goal that an agent pursues is real\<close>
  "pursues a g \<longrightarrow> real (ge g)"
  using B17 B19 CA3 by blast

theorem agential_talk_is_not_fundamental_talk:
  \<comment> \<open>wherever there is a collective, Levin's way of talking speaks of something the fundamental theory does not.
     Until the CA1 split (2026-12-16) this read "agential \<noteq> core" under the name agential_talk_is_not_core_talk.\<close>
  "collective a \<longrightarrow> agential \<noteq> fund"
  unfolding collective_def using B15 B18 LV4a CA1 by metis

lemma "collective a \<longrightarrow> agential \<noteq> core"   \<comment> \<open>CA1 split: the older statement no longer follows; the Core Theory may speak of things that are not fundamental\<close>
  nitpick[user_axioms, card ag = 2, card goal = 1, card ent = 2, card voc = 2, card ptheory = 1, expect = genuine] oops

definition in_principle :: bool where
  \<comment> \<open>E1 (Carroll): the success of every useful way of talking could be derived from the Core Theory\<close>
  "in_principle \<equiv> \<forall>v. useful v \<longrightarrow> accounted_from v core"

definition gains_not_delivered :: bool where
  \<comment> \<open>E2 (Tom): what agential talk predicts and controls has not actually been obtained from the Core Theory\<close>
  "gains_not_delivered \<equiv> \<not> delivered_from agential core"

definition principle_is_enough :: bool where
  \<comment> \<open>E3: whatever could in principle be derived counts as delivered\<close>
  "principle_is_enough \<equiv> \<forall>v w. accounted_from v w \<longrightarrow> delivered_from v w"

definition standard_applies_to_itself :: bool where
  \<comment> \<open>E4: Carroll's standard (CA7) applies to the reduction claim; its tangible gains would be the delivery\<close>
  "standard_applies_to_itself \<equiv> gains reduction \<longrightarrow> delivered_from agential core"

theorem collision_over_effectiveness:
  \<comment> \<open>Carroll's promise and Tom's observation contradict each other only if a promise counts as delivery\<close>
  "in_principle \<and> gains_not_delivered \<and> principle_is_enough \<longrightarrow> False"
  unfolding in_principle_def gains_not_delivered_def principle_is_enough_def
  using B17 by blast

theorem by_his_own_standard_the_reduction_is_not_yet_warranted:
  "standard_applies_to_itself \<and> gains_not_delivered \<longrightarrow> \<not> warranted reduction"
  unfolding standard_applies_to_itself_def gains_not_delivered_def
  using CA7 by blast

text \<open>Each pair of the three colliding assumptions can hold together, and
  without E2 the reduction may be warranted.\<close>

lemma "in_principle \<and> gains_not_delivered \<and> (\<exists>a b. joined b a)"
  nitpick[satisfy, user_axioms, card ag = 2, card goal = 1, card ent = 2, card voc = 2, card ptheory = 1, expect = genuine] oops
lemma "in_principle \<and> principle_is_enough \<and> (\<exists>a b. joined b a)"
  nitpick[satisfy, user_axioms, card ag = 2, card goal = 1, card ent = 2, card voc = 2, card ptheory = 1, expect = genuine] oops
lemma "gains_not_delivered \<and> principle_is_enough \<and> (\<exists>a b. joined b a)"
  nitpick[satisfy, user_axioms, card ag = 2, card goal = 1, card ent = 2, card voc = 2, card ptheory = 1, expect = genuine] oops
lemma "\<not> warranted reduction"   \<comment> \<open>not derivable outright: the file does not rule against Carroll\<close>
  nitpick[user_axioms, card ag = 1, card goal = 1, card ent = 1, card voc = 1, card ptheory = 1, expect = genuine] oops

end
