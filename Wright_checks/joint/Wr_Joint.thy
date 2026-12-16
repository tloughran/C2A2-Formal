theory Wr_Joint imports "C2A2_Formal.Levin" "C2A2_Formal.Loughran" "C2A2_Formal.C2A2_Integration" "C2A2_Formal.MacIntyre" "C2A2_Formal.C2A2_Integration_MacIntyre" "C2A2_Formal.Friston" "C2A2_Formal.C2A2_Integration_Friston" "C2A2_Formal.Stump" "C2A2_Formal.C2A2_Integration_Stump" "C2A2_Formal.Carroll" "C2A2_Formal.C2A2_Integration_Carroll" "C2A2_Formal.Hoffman" "C2A2_Formal.C2A2_Integration_Hoffman" "C2A2_Formal.Kastrup" "C2A2_Formal.C2A2_Integration_Kastrup" "C2A2_Formal.Hoffman_Time" "C2A2_Formal.Kastrup_Time" "C2A2_Formal.C2A2_Integration_Kastrup_Time" "C2A2_Formal.Wolfram" "C2A2_Formal.C2A2_Integration_Wolfram" "C2A2_Formal.Arkani_Hamed" "C2A2_Formal.C2A2_Integration_Arkani_Hamed"  "McG.McGilchrist" "Fr.Fredrickson" "Hw.Hawkins" "Ro.Rohr" "Wr.Wright" begin
typ wrag typ wrclaim typ roob
term "knows :: wrag \<Rightarrow> wrclaim \<Rightarrow> bool" term "wrtrue :: wrclaim \<Rightarrow> bool" term "framed :: wrag \<Rightarrow> wrclaim \<Rightarrow> bool"
term "invested :: wrag \<Rightarrow> wrclaim \<Rightarrow> bool" term "correct :: wrclaim \<Rightarrow> bool" term "in_context :: wrclaim \<Rightarrow> bool"
term "fits :: wrclaim \<Rightarrow> bool" term "novel :: wrclaim \<Rightarrow> bool" term "preserved :: wrclaim \<Rightarrow> bool" term "improvises :: wrag \<Rightarrow> wrclaim \<Rightarrow> bool"
term "self_disclosing :: wrclaim \<Rightarrow> bool" term "resurrection :: bool" term "inaugurated :: bool" term "consummated :: bool"
term "faithful_improv :: wrag \<Rightarrow> wrclaim \<Rightarrow> bool" term "narrative_adjudicates :: bool"
thm WR1 WR2 WR3 WR4 WR5 WR6 WR7 knowledge_is_true_and_framed loving_knowledge_still_answers_to_its_object faithful_improvisation_neither_repeats_nor_departs faithful_work_is_kept the_resurrection_inaugurates correct_means_in_context_given_WRH1
term "recognizes :: roob \<Rightarrow> roob \<Rightarrow> bool" term "mystic :: roob \<Rightarrow> bool" term "bears :: roob \<Rightarrow> bool" thm RO1 the_mystic_excludes_no_one
term "understands :: mgag \<Rightarrow> mgob \<Rightarrow> bool" term "novel_to :: mgag \<Rightarrow> mgob \<Rightarrow> bool" term "hwunderstands :: hwsys \<Rightarrow> hwob \<Rightarrow> bool"
term "part :: ag \<Rightarrow> ag \<Rightarrow> bool" term "active :: sys \<Rightarrow> bool" term "candidate :: atheory \<Rightarrow> bool"
thm HW1 FR MG1
typ time typ frtime
end
