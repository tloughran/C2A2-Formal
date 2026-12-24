"""Joint load: all 34 ROOT theories (Nitpick calls stripped, proofs kept) plus both drafts (final/ bridge, delivered Loughran file), Nitpick calls stripped too."""
import os,re,shutil
H=os.path.dirname(os.path.abspath(__file__)); R=os.path.dirname(H); J=f'{H}/joint'
names=open(f'{R}/ROOT').read().split('theories')[-1].split(); assert len(names)==34
n=0
for x in names:
    t,k=re.subn(r'\bnitpick\s*\[[^\]]*\]','',open(f'{R}/{x}.thy').read()); n+=k
    open(f'{J}/{x}.thy','w').write(t)
shutil.copy(f'{H}/final/C2A2_Integration_Rohr_Wright_Ruled.thy',J); shutil.copy(f'{H}/C2A2_Loughran_Rulings_1223.thy',J)
ML=r'''
ML \<open>
val thy = @{theory};
val qs = ["C2A2_Integration_Rohr_Wright_Ruled", "C2A2_Loughran_Rulings_1223"];
val out = Unsynchronized.ref ([] : string list);
fun say s = (writeln s; out := (s ^ "\n") :: ! out);
fun is_new n = member (op =) qs (Long_Name.qualifier n);
fun report kind names =
  let
    val news = filter is_new names;
    val clash = maps (fn n => map (pair n) (filter (fn m => m <> n andalso Long_Name.base_name m = Long_Name.base_name n) names)) news;
    val _ = say ("RES " ^ kind ^ ": " ^ string_of_int (length names) ^ " in all, " ^ string_of_int (length news) ^ " new: " ^ commas (map Long_Name.base_name news));
    val _ = say ("RES " ^ kind ^ " clashes: " ^ (if null clash then "none" else commas (map (fn (a, b) => a ^ " / " ^ b) clash)));
  in clash end;
val cs = report "consts" (map #1 (#constants (Consts.dest (Sign.consts_of thy))));
val ts = report "types" (map #1 (Name_Space.dest_table (#types (Type.rep_tsig (Sign.tsig_of thy)))));
val fs = report "facts" (map #1 (Facts.dest_static false [] (Global_Theory.facts_of thy)));
val _ = File.write (Path.explode "RESULTFILE") (implode (rev (! out)));
val _ = if null cs andalso null ts andalso null fs then () else error "NAME CLASH";
\<close>
term "excludes :: roob \<Rightarrow> roob \<Rightarrow> bool" term "recognizes :: roob \<Rightarrow> roob \<Rightarrow> bool" term "bears :: roob \<Rightarrow> bool"
term "knows :: wrag \<Rightarrow> wrclaim \<Rightarrow> bool" term "correct :: wrclaim \<Rightarrow> bool" term "in_context :: wrclaim \<Rightarrow> bool"
end
'''
for x in ('C2A2_Integration_Rohr_Wright_Ruled','C2A2_Loughran_Rulings_1223'):
    p=f'{J}/{x}.thy'; s=re.sub(r'\bnitpick\s*\[[^\]]*\]','',open(p).read()); open(p,'w').write(s)
open(f'{J}/Rwr_Joint.thy','w').write('theory Rwr_Joint imports '+' '.join(names)+' C2A2_Integration_Rohr_Wright_Ruled C2A2_Loughran_Rulings_1223 begin'+ML.replace('RESULTFILE',f'{H}/joint_result.txt'))
print(len(names),'theories,',n,'nitpick calls stripped')
