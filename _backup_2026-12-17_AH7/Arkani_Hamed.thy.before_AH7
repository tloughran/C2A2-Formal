theory Arkani_Hamed
  imports Main
begin

text \<open>C2A2 v0.4 -- Nima Arkani-Hamed: positive geometry and physics without
  spacetime.  DRAFT by Claude, 2026-12-11.  LogiKEy style: plain HOL, axioms
  stated openly, nitpick for consistency and for countermodels.
  Sources: the C2A2 vault's Arkani-Hamed tradition (wiki.md overview, active
  question 11 and the 2026-08-10 log entry on FINDING-061; in prs_triplets.md:
  PRS-01, 02, 03, 04, 05, 06, 07, 09, 13, 21, 22, 23, 27, 34, 35, read from
  their Label and Solution lines).  No writing of Arkani-Hamed's was re-read
  for this draft.  Every axiom is my reading of him, not his wording, and
  none has been checked with him.

  Scope.  Observables (amplitudes, correlators), the things standard field
  theory puts in by hand (locality, unitarity, time evolution) and every item
  in space and time are all derived from positive geometries; what is derived
  is not fundamental; nothing so derived varies with who is looking; and
  inevitability ("beauty") proposes a theory while data disposes.  NOT
  formalized: any of the mathematics (canonical forms, surfaceology, the
  cosmohedron, hidden zeros); quantum mechanics as an approximation (PRS-24);
  the flavour work (PRS-18, 25, 26); AI as conjecturer (PRS-16, 30).

  No time index.  For this thinker time order is itself one of the derived
  things (PRS-09, 34, 35), so the file has no before-and-after of its own.

  Limitation.  AH2 states the program's thesis, not its track record: the
  derivations exist for particular theories (PRS-01, 07, 13, 28), not for
  spacetime at large.

  The link from each axiom to the vault's PRS narratives is kept in
  prs-formal-links/prs_formal_links_map.txt, not in "Sources:" comments here
  (convention proposed 2026-12-10, 19:50).\<close>

typedecl aob       \<comment> \<open>anything the program speaks of: geometries, observables, principles, items in space and time\<close>
typedecl atheory   \<comment> \<open>a candidate physical theory\<close>

consts
  geom             :: "aob \<Rightarrow> bool"          \<comment> \<open>g is a positive geometry: the amplituhedron, an associahedron, a cosmohedron\<close>
  abasic           :: "aob \<Rightarrow> bool"          \<comment> \<open>x is fundamental\<close>
  aspatiotemporal  :: "aob \<Rightarrow> bool"          \<comment> \<open>x is an item in space and time: a place, a particle's path, a time order\<close>
  observable       :: "aob \<Rightarrow> bool"          \<comment> \<open>x is something measured: a scattering amplitude, a cosmological correlator\<close>
  standard_input   :: "aob \<Rightarrow> bool"          \<comment> \<open>x is something standard field theory puts in by hand: locality, unitarity, time evolution\<close>
  derived_from     :: "aob \<Rightarrow> aob \<Rightarrow> bool"  \<comment> \<open>x is read off g, with nothing about x put in\<close>
  observer_indexed :: "aob \<Rightarrow> bool"          \<comment> \<open>x varies with who is looking (more than a choice of reference frame)\<close>
  inevitable       :: "atheory \<Rightarrow> bool"      \<comment> \<open>T could not have been otherwise: the structural sense of "beautiful"\<close>
  candidate        :: "atheory \<Rightarrow> bool"      \<comment> \<open>T is worth putting to the test\<close>
  fits_data        :: "atheory \<Rightarrow> bool"      \<comment> \<open>T has been put to the data and survived\<close>
  awarranted       :: "atheory \<Rightarrow> bool"      \<comment> \<open>T deserves acceptance\<close>

