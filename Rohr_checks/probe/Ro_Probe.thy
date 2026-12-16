theory Ro_Probe imports Ro.Rohr begin
(* Non-vacuity: a world with a mystic who loves someone into awakening, and someone arrested in disorder *)
lemma "\<exists>a b c. mystic a \<and> transmits a b \<and> awake b \<and> reordered a \<and> disordered c \<and> \<not> reordered c \<and> \<not> awake c"
  nitpick[satisfy, user_axioms, card roob = 3, expect = genuine] oops
end
