theory Fields_Anthropic_FEP
  imports Main
begin

(* ==================================================================
   Chris Fields, first draft: 16th C2A2 thinker (added 2026-12-14).
   Written 2026-12-14 in a cloud session without Isabelle; checked on
   the Mini the same day with Isabelle2026 (Fields_check_results.md).
   The theory is named Fields_Anthropic_FEP (Tom: specify beyond the
   author's name; FD1, the FEP as an anthropic principle, is its fixed
   core). Plain "Fields" is impossible: it is already
   the name of an Isabelle/HOL theory (HOL.Fields), and any theory
   importing both fails with "Duplicate theory name".
   Names are local to this file. Matches to the built theories are
   recorded in the section "Name matches" at the end; no bridge is
   asserted.
   PRS ids point to wiki/traditions/fields/prs_triplets.md.
   Formal results (theorems within stated assumptions) are axioms;
   Fields's programmatic hypotheses are definitions kept out of the
   axioms, as with LV1 and Rohr's H1.
   ================================================================== *)

typedecl fsys      (* a system *)
typedecl fenv      (* its environment *)
typedecl fform     (* a form (morphology, architecture) *)
typedecl fproc     (* a historical process: evolution, learning, design *)
typedecl fobs      (* a standpoint from which a form is explained *)

consts
  Observable    :: "fsys \<Rightarrow> fenv \<Rightarrow> bool"   (* s is observable in e *)
  Sustainable   :: "fsys \<Rightarrow> fenv \<Rightarrow> bool"   (* the s-e interaction is sustainable *)
  Exchanges     :: "fsys \<Rightarrow> fenv \<Rightarrow> bool"   (* strong enough to exchange information *)
  Destroys      :: "fenv \<Rightarrow> fsys \<Rightarrow> bool"   (* too strong: the interaction destroys s *)
  WeaklyCoupled :: "fsys \<Rightarrow> fenv \<Rightarrow> bool"
  ManyDOF       :: "fsys \<Rightarrow> bool"            (* enough degrees of freedom *)
  MinimizesVFE  :: "fsys \<Rightarrow> fenv \<Rightarrow> bool"   (* acts to reduce variational free energy *)
  MutableForm   :: "fsys \<Rightarrow> bool"
  LimitedFE     :: "fsys \<Rightarrow> bool"            (* limited local free energy *)
  Uniform       :: "fenv \<Rightarrow> bool"
  Layered       :: "fsys \<Rightarrow> bool"            (* high fan-in / fan-out neuromorphic layers *)
  BoundaryOpt   :: "fsys \<Rightarrow> bool"            (* bulk-to-boundary ratio at the spherical optimum *)
  Built         :: "fsys \<Rightarrow> bool"            (* buildable: assembled as a system *)
  Maintains     :: "fsys \<Rightarrow> fenv \<Rightarrow> bool"   (* keeps this specific interaction going *)
  StableForm    :: "fform \<Rightarrow> bool"
  Between       :: "fform \<Rightarrow> fform \<Rightarrow> fform \<Rightarrow> bool"  (* Between f g h: h lies between f and g *)
  HistProc      :: "fproc \<Rightarrow> bool"
  Yields        :: "fproc \<Rightarrow> fform \<Rightarrow> bool"
  Persists      :: "fform \<Rightarrow> bool"
  CANetwork     :: "fsys \<Rightarrow> bool"            (* a network of conscious agents (Hoffman-Prakash) *)
  Memory        :: "fsys \<Rightarrow> bool"
  Attends       :: "fsys \<Rightarrow> bool"
  Categorizes   :: "fsys \<Rightarrow> bool"
  Veridical     :: "fsys \<Rightarrow> bool"            (* models the world as it is *)
  Whole         :: fobs                        (* the all-at-once standpoint *)
  FreeFor       :: "fobs \<Rightarrow> fform \<Rightarrow> bool"   (* f needs no history from this standpoint *)
  AgenticFor    :: "fobs \<Rightarrow> fform \<Rightarrow> bool"   (* f is agentic work from this standpoint *)

