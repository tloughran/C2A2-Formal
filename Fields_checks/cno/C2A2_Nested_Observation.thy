theory C2A2_Nested_Observation
  imports Cfep.C2A2_Integration_FEP
begin

text \<open>C2A2 -- nested observation: a hypothesis that reality consists only of
  observers observing observers.  DRAFT by Claude, 2026-12-14, from a
  conversation with Tom the same day ("Let's try it, yes").

  NO axiom is added.  Every hypothesis is a definition, and every result names
  the hypotheses it needs.  Each is labelled with its source:
  - Hoffman: agents interact and combine (HO7).  His agents carry no valence
    in the record; fitness payoffs score strategies from outside.
  - Friston: mutual tracking makes a lasting whole (FR8).
  - Levin: a coupled collective pursues goals beyond every part (LV4).
  - Fields (B25): observable is persisting.
  - CRm (Tom's, not any thinker's): valence; coupling that answers to valence;
    reciprocity for union; a plural floor (never alone, no swerve); the top
    observer plural-in-unity (Augustine, De Trinitate); personhood as a region
    of Levin's spectrum, not a kind (so one type of observer).

  Reading.  There is one type, nob: observers.  Icons are contents (ncon),
  observations-of, never things.  Time (ntime) is only an index here; no
  order is assumed.  "Sustained" coupling is left to the Friston link.
  Open, so switchable: NO8, the bond (Augustine's amor) as a third observer
  distinct from the united whole.\<close>

typedecl nob     \<comment> \<open>an observer: from a fundamental particle to a person to the top observer\<close>
typedecl ncon    \<comment> \<open>a content: an observation-of, with its valence and its probability (icons are these)\<close>
typedecl ntime   \<comment> \<open>an occasion of observing\<close>

consts
  observes :: "ntime \<Rightarrow> nob \<Rightarrow> ncon \<Rightarrow> bool"  \<comment> \<open>at t, x observes c\<close>
  nvalues  :: "ntime \<Rightarrow> nob \<Rightarrow> ncon \<Rightarrow> bool"  \<comment> \<open>at t, c has (positive) valence for x: an opportunity, say\<close>
  couples  :: "ntime \<Rightarrow> nob \<Rightarrow> nob \<Rightarrow> bool"  \<comment> \<open>at t, a takes up b's observing (attends to b)\<close>
  nchanges :: "ntime \<Rightarrow> nob \<Rightarrow> bool"          \<comment> \<open>at t, x is changed by its observing\<close>
  npart    :: "nob \<Rightarrow> nob \<Rightarrow> bool"           \<comment> \<open>a is a proper part of w\<close>
  unites   :: "nob \<Rightarrow> nob \<Rightarrow> nob \<Rightarrow> bool"   \<comment> \<open>a and b are united as w (O1,2)\<close>
  bond     :: "nob \<Rightarrow> nob \<Rightarrow> nob"           \<comment> \<open>the bond of a and b (Augustine's amor)\<close>
  ntop     :: nob                             \<comment> \<open>the top observer: the all-at-once standpoint\<close>

definition minimal :: "nob \<Rightarrow> bool" where
  \<comment> \<open>a fundamental observer: it has no parts\<close>
  "minimal x \<equiv> \<not> (\<exists>p. npart p x)"

definition mediated :: "ntime \<Rightarrow> nob \<Rightarrow> nob \<Rightarrow> ncon \<Rightarrow> bool" where
  \<comment> \<open>a observes c through b: coupled, not united\<close>
  "mediated t a b c \<equiv> couples t a b \<and> observes t b c \<and> \<not> (\<exists>w. unites a b w)"

definition nfree :: "ntime \<Rightarrow> nob \<Rightarrow> ncon \<Rightarrow> bool" where
  \<comment> \<open>free lunch: observing that does not change the observer\<close>
  "nfree t x c \<equiv> observes t x c \<and> \<not> nchanges t x"

definition nagentic :: "ntime \<Rightarrow> nob \<Rightarrow> ncon \<Rightarrow> bool" where
  \<comment> \<open>agentic work: observing that changes the observer\<close>
  "nagentic t x c \<equiv> observes t x c \<and> nchanges t x"

section \<open>The hypotheses (definitions, none assumed)\<close>

definition NO1 :: bool where
  \<comment> \<open>CRm: at the floor an observer is individuated by its content: one content each.\<close>
  "NO1 \<equiv> \<forall>t x c d. minimal x \<and> observes t x c \<and> observes t x d \<longrightarrow> c = d"

definition NO2 :: bool where
  \<comment> \<open>CRm: a plural floor.  No fundamental observer is ever alone (quark-like); its coupling is fixed, not chosen.\<close>
  "NO2 \<equiv> \<forall>t x. minimal x \<longrightarrow> (\<exists>p. p \<noteq> x \<and> couples t x p)"

definition NO3 :: bool where
  \<comment> \<open>CRm: valence arises only through interaction.\<close>
  "NO3 \<equiv> \<forall>t x c. nvalues t x c \<longrightarrow> observes t x c \<and> (\<exists>p. p \<noteq> x \<and> (couples t x p \<or> couples t p x))"

definition NO4 :: bool where
  \<comment> \<open>CRm: above the floor, coupling answers to valence: a couples to b only for something of b's it values.\<close>
  "NO4 \<equiv> \<forall>t a b. \<not> minimal a \<and> couples t a b \<longrightarrow> (\<exists>c. observes t b c \<and> nvalues t a c)"

definition NO5 :: bool where
  \<comment> \<open>CRm (Tom: "agreed re reciprocity"): union needs mutual coupling; parts stay parts (compose and unite).\<close>
  "NO5 \<equiv> \<forall>a b w. unites a b w \<longrightarrow> a \<noteq> b \<and> npart a w \<and> npart b w \<and> (\<exists>t. couples t a b \<and> couples t b a)"

definition NO6 :: bool where
  \<comment> \<open>CRm: observing is interacting, so it changes every observer but the top one.\<close>
  "NO6 \<equiv> (\<forall>t x c. observes t x c \<and> x \<noteq> ntop \<longrightarrow> nchanges t x) \<and> (\<forall>t. \<not> nchanges t ntop)"

definition NO7 :: bool where
  \<comment> \<open>CRm (Augustine): the top observer observes all, has every other observer as a part, and is plural, not a monad.\<close>
  "NO7 \<equiv> (\<forall>t c. observes t ntop c) \<and> (\<forall>x. x \<noteq> ntop \<longrightarrow> npart x ntop) \<and>
          (\<exists>a b. a \<noteq> b \<and> a \<noteq> ntop \<and> b \<noteq> ntop)"

definition NO8 :: bool where
  \<comment> \<open>CRm, OPEN (switchable): the bond is a third observer, neither partner nor the united whole.\<close>
  "NO8 \<equiv> \<forall>a b w. unites a b w \<longrightarrow> bond a b \<noteq> a \<and> bond a b \<noteq> b \<and> bond a b \<noteq> w"

section \<open>What follows inside the hypothesis\<close>

theorem binding_needs_parts:
  \<comment> \<open>Without interaction there is only the observer of A and the observer of B: one observer holding two contents has parts.\<close>
  "NO1 \<Longrightarrow> observes t x c \<Longrightarrow> observes t x d \<Longrightarrow> c \<noteq> d \<Longrightarrow> \<exists>p. npart p x"
  unfolding NO1_def minimal_def by blast

theorem lone_observers_have_no_valence:
  "NO3 \<Longrightarrow> (\<forall>p. p \<noteq> x \<longrightarrow> \<not> couples t x p \<and> \<not> couples t p x) \<Longrightarrow> \<not> nvalues t x c"
  unfolding NO3_def by blast

theorem the_floor_has_partners:
  "NO2 \<Longrightarrow> minimal x \<Longrightarrow> \<exists>p. p \<noteq> x \<and> couples t x p"
  unfolding NO2_def by blast

theorem H3_from_nested_observation:
  \<comment> \<open>Loughran's H3 derived, not added: free lunch for the top observer, agentic work for any nested one that observes.\<close>
  assumes "NO6" "NO7" "observes t x c" "x \<noteq> ntop"
  shows "(\<forall>u d. nfree u ntop d) \<and> (\<not> nfree t x c \<and> nagentic t x c)"
proof -
  have obs: "\<And>u d. observes u ntop d" using assms(2) unfolding NO7_def by simp
  have nc: "\<And>u. \<not> nchanges u ntop" using assms(1) unfolding NO6_def by simp
  have ch: "nchanges t x" using assms(1,3,4) unfolding NO6_def by blast
  show ?thesis using obs nc ch assms(3) unfolding nfree_def nagentic_def by simp
qed

theorem union_is_mutual:
  "NO5 \<Longrightarrow> unites a b w \<Longrightarrow> \<exists>t. couples t a b \<and> couples t b a"
  unfolding NO5_def by blast

section \<open>Links to the built theories (hypotheses too)\<close>

consts
  nf  :: "nob \<Rightarrow> sys"    \<comment> \<open>an observer, seen as a Friston thing\<close>
  nl  :: "nob \<Rightarrow> ag"     \<comment> \<open>an observer, seen as a Levin agent\<close>
  nfs :: "nob \<Rightarrow> fsys"   \<comment> \<open>an observer, seen as a Fields system\<close>

definition NL_Friston :: bool where
  \<comment> \<open>Friston's things are observers (every one of them), parthood is nesting of blankets, coupling is tracking.\<close>
  "NL_Friston \<equiv> (\<forall>s. \<exists>x. nf x = s) \<and> (\<forall>a w. npart a w \<longleftrightarrow> subsys (nf a) (nf w)) \<and>
                (\<forall>a b. (\<exists>t. couples t a b) \<longleftrightarrow> tracks (nf a) (nf b))"

definition NL_Levin :: bool where
  \<comment> \<open>united partners are joined into the network of the whole they make.  (A first version joined
     each partner into the other's network; Levin's parthood is irreflexive and transitive, so
     that made each a part of itself, and Nitpick found no model.)\<close>
  "NL_Levin \<equiv> \<forall>a b w. unites a b w \<longrightarrow> joined (nl a) (nl w) \<and> joined (nl b) (nl w)"

definition NL_Fields :: bool where
  \<comment> \<open>the Fields and Friston views of an observer agree (through ff, B22-B25)\<close>
  "NL_Fields \<equiv> \<forall>x. ff (nfs x) = nf x"

theorem mutual_coupling_makes_a_lasting_whole:
  \<comment> \<open>With Friston's FR8: two lasting observers that couple each way are parts of a lasting observer.\<close>
  assumes L: "NL_Friston" and d: "nf a \<noteq> nf b" and pa: "persists (nf a)" and pb: "persists (nf b)"
      and ab: "couples t a b" and ba: "couples u b a"
  shows "\<exists>w. npart a w \<and> npart b w \<and> persists (nf w)"
proof -
  have tab: "tracks (nf a) (nf b)" using L ab unfolding NL_Friston_def by blast
  have tba: "tracks (nf b) (nf a)" using L ba unfolding NL_Friston_def by blast
  obtain s where s: "subsys (nf a) s" "subsys (nf b) s" "persists s"
    using FR8 d pa pb tab tba by blast
  obtain w where w: "nf w = s" using L unfolding NL_Friston_def by blast
  have "npart a w" "npart b w" using L s w unfolding NL_Friston_def by auto
  then show ?thesis using s w by blast
qed

theorem union_transforms:
  \<comment> \<open>With Levin's LV4: a united whole pursues a goal beyond every part's reach.\<close>
  assumes "NL_Levin" "unites a b w"
  shows "\<exists>g. pursues (nl w) g \<and> (\<forall>p. part p (nl w) \<longrightarrow> \<not> within g p)"
proof -
  have "joined (nl a) (nl w)" using assms unfolding NL_Levin_def by blast
  then have "collective (nl w)" unfolding collective_def by blast
  then show ?thesis using LV4 by blast
qed

theorem lasting_observers_are_observable_in_the_window:
  \<comment> \<open>With B25 and Fields's T1: a lasting observer is observable and in the interaction window.\<close>
  assumes "NL_Fields" "persists (nf x)"
  shows "\<exists>e. Observable (nfs x) e \<and> Exchanges (nfs x) e \<and> \<not> Destroys e (nfs x)"
proof -
  have "persists (ff (nfs x))" using assms unfolding NL_Fields_def by simp
  then obtain e where "Observable (nfs x) e" using B25a by blast
  then show ?thesis using T1_window by blast
qed

section \<open>Checks (Nitpick must find a model or countermodel)\<close>

text \<open>Sizes.  Every check uses card ntime = 2.  Nitpick searches an internal type
  nob \<times> nob only up to size 10 by default; with card nob = 4 it needs 16, so C1
  gives that size explicitly.  Before this was traced, Nitpick reported "no
  model" for C1 although one exists (Fields_check_results.md).\<close>

lemma C1_crm_consistent:
  \<comment> \<open>All CRm hypotheses together, NO8 included, with a union present.\<close>
  "\<not> (NO1 \<and> NO2 \<and> NO3 \<and> NO4 \<and> NO5 \<and> NO6 \<and> NO7 \<and> NO8 \<and> (\<exists>a b w. unites a b w))"
  nitpick[user_axioms, card nob = 4, card "nob \<times> nob" = 16, card ncon = 2, card ntime = 2, card ag = 1, card goal = 1, card sys = 1, card st = 1, card fsys = 1, card fenv = 1, card fform = 1, card fproc = 1, card fobs = 1, expect = genuine]
  oops

lemma C2_joint_consistent:
  \<comment> \<open>CRm (NO1-NO7) with all three links and every axiom of Levin, Friston, Fields and bridges B4-B8, B22-B25.\<close>
  "\<not> (NO1 \<and> NO2 \<and> NO3 \<and> NO4 \<and> NO5 \<and> NO6 \<and> NO7 \<and> NL_Friston \<and> NL_Levin \<and> NL_Fields \<and> (\<exists>a b w. unites a b w))"
  nitpick[user_axioms, card nob = 3, card ncon = 2, card ntime = 2, card ag = 2, card goal = 2, card sys = 3, card st = 1, card fsys = 3, card fenv = 1, card fform = 1, card fproc = 1, card fobs = 1, expect = genuine]
  oops

lemma X1_not_everything_couples:
  \<comment> \<open>Not trivial: observers can decline.\<close>
  "NO1 \<and> NO2 \<and> NO3 \<and> NO4 \<and> NO5 \<and> NO6 \<and> NO7 \<Longrightarrow> \<forall>t a b. couples t a b"
  nitpick[user_axioms, card nob = 3, card ncon = 2, card ntime = 2, card ag = 1, card goal = 1, card sys = 1, card st = 1, card fsys = 1, card fenv = 1, card fform = 1, card fproc = 1, card fobs = 1, expect = genuine]
  oops

lemma X2_mutual_coupling_alone_makes_no_union:
  \<comment> \<open>Inside CRm alone, mutual coupling does not force a union: the lasting whole comes from Friston's FR8.\<close>
  "NO1 \<and> NO2 \<and> NO3 \<and> NO4 \<and> NO5 \<and> NO6 \<and> NO7 \<Longrightarrow> couples t a b \<Longrightarrow> couples t b a \<Longrightarrow> \<exists>w. unites a b w"
  nitpick[user_axioms, card nob = 3, card ncon = 2, card ntime = 2, card ag = 1, card goal = 1, card sys = 1, card st = 1, card fsys = 1, card fenv = 1, card fform = 1, card fproc = 1, card fobs = 1, expect = genuine]
  oops

lemma X3_H3_needs_NO6:
  \<comment> \<open>Without "observing changes the observer", the top observer's lunch is not forced free.\<close>
  "NO7 \<Longrightarrow> nfree t ntop c"
  nitpick[user_axioms, card nob = 3, card ncon = 1, card ntime = 2, card ag = 1, card goal = 1, card sys = 1, card st = 1, card fsys = 1, card fenv = 1, card fform = 1, card fproc = 1, card fobs = 1, expect = genuine]
  oops

lemma X4_bond_need_not_be_third:
  \<comment> \<open>NO8 is not forced by NO1-NO7: the question stays open.\<close>
  "NO1 \<and> NO2 \<and> NO3 \<and> NO4 \<and> NO5 \<and> NO6 \<and> NO7 \<Longrightarrow> NO8"
  nitpick[user_axioms, card nob = 3, card ncon = 2, card ntime = 2, card ag = 1, card goal = 1, card sys = 1, card st = 1, card fsys = 1, card fenv = 1, card fform = 1, card fproc = 1, card fobs = 1, expect = genuine]
  oops

lemma X5_valence_not_everywhere:
  \<comment> \<open>Not trivial: some observed content need have no valence.\<close>
  "NO1 \<and> NO2 \<and> NO3 \<and> NO4 \<and> NO5 \<and> NO6 \<and> NO7 \<Longrightarrow> observes t x c \<Longrightarrow> nvalues t x c"
  nitpick[user_axioms, card nob = 3, card ncon = 2, card ntime = 2, card ag = 1, card goal = 1, card sys = 1, card st = 1, card fsys = 1, card fenv = 1, card fform = 1, card fproc = 1, card fobs = 1, expect = genuine]
  oops

end
