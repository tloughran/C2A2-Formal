theory Hw_Joint imports "C2A2_Formal.Levin" "C2A2_Formal.Loughran" "C2A2_Formal.C2A2_Integration" "C2A2_Formal.MacIntyre" "C2A2_Formal.C2A2_Integration_MacIntyre" "C2A2_Formal.Friston" "C2A2_Formal.C2A2_Integration_Friston" "C2A2_Formal.Stump" "C2A2_Formal.C2A2_Integration_Stump" "C2A2_Formal.Carroll" "C2A2_Formal.C2A2_Integration_Carroll" "C2A2_Formal.Hoffman" "C2A2_Formal.C2A2_Integration_Hoffman" "C2A2_Formal.Kastrup" "C2A2_Formal.C2A2_Integration_Kastrup" "C2A2_Formal.Hoffman_Time" "C2A2_Formal.Kastrup_Time" "C2A2_Formal.C2A2_Integration_Kastrup_Time" "C2A2_Formal.Wolfram" "C2A2_Formal.C2A2_Integration_Wolfram" "C2A2_Formal.Arkani_Hamed" "C2A2_Formal.C2A2_Integration_Arkani_Hamed"  "McG.McGilchrist" "Fr.Fredrickson" "Hw.Hawkins" begin
typ hwsys typ hwcol typ hwob typ hwframe
term "(hwpart, hwactive, models, anchored, hwcandidate, mismatch, learns, component, hwunderstands, predicts_own_action, text_trained, percept, text_no_frame)"
term "hwpart :: hwcol \<Rightarrow> hwsys \<Rightarrow> bool"
term "models :: hwcol \<Rightarrow> hwob \<Rightarrow> bool"
term "percept :: hwsys \<Rightarrow> hwob \<Rightarrow> bool"
term "hwunderstands :: hwsys \<Rightarrow> hwob \<Rightarrow> bool"
thm HW1 HW2 HW3 HW4 HW5 HW6 HW7 percept_def text_no_frame_def
thm percept_anchored thousand_models unresolved_ambiguity understanding_needs_frame text_trained_understands_nothing_given_HWH1 components_anchored
(* the names Hawkins avoided still belong to their owners *)
term "understands :: mgag \<Rightarrow> mgob \<Rightarrow> bool"
term part term active term candidate
term "(positive, resonance, fr_model)" thm FR MG1
typ time typ frtime
end