axiomatization where
  (* The FEP read as an anthropic principle: what can be observed has a
     sustainable interaction with its environment (PRS-03). An axiom by
     Tom's ruling (Dec 14). *)
  FD1: "Observable s e \<Longrightarrow> Sustainable s e" and
  (* The interaction-strength window (PRS-04). *)
  FD2: "Sustainable s e \<Longrightarrow> Exchanges s e \<and> \<not> Destroys e s" and
  (* In a uniform environment the window sets the spherical optimum (PRS-04). *)
  FD3: "Sustainable s e \<Longrightarrow> Uniform e \<Longrightarrow> BoundaryOpt s" and
  (* The scale-free, quantum FEP: a formal result within its assumptions (PRS-10). *)
  FD4: "WeaklyCoupled s e \<Longrightarrow> ManyDOF s \<Longrightarrow> MinimizesVFE s e" and
  (* Neuromorphic architecture for free (PRS-05). *)
  FD5: "Sustainable s e \<Longrightarrow> MutableForm s \<Longrightarrow> LimitedFE s \<Longrightarrow> \<not> Uniform e \<Longrightarrow> Layered s" and
  (* Maintaining a specific interaction requires that it be sustainable (PRS-07, PRS-09). *)
  FD6: "Maintains s e \<Longrightarrow> Sustainable s e" and
  (* Conscious-agent networks give memory, attention and categorization (PRS-11). *)
  FD7: "CANetwork s \<Longrightarrow> Memory s \<and> Attends s \<and> Categorizes s"

(* Viability is a property of the interaction, not of the system (PRS-07). *)
definition Viable :: "fsys \<Rightarrow> fenv \<Rightarrow> bool" where
  "Viable s e \<equiv> Sustainable s e"

(* Answer to the triviality objection: a goal is a specific interaction
   with a specific environment (PRS-09). *)
definition PursuesGoal :: "fsys \<Rightarrow> fenv \<Rightarrow> bool" where
  "PursuesGoal s e \<equiv> Observable s e \<and> Maintains s e"

(* ---------------- Hypotheses (kept out of the axioms) ---------------- *)

(* H1 Islands of stability (PRS-08, Speculative): any two distinct stable
   forms are separated by an unstable one. Strong form kept for now
   (Tom, Dec 14). *)
definition Islands :: bool where
  "Islands \<equiv> \<forall>f g. StableForm f \<longrightarrow> StableForm g \<longrightarrow> f \<noteq> g \<longrightarrow>
              (\<exists>h. Between f g h \<and> \<not> StableForm h)"

(* H2 History as local search (PRS-06, Speculative): whatever a historical
   process yields that persists is a form the deeper principles already
   made stable. *)
definition LocalSearch :: bool where
  "LocalSearch \<equiv> \<forall>p f. HistProc p \<longrightarrow> Yields p f \<longrightarrow> Persists f \<longrightarrow> StableForm f"

(* H3 Loughran's resolution (stated by Tom 2026-12-14; pending as
   proposal PROP-2026-12-14-LF1, not yet in the vault): from the
   all-at-once standpoint every form is free lunch; for some observer
   travelling through it, some form is agentic work instead.
   Tom's ruling (Dec 14): this definition goes into both the Fields and
   the Loughran theories. *)
definition ObserverRelativeLunch :: bool where
  "ObserverRelativeLunch \<equiv> (\<forall>f. FreeFor Whole f) \<and>
     (\<exists>ob f. ob \<noteq> Whole \<and> \<not> FreeFor ob f \<and> AgenticFor ob f)"

(* ---------------- Theorems ---------------- *)

(* T1: whatever is observable sits inside the interaction window. *)
theorem T1_window:
  "Observable s e \<Longrightarrow> Exchanges s e \<and> \<not> Destroys e s"
  by (metis FD1 FD2)

(* T2: observable, mutable, energy-limited systems in non-uniform
   environments are layered: the architecture comes with the principle. *)
theorem T2_neuromorphic_for_free:
  "Observable s e \<Longrightarrow> MutableForm s \<Longrightarrow> LimitedFE s \<Longrightarrow> \<not> Uniform e \<Longrightarrow> Layered s"
  by (metis FD1 FD5)

(* T3: observable systems in uniform environments sit at the spherical optimum. *)
theorem T3_sphere:
  "Observable s e \<Longrightarrow> Uniform e \<Longrightarrow> BoundaryOpt s"
  by (metis FD1 FD3)

