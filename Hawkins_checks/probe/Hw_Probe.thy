theory Hw_Probe imports Hw.Hawkins begin
(* Non-vacuity: M1's model could be one where nothing is modelled.  These ask for richer models. *)
lemma True  (* P1: some percept, understood, with a component structure *)
  nitpick[satisfy, user_axioms, card hwsys = 1, card hwcol = 2, card hwob = 2, card hwframe = 1, expect = genuine]
  oops
lemma "\<exists>s x p c. percept s x \<and> hwunderstands s x \<and> component p x \<and> models c x \<and> learns c x"
  nitpick[satisfy, user_axioms, card hwsys = 1, card hwcol = 2, card hwob = 2, card hwframe = 1, expect = genuine]
  oops
lemma "\<exists>s x. text_trained s \<and> hwunderstands s x"   (* P2: without HWH1 a text-trained understander is possible *)
  nitpick[satisfy, user_axioms, card hwsys = 1, card hwcol = 1, card hwob = 1, card hwframe = 1, expect = genuine]
  oops
end
