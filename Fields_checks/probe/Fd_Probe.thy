theory Fd_Probe imports Fd.Chris_Fields begin
(* A fuller world: one system observable and goal-pursuing in a non-uniform
   environment, layered, a conscious-agent network that is not veridical;
   another system that is buildable but not viable; H1, H2 and H3 all hold. *)
lemma probe: "\<not> (PursuesGoal s1 e \<and> \<not> Uniform e \<and> MutableForm s1 \<and> LimitedFE s1 \<and>
   CANetwork s1 \<and> \<not> Veridical s1 \<and> Built s2 \<and> \<not> Viable s2 e \<and>
   ObserverRelativeLunch \<and> Islands \<and> LocalSearch)"
  nitpick [user_axioms, card fsys = 2, card fenv = 1, card fform = 2, card fproc = 1, card fobs = 2, expect = genuine]
  oops
end