(* T4: a goal in Fields's sense is a viable interaction. *)
theorem T4_goals_are_viable:
  "PursuesGoal s e \<Longrightarrow> Viable s e"
  unfolding PursuesGoal_def Viable_def by (metis FD6)

(* T5: under H2, different histories that reach persisting forms reach
   stable forms: the history does not decide the form's stability. *)
theorem T5_history_converges:
  "LocalSearch \<Longrightarrow> HistProc p \<Longrightarrow> HistProc q \<Longrightarrow> Yields p f \<Longrightarrow> Yields q g \<Longrightarrow>
   Persists f \<Longrightarrow> Persists g \<Longrightarrow> StableForm f \<and> StableForm g"
  unfolding LocalSearch_def by blast

(* T6: under H1, no two distinct stable forms are joined by stable forms
   alone at every point between them. *)
theorem T6_no_gradual_bridge:
  "Islands \<Longrightarrow> StableForm f \<Longrightarrow> StableForm g \<Longrightarrow> f \<noteq> g \<Longrightarrow>
   \<not> (\<forall>h. Between f g h \<longrightarrow> StableForm h)"
  unfolding Islands_def by blast

(* ---------------- Model checks ---------------- *)

(* M1: the axioms are consistent. *)
lemma M1_consistent: "False"
  nitpick [user_axioms, card fsys = 1, card fenv = 1, card fform = 1, card fproc = 1, card fobs = 1, expect = genuine]
  oops

(* M2: a buildable system need not be viable in a given environment (PRS-07). *)
lemma M2_buildable_not_viable: "Built s \<Longrightarrow> Viable s e"
  nitpick [user_axioms, card fsys = 1, card fenv = 1, card fform = 1, card fproc = 1, card fobs = 1, expect = genuine]
  oops

(* M3 and M4: the triviality objection fails at the level of logical form.
   The axioms force neither that every system pursues a goal ... *)
lemma M3_not_everything: "\<forall>s. \<exists>e. PursuesGoal s e"
  nitpick [user_axioms, card fsys = 2, card fenv = 1, card fform = 1, card fproc = 1, card fobs = 1, expect = genuine]
  oops

(* ... nor that none does. *)
lemma M4_not_nothing: "\<not> (\<exists>s e. PursuesGoal s e)"
  nitpick [user_axioms, card fsys = 2, card fenv = 1, card fform = 1, card fproc = 1, card fobs = 1, expect = genuine]
  oops

(* M5: cognition without a world model: a conscious-agent network need
   not be veridical (PRS-11). *)
lemma M5_cognition_without_veridicality: "CANetwork s \<Longrightarrow> Veridical s"
  nitpick [user_axioms, card fsys = 1, card fenv = 1, card fform = 1, card fproc = 1, card fobs = 1, expect = genuine]
  oops

(* M6: H1 and H2 are not forced by the axioms. *)
lemma M6a_islands_not_forced: "Islands"
  nitpick [user_axioms, card fsys = 1, card fenv = 1, card fform = 2, card fproc = 1, card fobs = 1, expect = genuine]
  oops

lemma M6b_local_search_not_forced: "LocalSearch"
  nitpick [user_axioms, card fsys = 1, card fenv = 1, card fform = 1, card fproc = 1, card fobs = 1, expect = genuine]
  oops

(* M7: Loughran's resolution is consistent with Fields's axioms and both
   of his hypotheses: free lunch for the whole and agentic work for an
   observer can hold together (Chis-Ciure's all-or-nothing worry, and the
   MacIntyre tension in the Fields wiki). *)
lemma M7_resolution_consistent: "\<not> (ObserverRelativeLunch \<and> Islands \<and> LocalSearch)"
  nitpick [user_axioms, card fsys = 1, card fenv = 1, card fform = 2, card fproc = 1, card fobs = 2, expect = genuine]
  oops

(* M8: the window does not exhaust sustainability: a system can exchange
   information without being destroyed and still not be observable. *)
lemma M8_window_not_sufficient: "Exchanges s e \<Longrightarrow> \<not> Destroys e s \<Longrightarrow> Observable s e"
  nitpick [user_axioms, card fsys = 1, card fenv = 1, card fform = 1, card fproc = 1, card fobs = 1, expect = genuine]
  oops

(* ---------------- Name matches (no bridge asserted) ----------------
   Recorded 2026-12-14 for later integration work. These are readings,
   not lemmas; none is stated or assumed in any theory.
   - Friston: MinimizesVFE ~ conforms (FR1: blanket s & persists s -->
     conforms s). FR1 restricts the FEP by boundary and persistence, not
     by complexity; FD4 restricts it by WeaklyCoupled and ManyDOF. The
     "sufficiently complex systems" restriction is in Levin.thy's LV1
     text, not in Friston.thy. So the two disagreed on scope as written.
     Superseded by Tom's ruling (2026-12-14): C2A2_Integration_FEP.thy
     asserts one FEP (B22-B24, scope included), and B25 makes FD1 the
     same principle as Friston's FR1.
     False friend: Friston's persists (sys) is about systems; Persists
     here (fform) is about forms.
   - Levin: there is no free-lunch constant in Levin.thy, so H2/T5 has
     nothing to match. PursuesGoal ~ pursues (ag => goal => bool), but
     Fields indexes goals by environment, Levin by goal. M3 (not every
     system pursues a goal) sits alongside LV1, which Levin.thy keeps as
     an unasserted hypothesis; if LV1 were asserted and the two were
     identified, M3 would conflict with it.
   - Hoffman: CANetwork ~ cagent; Veridical ~ veridical (hob => bool).
     M5 is Hoffman's own claim seen from the co-author's side.
   - Wolfram: fobs ~ observer (wob => bool); Whole ~ ruliad (the
     all-at-once standpoint).
   - Loughran: H3 ObserverRelativeLunch is copied into Loughran.thy as
     observer_relative_lunch, indexed by Loughran's person and time
     (Tom's rulings, Dec 14), and bridged to this theory's person case by
     B21 (C2A2_Integration_Fields.thy). There the all-at-once standpoint is a
     timeless predicate free_at_once, and the observer is a person at a
     time, so ob ~ (t, p) and "ob ~= Whole" holds by type.
   ------------------------------------------------------------------ *)

end
