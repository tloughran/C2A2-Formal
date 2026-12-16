theory C2A2_Integration_Fields
  imports "C2A2_Formal.Loughran" "Cft.Fields_Anthropic_FEP_Time"
begin

text \<open>C2A2 -- Fields joined to Loughran by bridge B21 (Tom, 2026-12-14:
  "build B21").  DRAFT by Claude, 2026-12-14.  Bridges are hypotheses.
  Neither Loughran.thy nor the Fields files are changed.

  B21 is one-way, Loughran to Fields, and covers persons only.  A Loughran
  person is a Fields system that is a person; a Loughran time is a Fields
  time; a Loughran form is a Fields form.  If at t a form is not free for p
  and is agentic work for p, the same holds for p's system at the matching
  time and form.  Nothing runs back.  The forms map need not be onto, so
  Loughran's free_at_once does not carry over: Fields's FreeFor Whole stays
  Fields's own claim.  No order is put on ftime.

  What it is for: Loughran's H3 checked against Fields's axioms, which no
  standalone file can show (the MacIntyre tension in LF1).\<close>

consts
  pf :: "person \<Rightarrow> fsys"   \<comment> \<open>a Loughran person, seen as a Fields system\<close>
  tf :: "time \<Rightarrow> ftime"    \<comment> \<open>a Loughran time, seen as a stage of a Fields observer\<close>
  lf :: "lform \<Rightarrow> fform"   \<comment> \<open>a Loughran form, seen as a Fields form\<close>

axiomatization where
  B21a: "FPerson (pf p)" and
        \<comment> \<open>Bridge: Loughran's persons are among Fields's persons, hence systems.\<close>
  B21b: "\<not> free_for t p f \<Longrightarrow> \<not> FreeForAt (tf t) (pf p) (lf f)" and
        \<comment> \<open>Bridge, one-way: needing history for p carries over.\<close>
  B21c: "agentic_for t p f \<Longrightarrow> AgenticForAt (tf t) (pf p) (lf f)"
        \<comment> \<open>Bridge, one-way: agentic work for p carries over.\<close>

theorem loughran_lunch_gives_fields_persons_lunch:
  \<comment> \<open>Loughran's H3, with Fields's own free lunch for the whole, gives Fields's person case.\<close>
  "observer_relative_lunch \<Longrightarrow> (\<forall>f. FreeFor Whole f) \<Longrightarrow> ObserverRelativeLunchPersons"
  unfolding observer_relative_lunch_def ObserverRelativeLunchPersons_def
  using B21a B21b B21c by blast

corollary loughran_lunch_gives_fields_systems_lunch:
  "observer_relative_lunch \<Longrightarrow> (\<forall>f. FreeFor Whole f) \<Longrightarrow> ObserverRelativeLunchAt"
  using loughran_lunch_gives_fields_persons_lunch persons_case_gives_systems_case by blast

section \<open>Checks\<close>

lemma J1_joint_consistent:
  \<comment> \<open>M7 across the bridge: Loughran's H3 holds together with Fields's axioms, his H1 and H2, the timed H3 and B21.\<close>
  "\<not> (observer_relative_lunch \<and> ObserverRelativeLunchPersons \<and> Islands \<and> LocalSearch)"
  nitpick[user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, card lform = 1, card fsys = 1, card fenv = 1, card fform = 2, card fproc = 1, card fobs = 1, card ftime = 1, expect = genuine]
  oops

lemma J2_whole_does_not_carry_over:
  \<comment> \<open>One-way: Loughran's free lunch all at once does not give Fields's FreeFor Whole.\<close>
  "(\<forall>f. free_at_once f) \<Longrightarrow> (\<forall>f. FreeFor Whole f)"
  nitpick[user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, card lform = 1, card fsys = 1, card fenv = 1, card fform = 1, card fproc = 1, card fobs = 1, card ftime = 1, expect = genuine]
  oops

lemma J3_nothing_runs_back:
  \<comment> \<open>One-way: agentic work for p's system does not give agentic work for p in Loughran's terms.\<close>
  "AgenticForAt (tf t) (pf p) (lf f) \<Longrightarrow> agentic_for t p f"
  nitpick[user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, card lform = 1, card fsys = 1, card fenv = 1, card fform = 1, card fproc = 1, card fobs = 1, card ftime = 1, expect = genuine]
  oops

lemma J4_fields_lunch_not_forced_by_loughran:
  \<comment> \<open>Without Fields's own FreeFor Whole, Loughran's H3 does not give Fields's.\<close>
  "observer_relative_lunch \<Longrightarrow> ObserverRelativeLunchPersons"
  nitpick[user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1, card lform = 1, card fsys = 1, card fenv = 1, card fform = 2, card fproc = 1, card fobs = 1, card ftime = 1, expect = genuine]
  oops

end
