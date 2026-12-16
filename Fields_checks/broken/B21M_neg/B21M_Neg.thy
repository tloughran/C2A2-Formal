theory B21M_Neg
  imports C2A2_Formal.C2A2_Integration_MacIntyre C2A2_Formal.C2A2_Integration_Fields
begin

text \<open>Scratch check, 2026-12-14 (resume).  Do B2, B3, B7 (Loughran to
  MacIntyre) and B21 (Loughran to Fields) hold together, with Loughran's H3,
  Fields's own free lunch for the Whole, and the B3 antecedent instance that
  C2A2_Integration_MacIntyre already uses?  No new axiom.\<close>

lemma joint_M: \<comment> \<open>J-M1: all of it jointly satisfiable\<close>
  "observer_relative_lunch \<and> \<not> observer_relative_lunch \<and> (\<forall>f. FreeFor Whole f) \<and>
   (\<exists>t p A B. dual t p A B \<and> superior (tt t) (tm B) (tm A) \<and> \<not> superior (tt t) (tm A) (tm B))"
  nitpick[satisfy, user_axioms, card person = 1, card trad = 2, card doctrine = 1, card time = 1,
          card ag = 2, card goal = 2, card mtrad = 2, card mperson = 1, card problem = 1, card mtime = 1,
          card lform = 1, card fsys = 1, card fenv = 1, card fform = 2, card fproc = 1, card fobs = 1,
          card ftime = 1, expect = genuine] oops

lemma \<comment> \<open>J-M2: the joint does not force Loughran's H3\<close>
  "observer_relative_lunch"
  nitpick[user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 1,
          card ag = 1, card goal = 1, card mtrad = 1, card mperson = 1, card problem = 1, card mtime = 1,
          card lform = 1, card fsys = 1, card fenv = 1, card fform = 1, card fproc = 1, card fobs = 1,
          card ftime = 1, expect = genuine] oops

lemma \<comment> \<open>J-M3: MacIntyre's order says nothing about Fields time (B7 and B21 do not meet)\<close>
  "le t u \<longrightarrow> tf t = tf u"
  nitpick[user_axioms, card person = 1, card trad = 1, card doctrine = 1, card time = 2,
          card ag = 1, card goal = 1, card mtrad = 1, card mperson = 1, card problem = 1, card mtime = 2,
          card lform = 1, card fsys = 1, card fenv = 1, card fform = 1, card fproc = 1, card fobs = 1,
          card ftime = 2, expect = genuine] oops

end
