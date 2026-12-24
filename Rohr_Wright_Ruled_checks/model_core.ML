val thy = @{theory};
val ths = [@THS@];
val main = the (find_first (fn t => Context.theory_long_name t = "Main") (Theory.nodes_of thy));
val mctxt = Proof_Context.init_global main |> Config.put Syntax.ambiguity_warning false;
val out = Unsynchronized.ref ([] : string list);
fun say s = (writeln s; out := (s ^ "\n") :: ! out);
fun flush () = File.write (Path.explode "@OUT@") (implode (rev (! out)));
fun ours n = member (op =) ths (Long_Name.qualifier n) orelse String.isPrefix "McGilchrist.mgmode" n;
val tymap = Symtab.make [@TY@];
val comap = Symtab.make [@CO@];
val axs = filter (fn (n, _) => member (op =) ths (hd (Long_Name.explode n))) (Theory.all_axioms_of thy);
val _ = say ("kernel axioms with a name from the 36 theories: " ^ string_of_int (length axs));
(*definitions: c == rhs with c one of ours and closed rhs*)
fun dest_def (n, t) =
  (case t of
    Const ("Pure.eq", _) $ lhs $ rhs =>
      (case Term.head_of lhs of
        Const (c, T) => if ours c andalso not (Symtab.defined comap c) then SOME (c, (T, fold_rev lambda (snd (strip_comb lhs)) rhs)) else NONE
      | _ => NONE)
  | _ => NONE);
