theory Wr_Probe imports Wr.Wright begin
lemma "\<exists>a c d. faithful_improv a c \<and> knows a d \<and> self_disclosing d \<and> resurrection \<and> \<not> consummated \<and> correct d \<and> invested a c \<and> \<not> wrtrue c"
  nitpick[satisfy, user_axioms, card wrag = 2, card wrclaim = 2, expect = genuine] oops
end
