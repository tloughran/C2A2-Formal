theory Ro_Joint imports "C2A2_Formal.Levin" "C2A2_Formal.Loughran" "C2A2_Formal.C2A2_Integration" "C2A2_Formal.MacIntyre" "C2A2_Formal.C2A2_Integration_MacIntyre" "C2A2_Formal.Friston" "C2A2_Formal.C2A2_Integration_Friston" "C2A2_Formal.Stump" "C2A2_Formal.C2A2_Integration_Stump" "C2A2_Formal.Carroll" "C2A2_Formal.C2A2_Integration_Carroll" "C2A2_Formal.Hoffman" "C2A2_Formal.C2A2_Integration_Hoffman" "C2A2_Formal.Kastrup" "C2A2_Formal.C2A2_Integration_Kastrup" "C2A2_Formal.Hoffman_Time" "C2A2_Formal.Kastrup_Time" "C2A2_Formal.C2A2_Integration_Kastrup_Time" "C2A2_Formal.Wolfram" "C2A2_Formal.C2A2_Integration_Wolfram" "C2A2_Formal.Arkani_Hamed" "C2A2_Formal.C2A2_Integration_Arkani_Hamed"  "McG.McGilchrist" "Fr.Fredrickson" "Hw.Hawkins" "Ro.Rohr" begin
typ roob
term "(bears, awake, recognizes, excludes, transmits, ordered, disordered, reordered, nondual, mystic, descent_required)"
term "recognizes :: roob \<Rightarrow> roob \<Rightarrow> bool" term "mystic :: roob \<Rightarrow> bool" term "ordered :: roob \<Rightarrow> bool"
thm RO1 RO2 RO3 RO4 RO5 RO6 RO7 mystic_def descent_required_def
thm the_mystic_excludes_no_one the_unawake_recognize_nothing every_link_of_love_is_awake no_shortcut_to_reorder awakening_passes_through_descent_given_ROH1
term "understands :: mgag \<Rightarrow> mgob \<Rightarrow> bool" term "hwunderstands :: hwsys \<Rightarrow> hwob \<Rightarrow> bool" term "part :: ag \<Rightarrow> ag \<Rightarrow> bool" term "active :: sys \<Rightarrow> bool" term "candidate :: atheory \<Rightarrow> bool" term "excludes :: roob \<Rightarrow> roob \<Rightarrow> bool" term "bears :: roob \<Rightarrow> bool" term "(positive, resonance)" thm HW1 FR MG1
typ time typ frtime
end
