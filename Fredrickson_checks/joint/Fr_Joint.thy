theory Fr_Joint imports "C2A2_Formal.Levin" "C2A2_Formal.Loughran" "C2A2_Formal.C2A2_Integration" "C2A2_Formal.MacIntyre" "C2A2_Formal.C2A2_Integration_MacIntyre" "C2A2_Formal.Friston" "C2A2_Formal.C2A2_Integration_Friston" "C2A2_Formal.Stump" "C2A2_Formal.C2A2_Integration_Stump" "C2A2_Formal.Carroll" "C2A2_Formal.C2A2_Integration_Carroll" "C2A2_Formal.Hoffman" "C2A2_Formal.C2A2_Integration_Hoffman" "C2A2_Formal.Kastrup" "C2A2_Formal.C2A2_Integration_Kastrup" "C2A2_Formal.Hoffman_Time" "C2A2_Formal.Kastrup_Time" "C2A2_Formal.C2A2_Integration_Kastrup_Time" "C2A2_Formal.Wolfram" "C2A2_Formal.C2A2_Integration_Wolfram" "C2A2_Formal.Arkani_Hamed" "C2A2_Formal.C2A2_Integration_Arkani_Hamed"  "McG.McGilchrist" "Fr.Fredrickson" begin
typ "frag" typ "frtime" typ "time"
term "(positive, negative, broad, narrow, level, shared_pos, synchrony, mutual_care, practice, capacity, high_vagal, resonance, vagal_marker, upward_spiral, fr_model)"
term "positive :: frag \<Rightarrow> frtime \<Rightarrow> bool"
term "level :: frag \<Rightarrow> frtime \<Rightarrow> nat"
thm FR1a FR1b FR1c FR2a FR2b FR3 FR4a FR4b FR4c FR5 FR6
thm resonance_broadens_both resonance_is_mutual resources_never_fall resonance_builds_both valence_exclusive grief_is_not_resonance resonance_needs_capacity_in_both resonance_means_high_vagal_given_FRH1 the_axioms_are_an_fr_model M1_consistent M2_broad_not_only_positive M3_growth_without_resonance M4_solitary_positive M5_FRH1_not_forced M6_FRH2_not_forced M7_practice_not_enough
term "(attends, disclosed, represents, mgvalue, mgreal, living_whole, novel_to, self_referring, embodied, participates, understands, can_attend, thinkable, ai_system, material, consciousness, phase_of, RH, LH, ai_disembodied, matter_phase)"
thm MG1 MG9b
term "(real, living, conscious)"
end