axiomatization where
  AH1: "derived_from x g \<longrightarrow> geom g" and
       \<comment> \<open>Derivation, in this file, is always from a positive geometry.\<close>
  AH2: "aspatiotemporal x \<longrightarrow> (\<exists>g. derived_from x g)" and
       \<comment> \<open>Every item in space and time, time order included, is derived from a positive geometry.  The thesis.\<close>
  AH3: "observable x \<longrightarrow> (\<exists>g. derived_from x g)" and
       \<comment> \<open>Amplitudes and correlators are read off geometries.\<close>
  AH4: "standard_input x \<longrightarrow> (\<exists>g. derived_from x g)" and
       \<comment> \<open>Locality, unitarity and time evolution are outputs, not inputs.\<close>
  AH5: "geom g \<longrightarrow> \<not> aspatiotemporal g" and
       \<comment> \<open>The geometries are not in space and time.\<close>
  AH6: "derived_from x g \<longrightarrow> \<not> abasic x" and
       \<comment> \<open>What is derived is not fundamental.\<close>
  AH7: "derived_from x g \<longrightarrow> \<not> observer_indexed x" and
       \<comment> \<open>Nothing read off a geometry varies with who is looking: the half-space cut is a boundary condition with no free parameter for an onlooker (vault FINDING-061).\<close>
  AH8: "inevitable T \<longrightarrow> candidate T" and
       \<comment> \<open>Inevitability proposes: it earns a theory its test.\<close>
  AH9: "awarranted T \<longrightarrow> fits_data T"
       \<comment> \<open>Data disposes: no acceptance without a fit (the later reading, PRS-27, over PRS-04).\<close>

section \<open>Consistency (nitpick must find a model, or the build fails)\<close>

lemma True nitpick[satisfy, user_axioms, card aob = 1, card atheory = 1, expect = genuine] oops
lemma "\<exists>x. aspatiotemporal x"   \<comment> \<open>a world with something in space and time, and so with a geometry behind it\<close>
  nitpick[satisfy, user_axioms, card aob = 2, card atheory = 1, expect = genuine] oops
lemma "\<exists>T. inevitable T \<and> \<not> awarranted T"   \<comment> \<open>a beautiful theory still waiting on its data\<close>
  nitpick[satisfy, user_axioms, card aob = 1, card atheory = 1, expect = genuine] oops
lemma "\<exists>x. observer_indexed x"   \<comment> \<open>the theory does not deny that some things vary with the onlooker\<close>
  nitpick[satisfy, user_axioms, card aob = 1, card atheory = 1, expect = genuine] oops

section \<open>What follows\<close>

theorem spacetime_is_not_fundamental: "aspatiotemporal x \<longrightarrow> \<not> abasic x"
  using AH2 AH6 by blast

theorem spacetime_comes_from_outside_spacetime:
  "aspatiotemporal x \<longrightarrow> (\<exists>g. geom g \<and> \<not> aspatiotemporal g \<and> derived_from x g)"
  using AH1 AH2 AH5 by blast

theorem standard_inputs_are_not_fundamental: "standard_input x \<longrightarrow> \<not> abasic x"
  using AH4 AH6 by blast

theorem observables_are_not_fundamental: "observable x \<longrightarrow> \<not> abasic x"
  using AH3 AH6 by blast

theorem nothing_in_spacetime_varies_with_the_onlooker: "aspatiotemporal x \<longrightarrow> \<not> observer_indexed x"
  using AH2 AH7 by blast

theorem no_observable_varies_with_the_onlooker: "observable x \<longrightarrow> \<not> observer_indexed x"
  using AH3 AH7 by blast

theorem beauty_without_data_is_a_candidate_only:
  "inevitable T \<and> \<not> fits_data T \<longrightarrow> candidate T \<and> \<not> awarranted T"
  using AH8 AH9 by blast

section \<open>What does NOT follow (nitpick must find a countermodel)\<close>

lemma "\<exists>x. abasic x"   \<comment> \<open>the theory does not say that anything is fundamental, or what\<close>
  nitpick[user_axioms, card aob = 1, card atheory = 1, expect = genuine] oops
lemma "geom g \<longrightarrow> abasic g"   \<comment> \<open>in particular it does not say the geometries are rock bottom\<close>
  nitpick[user_axioms, card aob = 1, card atheory = 1, expect = genuine] oops
lemma "derived_from x g \<longrightarrow> aspatiotemporal x \<or> observable x \<or> standard_input x"   \<comment> \<open>other things may be derived too\<close>
  nitpick[user_axioms, card aob = 2, card atheory = 1, expect = genuine] oops
lemma "inevitable T \<longrightarrow> awarranted T"   \<comment> \<open>beauty alone does not warrant\<close>
  nitpick[user_axioms, card aob = 1, card atheory = 1, expect = genuine] oops
lemma "candidate T \<longrightarrow> inevitable T"   \<comment> \<open>there are other ways to earn a test\<close>
  nitpick[user_axioms, card aob = 1, card atheory = 1, expect = genuine] oops
lemma "fits_data T \<longrightarrow> awarranted T"   \<comment> \<open>a fit is needed, and is not said to be enough\<close>
  nitpick[user_axioms, card aob = 1, card atheory = 1, expect = genuine] oops

end
