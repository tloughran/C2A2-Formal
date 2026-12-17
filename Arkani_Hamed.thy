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
  is not fundamental; no derivation has a free parameter for an onlooker; and
  inevitability ("beauty") proposes a theory while data disposes.  NOT
  formalized: any of the mathematics (canonical forms, surfaceology, the
  cosmohedron, hidden zeros); quantum mechanics as an approximation (PRS-24);
  the flavour work (PRS-18, 25, 26); AI as conjecturer (PRS-16, 30).

  No time index.  For this thinker time order is itself one of the derived
  things (PRS-09, 34, 35), so the file has no before-and-after of its own.

  Limitation.  AH2 states the program's thesis, not its track record: the
  derivations exist for particular theories (PRS-01, 07, 13, 28), not for
  spacetime at large.

  Limitation (2026-12-17, on Tom's ruling of 13:42 and 13:46).  AH7 was
  "nothing derived varies with who is looking".  That was no word of
  Arkani-Hamed's (its one source is the vault's FINDING-061), and "read off"
  invited the reading "what a reader picks up", on which it is false: human
  and AI readers, and different humans, find different patterns.  AH7 now
  says only that a derivation has no free parameter for an onlooker, and
  derived_from means "fixed by".  Whether what is derived varies with the
  observer is left unsaid: varies_within_kind and varies_across_kinds have
  NO axiom in this file.  From Claude's memory, unchecked: he holds that
  quantum gravity has sharp observables only at the boundary at infinity,
  because of what an observer could measure there.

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
  derived_from     :: "aob \<Rightarrow> aob \<Rightarrow> bool"  \<comment> \<open>x is fixed by g, with nothing about x put in (what g settles, not what a reader happens to notice)\<close>
  onlooker_parameter  :: "aob \<Rightarrow> aob \<Rightarrow> bool"  \<comment> \<open>the derivation of x from g has a free parameter for an onlooker\<close>
  varies_within_kind  :: "aob \<Rightarrow> bool"        \<comment> \<open>x differs between two observers of one kind, by more than a choice of reference frame\<close>
  varies_across_kinds :: "aob \<Rightarrow> bool"        \<comment> \<open>x is there for one kind of observer and not for another\<close>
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
       \<comment> \<open>Amplitudes and correlators are fixed by geometries.\<close>
  AH4: "standard_input x \<longrightarrow> (\<exists>g. derived_from x g)" and
       \<comment> \<open>Locality, unitarity and time evolution are outputs, not inputs.\<close>
  AH5: "geom g \<longrightarrow> \<not> aspatiotemporal g" and
       \<comment> \<open>The geometries are not in space and time.\<close>
  AH6: "derived_from x g \<longrightarrow> \<not> abasic x" and
       \<comment> \<open>What is derived is not fundamental.\<close>
  AH7: "derived_from x g \<longrightarrow> \<not> onlooker_parameter x g" and
       \<comment> \<open>No derivation from a geometry has a free parameter for an onlooker: the half-space cut is a boundary condition (vault FINDING-061).  Weakened 2026-12-17; see the second Limitation.\<close>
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
lemma "\<exists>x. aspatiotemporal x \<and> varies_across_kinds x"   \<comment> \<open>an item in space and time that only some kinds of observer have: not ruled out\<close>
  nitpick[satisfy, user_axioms, card aob = 2, card atheory = 1, expect = genuine] oops
lemma "\<exists>x. observable x \<and> varies_within_kind x"   \<comment> \<open>nor is an observable on which two observers of one kind differ\<close>
  nitpick[satisfy, user_axioms, card aob = 2, card atheory = 1, expect = genuine] oops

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

theorem spacetime_is_derived_with_no_onlooker_parameter:
  "aspatiotemporal x \<longrightarrow> (\<exists>g. derived_from x g \<and> \<not> onlooker_parameter x g)"
  using AH2 AH7 by blast

theorem observables_are_derived_with_no_onlooker_parameter:
  "observable x \<longrightarrow> (\<exists>g. derived_from x g \<and> \<not> onlooker_parameter x g)"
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
lemma "aspatiotemporal x \<longrightarrow> \<not> varies_across_kinds x"   \<comment> \<open>the old AH7 no longer follows, across kinds of observer\<close>
  nitpick[user_axioms, card aob = 2, card atheory = 1, expect = genuine] oops
lemma "observable x \<longrightarrow> \<not> varies_within_kind x"   \<comment> \<open>nor within a kind\<close>
  nitpick[user_axioms, card aob = 2, card atheory = 1, expect = genuine] oops
lemma "inevitable T \<longrightarrow> awarranted T"   \<comment> \<open>beauty alone does not warrant\<close>
  nitpick[user_axioms, card aob = 1, card atheory = 1, expect = genuine] oops
lemma "candidate T \<longrightarrow> inevitable T"   \<comment> \<open>there are other ways to earn a test\<close>
  nitpick[user_axioms, card aob = 1, card atheory = 1, expect = genuine] oops
lemma "fits_data T \<longrightarrow> awarranted T"   \<comment> \<open>a fit is needed, and is not said to be enough\<close>
  nitpick[user_axioms, card aob = 1, card atheory = 1, expect = genuine] oops

end
