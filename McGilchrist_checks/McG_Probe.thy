theory McG_Probe imports McG.McGilchrist begin
lemma "\<exists>a x. attends a LH x"   \<comment> \<open>M5 as the note words it: nobody need ATTEND in LH\<close>
  nitpick[user_axioms, card mgag = 1, card mgob = 2, expect = genuine] oops
lemma "ai_system a \<longrightarrow> self_referring a"   \<comment> \<open>no axiom links AI to self-reference\<close>
  nitpick[user_axioms, card mgag = 1, card mgob = 2, expect = genuine] oops
end
