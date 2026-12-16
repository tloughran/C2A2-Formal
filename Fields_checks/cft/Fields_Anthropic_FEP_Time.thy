theory Fields_Anthropic_FEP_Time
  imports Cf.Fields_Anthropic_FEP
begin

(* ==================================================================
   Fields_Anthropic_FEP with a time index for H3. Claude, 2026-12-14,
   at Tom's word: option B ("per your rec"), with "person as subset of
   system, then system". A separate file, as with Hoffman_Time and
   Kastrup_Time, so that Fields_Anthropic_FEP.thy stays as checked.

   H3 in the base file uses an abstract standpoint type fobs. Here the
   observer is a system at a time: for Fields any physical system can
   be an observer. Persons are a subset of systems (FPerson), so a
   person's case is a special case of a system's. The all-at-once side
   reuses the base file's FreeFor Whole.

   Loughran.thy has the person-and-time version (observer_relative_lunch
   over Loughran's person and time). No bridge is asserted in this
   file; B21 (C2A2_Integration_Fields.thy) bridges Loughran's version one
   way to ObserverRelativeLunchPersons.
   Not added: an order on ftime. H3 only needs a time index.
   ================================================================== *)

typedecl ftime     (* a stage in an observer's travel through the forms *)

consts
  FPerson      :: "fsys \<Rightarrow> bool"                  (* s is a person: persons are systems *)
  FreeForAt    :: "ftime \<Rightarrow> fsys \<Rightarrow> fform \<Rightarrow> bool" (* at t, f needs no history for s *)
  AgenticForAt :: "ftime \<Rightarrow> fsys \<Rightarrow> fform \<Rightarrow> bool" (* at t, f is agentic work for s *)

(* H3, timed: free lunch for the whole; for some system at some time,
   some form is agentic work instead. *)
definition ObserverRelativeLunchAt :: bool where
  "ObserverRelativeLunchAt \<equiv> (\<forall>f. FreeFor Whole f) \<and>
     (\<exists>t s f. \<not> FreeForAt t s f \<and> AgenticForAt t s f)"

(* The same, with the observer a person. *)
definition ObserverRelativeLunchPersons :: bool where
  "ObserverRelativeLunchPersons \<equiv> (\<forall>f. FreeFor Whole f) \<and>
     (\<exists>t s f. FPerson s \<and> \<not> FreeForAt t s f \<and> AgenticForAt t s f)"

(* Persons are a subset of systems, so the person case gives the system case. *)
theorem persons_case_gives_systems_case:
  "ObserverRelativeLunchPersons \<Longrightarrow> ObserverRelativeLunchAt"
  unfolding ObserverRelativeLunchPersons_def ObserverRelativeLunchAt_def by blast

(* ---------------- Model checks ---------------- *)

(* MT1: the timed H3 is consistent with Fields's axioms and both of his
   hypotheses (the timed counterpart of M7). *)
lemma MT1_timed_resolution_consistent:
  "\<not> (ObserverRelativeLunchAt \<and> Islands \<and> LocalSearch)"
  nitpick [user_axioms, card fsys = 1, card fenv = 1, card fform = 2, card fproc = 1, card fobs = 1, card ftime = 1, expect = genuine]
  oops

(* MT2: the axioms do not force the timed H3. *)
lemma MT2_not_forced: "ObserverRelativeLunchAt"
  nitpick [user_axioms, card fsys = 1, card fenv = 1, card fform = 1, card fproc = 1, card fobs = 1, card ftime = 1, expect = genuine]
  oops

(* MT3: the system case does not give the person case: the observer for
   whom some form is work need not be a person. *)
lemma MT3_systems_case_not_persons_case:
  "ObserverRelativeLunchAt \<Longrightarrow> ObserverRelativeLunchPersons"
  nitpick [user_axioms, card fsys = 1, card fenv = 1, card fform = 1, card fproc = 1, card fobs = 1, card ftime = 1, expect = genuine]
  oops

(* MT4: the timed and untimed versions are independent: the timed one
   holds while the base file's ObserverRelativeLunch fails. *)
lemma MT4_timed_without_untimed:
  "ObserverRelativeLunchAt \<Longrightarrow> ObserverRelativeLunch"
  nitpick [user_axioms, card fsys = 1, card fenv = 1, card fform = 1, card fproc = 1, card fobs = 1, card ftime = 1, expect = genuine]
  oops

end
