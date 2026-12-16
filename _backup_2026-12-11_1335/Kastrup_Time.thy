theory Kastrup_Time
  imports Kastrup
begin

text \<open>C2A2 v0.3 -- Kastrup, with a language of before and after.  DRAFT by
  Claude, 2026-12-10, at Tom's word (18:33; see `Hoffman_Time.thy`).  A
  separate file, so `Kastrup.thy` and what is built on it stay as they were.
  The times are an order of before and after for an alter, not positions in
  physical spacetime.  Nothing below is Kastrup's wording.

  New vocabulary: an alter perceiving an appearance at a time; an alter
  sharing directly in another mind's activity at a time (the dissociative
  boundary open toward that mind); an alter's reach at a time (its limited
  perspective); a loosening of the boundary.

  Dissociation itself (KA3) stays undated and yes-or-no: a loosened alter is
  still an alter.

  Tom, 2026-12-10 (18:50): "shares" may be fair, but direct access is a claim
  Kastrup need not make; it is a possible account of the difference between
  waking vision and DMT realization.  So nothing here asserts that sharing
  ever happens: KA8 only says what it would be.\<close>

typedecl ktime   \<comment> \<open>a stage in an alter's before-and-after\<close>

consts
  kle       :: "ktime \<Rightarrow> ktime \<Rightarrow> bool"        \<comment> \<open>t is no later than u\<close>
  perceives :: "ktime \<Rightarrow> kob \<Rightarrow> kob \<Rightarrow> bool"   \<comment> \<open>at t, the alter a has the appearance x in view\<close>
  shares    :: "ktime \<Rightarrow> kob \<Rightarrow> kob \<Rightarrow> bool"   \<comment> \<open>at t, the alter a shares directly in y's mental activity\<close>

axiomatization where
  KT1: "kle t t" and
  KT2: "kle t u \<and> kle u v \<longrightarrow> kle t v" and
  KA7: "perceives t a x \<longrightarrow> alter a \<and> physical x" and
       \<comment> \<open>Perceiving is what alters do, and what is perceived is physical: an appearance.\<close>
  KA8: "shares t a y \<longrightarrow> alter a \<and> kconscious y \<and> y \<noteq> a"
       \<comment> \<open>Sharing is an alter's direct access to another mind: Mind-at-Large or another alter.\<close>

definition kreach :: "ktime \<Rightarrow> kob \<Rightarrow> kob \<Rightarrow> bool" where
  \<comment> \<open>a's limited perspective at t: the minds it shares in, or whose appearance it perceives\<close>
  "kreach t a y \<equiv> shares t a y \<or> (\<exists>x. perceives t a x \<and> appearance_of x y)"

definition loosened :: "ktime \<Rightarrow> ktime \<Rightarrow> kob \<Rightarrow> bool" where
  \<comment> \<open>between t and u, a came to share in a mind it did not share in before\<close>
  "loosened t u a \<equiv> kle t u \<and> (\<exists>y. shares u a y \<and> \<not> shares t a y)"

section \<open>Consistency (nitpick must find a model, or the build fails)\<close>

lemma True nitpick[satisfy, user_axioms, card kob = 1, card ktime = 1, expect = genuine] oops
lemma "\<exists>t a. shares t a mal"   \<comment> \<open>an alter open to Mind-at-Large\<close>
  nitpick[satisfy, user_axioms, card kob = 2, card ktime = 1, expect = genuine] oops
lemma "\<exists>t u a y. loosened t u a \<and> alter y \<and> shares u a y"   \<comment> \<open>an episode: a boundary loosens toward another alter\<close>
  nitpick[satisfy, user_axioms, card kob = 3, card ktime = 2, expect = genuine] oops

section \<open>What follows\<close>

theorem only_alters_have_a_limited_view: "kreach t a y \<longrightarrow> alter a \<and> kconscious y"
  unfolding kreach_def using KA5 KA7 KA8 by blast

theorem another_alter_is_met_by_sharing_or_through_a_living_body:
  "kreach t a y \<and> alter y \<longrightarrow> shares t a y \<or> (\<exists>x. perceives t a x \<and> living x)"
  unfolding kreach_def using KA6 by blast

theorem met_with_no_living_body_in_view:
  \<comment> \<open>what an alter has in reach while perceiving no living body is either shared in directly, or is Mind-at-Large\<close>
  "kreach t a y \<and> \<not> (\<exists>x. perceives t a x \<and> living x) \<longrightarrow> shares t a y \<or> y = mal"
  unfolding kreach_def by (metis KA2 KA5 KA6)

theorem new_sharing_is_a_loosening:
  "kle t u \<and> shares u a y \<and> \<not> shares t a y \<longrightarrow> loosened t u a"
  unfolding loosened_def by blast

section \<open>What does NOT follow (nitpick must find a countermodel)\<close>

lemma "\<exists>t a y. shares t a y"   \<comment> \<open>nothing here says that any alter ever shares in another mind\<close>
  nitpick[user_axioms, card kob = 1, card ktime = 1, expect = genuine] oops
lemma "kreach t a y \<longrightarrow> shares t a y"   \<comment> \<open>ordinary perception reaches a mind without sharing in it\<close>
  nitpick[user_axioms, card kob = 3, card ktime = 1, expect = genuine] oops
lemma "kle t u \<and> shares t a y \<longrightarrow> shares u a y"   \<comment> \<open>a loosened boundary can close again\<close>
  nitpick[user_axioms, card kob = 2, card ktime = 2, expect = genuine] oops

end
