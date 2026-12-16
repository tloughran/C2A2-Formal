theory Fd_Joint imports "C2A2_Formal.Levin" "C2A2_Formal.Loughran" "C2A2_Formal.C2A2_Integration" "C2A2_Formal.MacIntyre" "C2A2_Formal.C2A2_Integration_MacIntyre" "C2A2_Formal.Friston" "C2A2_Formal.C2A2_Integration_Friston" "C2A2_Formal.Stump" "C2A2_Formal.C2A2_Integration_Stump" "C2A2_Formal.Carroll" "C2A2_Formal.C2A2_Integration_Carroll" "C2A2_Formal.Hoffman" "C2A2_Formal.C2A2_Integration_Hoffman" "C2A2_Formal.Kastrup" "C2A2_Formal.C2A2_Integration_Kastrup" "C2A2_Formal.Hoffman_Time" "C2A2_Formal.Kastrup_Time" "C2A2_Formal.C2A2_Integration_Kastrup_Time" "C2A2_Formal.Wolfram" "C2A2_Formal.C2A2_Integration_Wolfram" "C2A2_Formal.Arkani_Hamed" "C2A2_Formal.C2A2_Integration_Arkani_Hamed"  "McG.McGilchrist" "Fr.Fredrickson" "Hw.Hawkins" "Ro.Rohr" "Wr.Wright" "Cf.Fields_Anthropic_FEP" "Cft.Fields_Anthropic_FEP_Time" "Cfi.C2A2_Integration_Fields" "Csf.C2A2_Integration_SameFEP" "Cfep.C2A2_Integration_FEP" "Cno.C2A2_Nested_Observation" begin
typ ftime typ fsys typ fenv typ fform typ fproc typ fobs typ lform
term "Observable :: fsys \<Rightarrow> fenv \<Rightarrow> bool" term "Sustainable :: fsys \<Rightarrow> fenv \<Rightarrow> bool" term "Memory :: fsys \<Rightarrow> bool" term "Layered :: fsys \<Rightarrow> bool"
term "Viable :: fsys \<Rightarrow> fenv \<Rightarrow> bool" term "Built :: fsys \<Rightarrow> bool" term "Persists :: fform \<Rightarrow> bool" term "Veridical :: fsys \<Rightarrow> bool"
term "Between :: fform \<Rightarrow> fform \<Rightarrow> fform \<Rightarrow> bool" term "Whole :: fobs" term "ObserverRelativeLunch :: bool"
term "observer_relative_lunch :: bool" term "free_at_once :: lform \<Rightarrow> bool" term "free_for :: time \<Rightarrow> person \<Rightarrow> lform \<Rightarrow> bool" term "agentic_for :: time \<Rightarrow> person \<Rightarrow> lform \<Rightarrow> bool"
thm FD1 FD2 FD3 FD4 FD5 FD6 FD7 T1_window T2_neuromorphic_for_free T3_sphere T4_goals_are_viable T5_history_converges T6_no_gradual_bridge
term "persists :: sys \<Rightarrow> bool" term "conforms :: sys \<Rightarrow> bool" term "pursues :: ag \<Rightarrow> goal \<Rightarrow> bool"
term "cagent :: hob \<Rightarrow> bool" term "veridical :: hob \<Rightarrow> bool" term "observer :: wob \<Rightarrow> bool" term "ruliad :: wob"
term "whole :: time \<Rightarrow> person \<Rightarrow> bool" term "understands :: mgag \<Rightarrow> mgob \<Rightarrow> bool" term "recognizes :: roob \<Rightarrow> roob \<Rightarrow> bool"
term "knows :: wrag \<Rightarrow> wrclaim \<Rightarrow> bool" term "hwunderstands :: hwsys \<Rightarrow> hwob \<Rightarrow> bool" term "part :: ag \<Rightarrow> ag \<Rightarrow> bool" term "active :: sys \<Rightarrow> bool"
thm FR1 HW1 MG1 RO1 WR1
term "FPerson :: fsys \<Rightarrow> bool" term "FreeForAt :: ftime \<Rightarrow> fsys \<Rightarrow> fform \<Rightarrow> bool" term "ObserverRelativeLunchAt :: bool" thm persons_case_gives_systems_case
term "pf :: person \<Rightarrow> fsys" term "tf :: time \<Rightarrow> ftime" term "lf :: lform \<Rightarrow> fform" thm B21a B21b B21c loughran_lunch_gives_fields_persons_lunch B2 B7
term "ff :: fsys \<Rightarrow> sys" term "la :: ag \<Rightarrow> fsys" term "SameFEP :: bool" thm SF2_SF3_goal_pursuers_are_complex B5 FR1 FD4
thm B22 B23 B24 B25a B25b goal_pursuers_sit_in_the_window the_observable_are_complex
typ nob typ ncon typ ntime term "observes :: ntime \<Rightarrow> nob \<Rightarrow> ncon \<Rightarrow> bool" term "ntop :: nob" term "nf :: nob \<Rightarrow> sys" thm H3_from_nested_observation union_transforms
end