fun is_mode n = String.isSubstring "mgmode" n;
val (mode_axs, axs1) = List.partition (is_mode o #1) axs;
val (class_axs, axs2) = List.partition (fn (_, t) => can Logic.dest_of_class t orelse can Logic.dest_arity t) axs1;
val (def_axs, prop_axs) = List.partition (is_some o dest_def) axs2;
val defs = Symtab.make (map_filter dest_def def_axs);
val _ = say ("  of these: " ^ string_of_int (length def_axs) ^ " definitions, " ^ string_of_int (length class_axs) ^ " type-class facts of declared types, "
  ^ string_of_int (length mode_axs) ^ " from the datatype mgmode, " ^ string_of_int (length prop_axs) ^ " axioms proper");
val _ = List.app (fn th => let val ns = map #1 (filter (fn (n, _) => hd (Long_Name.explode n) = th) prop_axs)
  in say ("  " ^ th ^ ": " ^ string_of_int (length ns) ^ " [" ^ commas (map Long_Name.base_name ns) ^ "]") end) ths;
val trT =
  (let fun f (Type (n, Ts)) = (case Symtab.lookup tymap n of SOME T => T | NONE => if ours n then error ("no type for " ^ n) else Type (n, map f Ts)) | f T = T in f end);
fun value c T = (case Symtab.lookup comap c of
    SOME s => Syntax.check_term mctxt (Type.constraint (trT T) (Syntax.parse_term mctxt s))
  | NONE => error ("no value for " ^ c));
val vT = Term.map_atyps (fn TFree (a, S) => TVar ((a, 0), S) | T => T);
fun tr (Const (c, T)) =
      (case Symtab.lookup defs c of
        SOME (T0, rhs) => let val env = Sign.typ_match thy (vT T0, T) Vartab.empty
          in tr (Envir.subst_term_types env (Term.map_types vT rhs)) end
      | NONE => if ours c then value c T else Const (c, trT T))
  | tr (Free (x, T)) = Free (x, trT T)
  | tr (Var (x, T)) = Var (x, trT T)
  | tr (Bound i) = Bound i
  | tr (Abs (x, T, b)) = Abs (x, trT T, tr b)
  | tr (t $ u) = tr t $ tr u;
(*user variables named k are renamed, so that the parameter k stays apart*)
fun goal_of t = t |> Term.map_aterms (fn Var ((x, i), T) => Var ((x ^ "_v", i), T) | Free (x, T) => Var ((x ^ "_v", 0), T) | u => u) |> tr
  |> Envir.beta_norm |> Term.map_aterms (fn Var ((x, i), T) => Free (x ^ string_of_int i, T) | u => u);
val bool_simps = Proof_Context.get_thms mctxt "all_bool_eq" @ Proof_Context.get_thms mctxt "ex_bool_eq";
val nat_facts = map (fn u => Goal.prove mctxt [] [] (Syntax.read_prop mctxt u) (fn {context, ...} => HEADGOAL (asm_full_simp_tac context)))
  ["(0::nat) < 2", "(1::nat) < 2", "(1::nat) \<noteq> 3", "(2::nat) \<le> 2"];
fun DETERM_TIMEOUT d tac st =
  (case \<^try>\<open>Timeout.apply d (fn () => Option.map #1 (Seq.pull (tac st))) () catch Timeout.TIMEOUT _ => NONE\<close> of
    SOME st' => Seq.single st' | NONE => Seq.empty);
fun tac ctxt =
  let val c = Simplifier.add_simps bool_simps ctxt in
    SOLVED' (asm_full_simp_tac ctxt)
    ORELSE' SOLVED' (Object_Logic.full_atomize_tac ctxt THEN' asm_full_simp_tac c)
    ORELSE' SOLVED' (fn i => DETERM_TIMEOUT (Time.fromSeconds 5) (Metis_Tactic.metis_tac [] ATP_Problem_Generate.combsN ctxt nat_facts i))
    ORELSE' SOLVED' (fn i => DETERM_TIMEOUT (Time.fromSeconds 5) (force_tac c i))
    ORELSE' SOLVED' (K (auto_tac c)) end;
fun fold_atyps_tycons T = (case T of Type (n, Ts) => insert (op =) n #> fold fold_atyps_tycons Ts | _ => I);
fun prove1 (n, t) =
  let
    val g = goal_of t;
    val tycons = fold_types (fold_atyps_tycons) g [];
    val bad = filter ours (Term.add_const_names g [] @ tycons);
    val _ = if null bad then () else error ("left over in " ^ n);
    val _ = Thm.global_cterm_of main g;
    val r = \<^try>\<open>SOME (Timeout.apply (Time.fromSeconds 30) (fn () => Goal.prove mctxt [] [] g (fn {context, ...} => HEADGOAL (tac context))) ()) catch _ => NONE\<close>;
  in (case r of
      SOME th => (n, SOME th)
    | NONE => (say ("NOT PROVED " ^ n ^ ": " ^ Protocol_Message.clean_output (Syntax.string_of_term mctxt g)); (n, NONE))) end;

val res = map prove1 prop_axs;
val oks = map_filter #2 res;
val _ = say ("proved in Main under the interpretation: " ^ string_of_int (length oks) ^ " of " ^ string_of_int (length res));
(*the model has content: these are read in the joint theory, translated the same way, and proved in Main*)
val extra = [
 ("a right reading, known, by a human, of a person", "\<exists>a c x. rwhuman a \<and> rwperson x \<and> knows a c \<and> self_disclosing c \<and> rwabout c x \<and> correct c \<and> rwfruitful c"),
 ("a reading that shuts someone out, unless consummated", "consummated \<or> (\<exists>c x. rwshuts_out c x)"),
 ("rivals met by one dually mature, one of them enduring", "\<exists>t p A B. rival A B \<and> dual t p A B \<and> rwenduring A"),
 ("someone fearful and not whole", "\<exists>t p. fearful t p \<and> \<not> whole t p"),
 ("time passes", "\<exists>t u. le t u \<and> t \<noteq> u"),
 ("a collective with its own goal", "\<exists>a g. collective a \<and> pursues a g"),
 ("an alter, an observer, an icon", "(\<exists>a. alter a) \<and> (\<exists>a. like_us a) \<and> (\<exists>x a. icon_of x a)"),
 ("resonance", "\<exists>a b t. resonance a b t")];
val ex = map (fn (n, s) => prove1 (n, HOLogic.mk_Trueprop (Syntax.read_term (Proof_Context.init_global thy) s))) extra;
val _ = List.app (fn (n, r) => say ("content: " ^ n ^ ": " ^ (if is_some r then "proved" else "NOT PROVED"))) ex;
val _ = flush ();
val _ = if length oks = length res andalso forall (is_some o #2) ex then () else error "MODEL NOT COMPLETE";
val all = Conjunction.intr_balanced oks;
val k = Thm.cterm_of mctxt (Free ("k", \<^typ>\<open>bool\<close>));
fun at b = Thm.instantiate_frees (TFrees.empty, Frees.make [(("k", \<^typ>\<open>bool\<close>), Thm.cterm_of mctxt b)]) all;
val both = [at \<^term>\<open>False\<close>, at \<^term>\<open>True\<close>];
val _ = say ("one theorem holding all of them, for k = False (no consummation) and k = True: theory " ^ Context.theory_base_name (Thm.theory_of_thm (hd both))
  ^ ", hypotheses " ^ string_of_int (length (Thm.hyps_of (hd both))) ^ ", oracles " ^ string_of_int (length (Thm_Deps.all_oracles both)));
val _ = flush ();
