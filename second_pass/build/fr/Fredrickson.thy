theory Fredrickson
  imports Main
begin

text \<open>C2A2 -- Barbara Fredrickson: broaden-and-build and positivity resonance.
  DRAFT, 11th of the 15 thinkers.  First drafted in a cloud session without
  Isabelle (Fredrickson_draft.thy, kept unchanged beside this file); names
  matched to the house vocabulary and checked by Isabelle on the Mini on
  2026-12-13.  LogiKEy style: plain HOL, axioms stated openly.  Sources: her
  C2A2 wiki page and prs_triplets.md (PRS ids in the comments are the
  draft's; the PRS-Formal links map has NOT been updated for this file).
  Every axiom is a reading of her, not her wording.  The retracted Losada
  "positivity ratio" is deliberately absent.

  Not formalized: broaden-and-build as a statistical tendency (stated here
  as strict implication); resonance in groups; degrees of resonance; the
  cost of attunement; loneliness effects.

  Optional hypotheses, stated as definitions and never assumed: FRH1
  vagal_marker, FRH2 upward_spiral.  (The draft called them H1 and H2;
  renamed because H1-H4 are Hoffman's named assumptions.)

  Model checks.  Time is nat and every axiom quantifies over all of it, so
  Nitpick finds no model at all, not even a potentially spurious one, for
  any card setting (checked 2026-12-13).  So the axioms are stated ONCE, as
  the predicate fr_model applied to the constants (axiom FR), and FR1a-FR6
  are derived from it under their usual names.  The models in the last
  section are then models of exactly the axioms.  RULE: a new axiom goes
  into fr_model, never into a second axiomatization; the ML check at the end
  of the file fails the build if this theory has any other axiom.\<close>

typedecl frag   \<comment> \<open>a person\<close>
type_synonym frtime = nat   \<comment> \<open>moments, in order (Loughran has a type time)\<close>

consts
  positive    :: "frag \<Rightarrow> frtime \<Rightarrow> bool"   \<comment> \<open>a is in a positive emotional state at t\<close>
  negative    :: "frag \<Rightarrow> frtime \<Rightarrow> bool"
  broad       :: "frag \<Rightarrow> frtime \<Rightarrow> bool"   \<comment> \<open>a's attentional scope is broadened at t\<close>
  narrow      :: "frag \<Rightarrow> frtime \<Rightarrow> bool"
  level       :: "frag \<Rightarrow> frtime \<Rightarrow> nat"    \<comment> \<open>a's stock of durable personal resources\<close>
  shared_pos  :: "frag \<Rightarrow> frag \<Rightarrow> frtime \<Rightarrow> bool"   \<comment> \<open>channel 1: shared positive affect\<close>
  synchrony   :: "frag \<Rightarrow> frag \<Rightarrow> frtime \<Rightarrow> bool"   \<comment> \<open>channel 2: behavioural/biological synchrony\<close>
  mutual_care :: "frag \<Rightarrow> frag \<Rightarrow> frtime \<Rightarrow> bool"   \<comment> \<open>channel 3: mutual care\<close>
  practice    :: "frag \<Rightarrow> frtime \<Rightarrow> bool"   \<comment> \<open>e.g. loving-kindness meditation\<close>
  capacity    :: "frag \<Rightarrow> frtime \<Rightarrow> bool"   \<comment> \<open>capacity to attune to another\<close>
  high_vagal  :: "frag \<Rightarrow> frtime \<Rightarrow> bool"   \<comment> \<open>high cardiac vagal tone\<close>

definition resonance :: "frag \<Rightarrow> frag \<Rightarrow> frtime \<Rightarrow> bool" where
  \<comment> \<open>Positivity resonance, the micro-moment of love: all three channels at once (Love 2.0; one latent construct, PRS-23, 39)\<close>
  "resonance a b t \<equiv> a \<noteq> b \<and> shared_pos a b t \<and> synchrony a b t \<and> mutual_care a b t"

definition fr_model ::
  "('p \<Rightarrow> nat \<Rightarrow> bool) \<Rightarrow> ('p \<Rightarrow> nat \<Rightarrow> bool) \<Rightarrow> ('p \<Rightarrow> nat \<Rightarrow> bool) \<Rightarrow> ('p \<Rightarrow> nat \<Rightarrow> bool) \<Rightarrow>
   ('p \<Rightarrow> nat \<Rightarrow> nat) \<Rightarrow> ('p \<Rightarrow> 'p \<Rightarrow> nat \<Rightarrow> bool) \<Rightarrow> ('p \<Rightarrow> 'p \<Rightarrow> nat \<Rightarrow> bool) \<Rightarrow>
   ('p \<Rightarrow> 'p \<Rightarrow> nat \<Rightarrow> bool) \<Rightarrow> ('p \<Rightarrow> nat \<Rightarrow> bool) \<Rightarrow> ('p \<Rightarrow> nat \<Rightarrow> bool) \<Rightarrow> bool" where
  "fr_model Pos Neg Br Nar Lev SP Syn MC Pr Cap \<equiv>
   \<forall>a b t.
     \<comment> \<open>FR1a-c.  Broaden: positive states broaden, negative states narrow, and the two exclude each other\<close>
     (Pos a t \<longrightarrow> Br a t) \<and>
     (Neg a t \<longrightarrow> Nar a t) \<and>
     \<not> (Br a t \<and> Nar a t) \<and>
     \<comment> \<open>FR2a-b.  Build: resources are durable, and a broadened moment adds to them.  PRS-01\<close>
     Lev a t \<le> Lev a (Suc t) \<and>
     (Br a t \<longrightarrow> Lev a t < Lev a (Suc t)) \<and>
     \<comment> \<open>FR3.  Shared positive affect is positive affect in each party\<close>
     (SP a b t \<longrightarrow> Pos a t \<and> Pos b t) \<and>
     \<comment> \<open>FR4a-c.  The three channels are symmetric\<close>
     (SP a b t \<longrightarrow> SP b a t) \<and>
     (Syn a b t \<longrightarrow> Syn b a t) \<and>
     (MC a b t \<longrightarrow> MC b a t) \<and>
     \<comment> \<open>FR5-6.  Love is learnable: practice raises the capacity to attune, and resonance needs it in both\<close>
     (Pr a t \<longrightarrow> Cap a (Suc t)) \<and>
     (SP a b t \<longrightarrow> Cap a t \<and> Cap b t)"

axiomatization where
  FR: "fr_model positive negative broad narrow level shared_pos synchrony mutual_care practice capacity"

lemma FR1a: "positive a t \<longrightarrow> broad a t"                          using FR unfolding fr_model_def by simp
lemma FR1b: "negative a t \<longrightarrow> narrow a t"                         using FR unfolding fr_model_def by simp
lemma FR1c: "\<not> (broad a t \<and> narrow a t)"                         using FR unfolding fr_model_def by simp
lemma FR2a: "level a t \<le> level a (Suc t)"                          using FR unfolding fr_model_def by simp
lemma FR2b: "broad a t \<longrightarrow> level a t < level a (Suc t)"          using FR unfolding fr_model_def by simp
lemma FR3:  "shared_pos a b t \<longrightarrow> positive a t \<and> positive b t"    using FR unfolding fr_model_def by simp
lemma FR4a: "shared_pos a b t \<longrightarrow> shared_pos b a t"               using FR unfolding fr_model_def by simp
lemma FR4b: "synchrony a b t \<longrightarrow> synchrony b a t"                 using FR unfolding fr_model_def by simp
lemma FR4c: "mutual_care a b t \<longrightarrow> mutual_care b a t"             using FR unfolding fr_model_def by simp
lemma FR5:  "practice a t \<longrightarrow> capacity a (Suc t)"                using FR unfolding fr_model_def by simp
lemma FR6:  "shared_pos a b t \<longrightarrow> capacity a t \<and> capacity b t"   using FR unfolding fr_model_def by simp

section \<open>Optional hypotheses (premises, not axioms)\<close>

definition vagal_marker :: bool where     \<comment> \<open>FRH1.  Wiki open question 1; the evidence for the vagal link is disputed\<close>
  "vagal_marker \<equiv> \<forall>a t. capacity a t \<longleftrightarrow> high_vagal a t"

definition upward_spiral :: bool where    \<comment> \<open>FRH2.  Resonance in one moment brings capacity in the next\<close>
  "upward_spiral \<equiv> \<forall>a b t. resonance a b t \<longrightarrow> capacity a (Suc t)"

section \<open>What follows\<close>

theorem resonance_broadens_both:   \<comment> \<open>draft T1\<close>
  "resonance a b t \<longrightarrow> broad a t \<and> broad b t"
  unfolding resonance_def by (metis FR1a FR3)

theorem resonance_is_mutual:   \<comment> \<open>draft T2\<close>
  "resonance a b t \<longrightarrow> resonance b a t"
  unfolding resonance_def by (metis FR4a FR4b FR4c)

theorem resources_never_fall:   \<comment> \<open>draft T3\<close>
  "t \<le> t' \<longrightarrow> level a t \<le> level a t'"
  by (metis FR2a lift_Suc_mono_le)

theorem resonance_builds_both:   \<comment> \<open>draft T4\<close>
  "resonance a b t \<longrightarrow> level a t < level a (Suc t) \<and> level b t < level b (Suc t)"
  using resonance_broadens_both FR2b by blast

theorem valence_exclusive:   \<comment> \<open>draft T5\<close>
  "\<not> (positive a t \<and> negative a t)"
  by (metis FR1a FR1b FR1c)

theorem grief_is_not_resonance:   \<comment> \<open>draft T6: the boundary-test stake (Rohr's witnessed grief, PRS-36..38)\<close>
  "negative a t \<longrightarrow> \<not> resonance a b t"
  unfolding resonance_def by (metis FR3 valence_exclusive)

theorem resonance_needs_capacity_in_both:   \<comment> \<open>draft T7\<close>
  "resonance a b t \<longrightarrow> capacity a t \<and> capacity b t"
  unfolding resonance_def by (metis FR6)

theorem resonance_means_high_vagal_given_FRH1:   \<comment> \<open>draft T8\<close>
  "vagal_marker \<and> resonance a b t \<longrightarrow> high_vagal a t \<and> high_vagal b t"
  unfolding vagal_marker_def by (metis resonance_needs_capacity_in_both)

theorem the_positive_are_not_narrowed:   \<comment> \<open>second pass 2026-12-15 (FR-T1).  PRS-55, the moment only; its "loosening habits over time" does not follow\<close>
  "positive a t \<longrightarrow> \<not> narrow a t"
  using FR1a FR1c by blast

theorem resonance_narrows_neither:   \<comment> \<open>second pass 2026-12-15 (FR-T1).  PRS-55\<close>
  "resonance a b t \<longrightarrow> \<not> narrow a t \<and> \<not> narrow b t"
  using resonance_broadens_both FR1c by blast

section \<open>Models (each lemma must prove, or the build fails)\<close>

text \<open>Each lemma gives a concrete model, with two people (bool) and nat time,
  of fr_model, which is exactly the axioms (FR).  M1 shows the axioms are
  consistent; for M2-M7 the claim the draft tested fails in the model.\<close>

lemma M1_consistent:   \<comment> \<open>nothing happens; resources stay at 0\<close>
  "let Pos = (\<lambda>(a::bool) (t::nat). False);
       Neg = (\<lambda>(a::bool) (t::nat). False);
       Br = (\<lambda>(a::bool) (t::nat). False);
       Nar = (\<lambda>(a::bool) (t::nat). False);
       lev = (\<lambda>(a::bool) (t::nat). (0::nat));
       SP = (\<lambda>(a::bool) (b::bool) (t::nat). False);
       Syn = (\<lambda>(a::bool) (b::bool) (t::nat). False);
       MC = (\<lambda>(a::bool) (b::bool) (t::nat). False);
       Pr = (\<lambda>(a::bool) (t::nat). False);
       Cap = (\<lambda>(a::bool) (t::nat). False);
       HV = (\<lambda>(a::bool) (t::nat). False)
   in fr_model Pos Neg Br Nar lev SP Syn MC Pr Cap"
  unfolding fr_model_def Let_def by simp

lemma M2_broad_not_only_positive:   \<comment> \<open>always broadened, never positive; resources = t\<close>
  "let Pos = (\<lambda>(a::bool) (t::nat). False);
       Neg = (\<lambda>(a::bool) (t::nat). False);
       Br = (\<lambda>(a::bool) (t::nat). True);
       Nar = (\<lambda>(a::bool) (t::nat). False);
       lev = (\<lambda>(a::bool) (t::nat). (t::nat));
       SP = (\<lambda>(a::bool) (b::bool) (t::nat). False);
       Syn = (\<lambda>(a::bool) (b::bool) (t::nat). False);
       MC = (\<lambda>(a::bool) (b::bool) (t::nat). False);
       Pr = (\<lambda>(a::bool) (t::nat). False);
       Cap = (\<lambda>(a::bool) (t::nat). False);
       HV = (\<lambda>(a::bool) (t::nat). False)
   in fr_model Pos Neg Br Nar lev SP Syn MC Pr Cap \<and> \<not> (\<forall>a t. Br a t \<longrightarrow> Pos a t)"
  unfolding fr_model_def Let_def by simp

lemma M3_growth_without_resonance:   \<comment> \<open>always broadened, resources = t, no channel ever open\<close>
  "let Pos = (\<lambda>(a::bool) (t::nat). False);
       Neg = (\<lambda>(a::bool) (t::nat). False);
       Br = (\<lambda>(a::bool) (t::nat). True);
       Nar = (\<lambda>(a::bool) (t::nat). False);
       lev = (\<lambda>(a::bool) (t::nat). (t::nat));
       SP = (\<lambda>(a::bool) (b::bool) (t::nat). False);
       Syn = (\<lambda>(a::bool) (b::bool) (t::nat). False);
       MC = (\<lambda>(a::bool) (b::bool) (t::nat). False);
       Pr = (\<lambda>(a::bool) (t::nat). False);
       Cap = (\<lambda>(a::bool) (t::nat). False);
       HV = (\<lambda>(a::bool) (t::nat). False)
   in fr_model Pos Neg Br Nar lev SP Syn MC Pr Cap \<and> \<not> (\<forall>a t. lev a t < lev a (Suc t) \<longrightarrow> (\<exists>b. a \<noteq> b \<and> SP a b t \<and> Syn a b t \<and> MC a b t))"
  unfolding fr_model_def Let_def by simp

lemma M4_solitary_positive:   \<comment> \<open>always positive and broadened, resources = t, no channel ever open\<close>
  "let Pos = (\<lambda>(a::bool) (t::nat). True);
       Neg = (\<lambda>(a::bool) (t::nat). False);
       Br = (\<lambda>(a::bool) (t::nat). True);
       Nar = (\<lambda>(a::bool) (t::nat). False);
       lev = (\<lambda>(a::bool) (t::nat). (t::nat));
       SP = (\<lambda>(a::bool) (b::bool) (t::nat). False);
       Syn = (\<lambda>(a::bool) (b::bool) (t::nat). False);
       MC = (\<lambda>(a::bool) (b::bool) (t::nat). False);
       Pr = (\<lambda>(a::bool) (t::nat). False);
       Cap = (\<lambda>(a::bool) (t::nat). False);
       HV = (\<lambda>(a::bool) (t::nat). False)
   in fr_model Pos Neg Br Nar lev SP Syn MC Pr Cap \<and> \<not> (\<forall>a t. Pos a t \<longrightarrow> (\<exists>b. a \<noteq> b \<and> SP a b t \<and> Syn a b t \<and> MC a b t))"
  unfolding fr_model_def Let_def by simp

lemma M5_FRH1_not_forced:   \<comment> \<open>everyone always has the capacity; no one has high vagal tone\<close>
  "let Pos = (\<lambda>(a::bool) (t::nat). False);
       Neg = (\<lambda>(a::bool) (t::nat). False);
       Br = (\<lambda>(a::bool) (t::nat). False);
       Nar = (\<lambda>(a::bool) (t::nat). False);
       lev = (\<lambda>(a::bool) (t::nat). (0::nat));
       SP = (\<lambda>(a::bool) (b::bool) (t::nat). False);
       Syn = (\<lambda>(a::bool) (b::bool) (t::nat). False);
       MC = (\<lambda>(a::bool) (b::bool) (t::nat). False);
       Pr = (\<lambda>(a::bool) (t::nat). False);
       Cap = (\<lambda>(a::bool) (t::nat). True);
       HV = (\<lambda>(a::bool) (t::nat). False)
   in fr_model Pos Neg Br Nar lev SP Syn MC Pr Cap \<and> \<not> (\<forall>a t. Cap a t \<longleftrightarrow> HV a t)"
  unfolding fr_model_def Let_def by simp

lemma M6_FRH2_not_forced:   \<comment> \<open>the two people resonate at moment 0 only, with capacity at 0 only\<close>
  "let Pos = (\<lambda>(a::bool) (t::nat). t = 0);
       Neg = (\<lambda>(a::bool) (t::nat). False);
       Br = (\<lambda>(a::bool) (t::nat). t = 0);
       Nar = (\<lambda>(a::bool) (t::nat). False);
       lev = (\<lambda>(a::bool) (t::nat). (if t = 0 then 0 else 1::nat));
       SP = (\<lambda>(a::bool) (b::bool) (t::nat). t = 0);
       Syn = (\<lambda>(a::bool) (b::bool) (t::nat). t = 0);
       MC = (\<lambda>(a::bool) (b::bool) (t::nat). t = 0);
       Pr = (\<lambda>(a::bool) (t::nat). False);
       Cap = (\<lambda>(a::bool) (t::nat). t = 0);
       HV = (\<lambda>(a::bool) (t::nat). False)
   in fr_model Pos Neg Br Nar lev SP Syn MC Pr Cap \<and> \<not> (\<forall>a b t. (a \<noteq> b \<and> SP a b t \<and> Syn a b t \<and> MC a b t) \<longrightarrow> Cap a (Suc t))"
  unfolding fr_model_def Let_def by auto

lemma M7_practice_not_enough:   \<comment> \<open>everyone always practises and has the capacity; no channel ever open\<close>
  "let Pos = (\<lambda>(a::bool) (t::nat). False);
       Neg = (\<lambda>(a::bool) (t::nat). False);
       Br = (\<lambda>(a::bool) (t::nat). False);
       Nar = (\<lambda>(a::bool) (t::nat). False);
       lev = (\<lambda>(a::bool) (t::nat). (0::nat));
       SP = (\<lambda>(a::bool) (b::bool) (t::nat). False);
       Syn = (\<lambda>(a::bool) (b::bool) (t::nat). False);
       MC = (\<lambda>(a::bool) (b::bool) (t::nat). False);
       Pr = (\<lambda>(a::bool) (t::nat). True);
       Cap = (\<lambda>(a::bool) (t::nat). True);
       HV = (\<lambda>(a::bool) (t::nat). False)
   in fr_model Pos Neg Br Nar lev SP Syn MC Pr Cap \<and> \<not> (\<forall>a t. Pr a t \<longrightarrow> (\<exists>b. a \<noteq> b \<and> SP a b (Suc t) \<and> Syn a b (Suc t) \<and> MC a b (Suc t)))"
  unfolding fr_model_def Let_def by simp

section \<open>Axiom check (keep this last)\<close>

ML \<open>
  (* Fail the build if this theory has any axiom other than FR (definitions and the
     arity axiom that typedecl adds are not counted). *)
  let
    val thy = \<^theory>;
    val own = Theory.all_axioms_of thy |> map fst
      |> filter (fn n => Long_Name.qualifier n = Context.theory_base_name thy)
      |> filter_out (fn n => String.isSuffix "_def" n orelse String.isSuffix "_def_raw" n
                         orelse String.isPrefix "arity_" (Long_Name.base_name n));
    val _ = writeln ("Own axioms, definitions excluded: " ^ commas own);
  in
    if own = [Context.theory_base_name thy ^ ".FR"] then ()
    else error ("Axioms other than FR: " ^ commas own)
  end
\<close>

end
