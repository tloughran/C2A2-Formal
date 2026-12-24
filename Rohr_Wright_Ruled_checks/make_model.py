"""Hand-built joint model for the 34 ROOT theories plus the bridge and the Loughran draft.
usage: make_model.py DIR [Theory.const=term ...]   (overrides are for controls)"""
import sys,os
H=os.path.dirname(os.path.abspath(__file__)); D=sys.argv[1]
T={ # declared type -> HOL type
 'Loughran':dict(person='bool',trad='bool',doctrine='bool',time='nat',lform='bool',lthing='bool',lquestion='bool'),
 'Levin':dict(ag='nat',goal='nat'),
 'MacIntyre':dict(mtrad='bool',mperson='bool',problem='bool',mtime='nat'),
 'Friston':dict(sys='nat',st='nat'),
 'Stump':dict(sp='nat',ill='bool',stime='nat'),
 'Carroll':dict(ent='nat',voc='nat',ptheory='bool'),
 'Hoffman':dict(hob='nat'),'Hoffman_Time':dict(htime='nat'),
 'Kastrup':dict(kob='nat'),'Kastrup_Time':dict(ktime='nat'),
 'Wolfram':dict(wob='nat',wtime='nat'),
 'Arkani_Hamed':dict(aob='nat',atheory='bool'),
 'McGilchrist':dict(mgag='bool',mgob='bool',mgmode='bool'),
 'Fredrickson':dict(frag='nat'),
 'Hawkins':dict(hwsys='bool',hwcol='bool',hwob='nat',hwframe='bool'),
 'Rohr':dict(roob='bool'),'Wright':dict(wrag='bool',wrclaim='bool'),
 'Fields_Anthropic_FEP':dict(fsys='nat',fenv='bool',fform='bool',fproc='bool',fobs='bool'),
 'Fields_Anthropic_FEP_Time':dict(ftime='nat'),
 'C2A2_Integration_Rohr_Wright_Ruled':dict(rwevent='bool'),
}
C={
 'Loughran':{ # person True is mature, person False is not; tradition True is preferred
  'le':'%t u. t <= u','mature':'%t p A. p','hist':'%t p A. p','rival':'%A B. A ~= B',
  'prefers':'%t p A B. p & A & ~ B','holds':'%t A d. A = d','tenable':'%t p d. d','whole':'%t p. p',
  'fearful':'%t p. ~ p','adheres':'%t p A. True','dialogic':'%t p. p','hist_some':'%t p A. p',
  'adv_le':'%t A p q. p --> q','free_at_once':'%f. True','free_for':'%t p f. False','agentic_for':'%t p f. True',
  'experiences':'%t p x. True','collaborates':'%t p A. p','rejects':'%t p x. ~ p',
  'affirms':'%t p m. p = m','honors':'%t a b m. a & b','will_consider':'%t a b m. a','will_act':'%t a b m. a',
  'continues':'%A B. False','accepts_mature':'%t p q A. p & q','alive_at':'%t p. True',
  'engages':'%t p q A. p & q','concerns':'%m A. True'},
 'Levin':{ # 0, 1 persons; 2, 3 traditions
  'pursues':'%a g. g = a','within':'%g a. g <= a','serves':'%b g. b ~= 0','part':'%b a. b < 2 & 2 <= a','joined':'%b a. b = 1 & 2 <= a'},
 'C2A2_Integration':{'pa':'%p. if p then 1 else 0','ta':'%A. if A then 3 else 2'},
 'MacIntyre':{'mle':'%s r. s <= r','faces':'%s A x. ~ A','solves':'%s A x. A','explains':'%s B A x. B & ~ A',
  'fluent':'%s p A. p','acknowledges':'%s p B A. p & B & ~ A'},
 'C2A2_Integration_MacIntyre':{'tm':'%A. A','pm':'%p. p','tt':'%t. t'},
 'Friston':{'blanket':'%s. True','persists':'%s. True','conforms':'%s. True','infers':'%s. True','active':'%s. True',
  'expects':'%s c. c = s','settles':'%s c. c = s','acts_toward':'%s c. c = s','senses':'%a b. a < 2 & 2 <= b',
  'tracks':'%a b. a < 2 & 2 <= b','subsys':'%a b. a < 2 & 2 <= b'},
 'C2A2_Integration_Friston':{'fs':'%a. a','gs':'%g. g'},
 'Stump':{ # 0 God, 1 the whole person, 2 the fearful person, 3, 4 traditions
  'God':'0','sle':'%s r. s <= r','wills_good':'%s a b. a ~= 2','desires_union':'%s a b. a ~= 2',
  'close':'%s a b. a ~= 2 & b ~= 2','knows2':'%s a b. a ~= 2 & b ~= 2','integrated':'%s p. p ~= 2',
  'suffers':'%p x. True','serves_union':'%p x. p ~= 2','heart':'%p x. x','mournable':'%p x. x','told':'%s a b. True'},
 'C2A2_Integration_Stump':{'ps':'%p. if p then 1 else 2','ts':'%A. if A then 3 else 4','st':'%t. t'},
 'Carroll':{ # 0 is the one fundamental thing
  'core':'0','fund':'1','speaks_of':'%v x. v = 1 --> x = 0','useful':'%v. True','fundamental':'%x. x = 0','real':'%x. True',
  'fixed_by':'%x y. y = 0','causes':'%x y. y <= x','conscious':'%x. x ~= 0','gains':'%T. T','elegant':'%T. T','warranted':'%T. T'},
 'C2A2_Integration_Carroll':{'ae':'%a. Suc a','accompanies':'%x y. False','ge':'%g. Suc g','agential':'2','reduction':'True',
  'accounted_from':'%v w. True','delivered_from':'%v w. False'},
 'Hoffman':{ # 0 the one, 1 its trace, 2 and up icons
  'cagent':'%x. x < 2','hconscious':'%x. x < 2','basic':'%x. x < 2','spatiotemporal':'%x. 2 <= x',
  'icon_of':'%x a. 2 <= x & a < 2','shaped':'%x. x = 1','veridical':'%x. x ~= 1','hcauses':'%x y. x < 2',
  'combines':'%a b c. c < 2','trace_of':'%a b. a = b | (a = 1 & b = 0)'},
 'C2A2_Integration_Hoffman':{'he':'%x. x'},
 'Kastrup':{'mal':'0','kbasic':'%x. x = 0','kconscious':'%x. x < 2','dissoc':'%x y. x = 1 & y = 0','physical':'%x. 2 <= x',
  'appearance_of':'%x y. 2 <= x & y < 2','living':'%x. 2 <= x'},
 'C2A2_Integration_Kastrup':{'hk':'%x. x'},
 'Hoffman_Time':{'hle':'%t u. t <= u','presents':'%t a x. a < 2 & 2 <= x','stands_for':'%x b. 2 <= x & b < 2','meets':'%t a b. a < 2 & b < 2'},
 'Kastrup_Time':{'kle':'%t u. t <= u','perceives':'%t a x. a = 1 & 2 <= x','shares':'%t a y. a = 1 & y = 0'},
 'C2A2_Integration_Kastrup_Time':{'tk':'%t. t'},
 'Wolfram':{ # 0 the ruliad, 1 and 3 observers, 2 a construct
  'ruliad':'0','wbasic':'%x. x = 0','observer':'%x. x = 1 | x = 3','bounded':'%x. x = 1 | x = 3','single_thread':'%x. x = 1 | x = 3',
  'wspatiotemporal':'%x. x = 2','construct_of':'%x a. x = 2 & (a = 1 | a = 3)','irreducible':'%x. x ~= 2','shortcuts':'%a x. x = 2',
  'feels_time_pass':'%x. x = 1 | x = 3','wle':'%t u. t <= u','samples':'%t a x. (a = 1 | a = 3) & x ~= 0',
  'near':'%t a b. (a = 1 | a = 3) & (b = 1 | b = 3)','objective_for':'%t a x. (a = 1 | a = 3) & x ~= 0'},
 'C2A2_Integration_Wolfram':{'hw':'%x. x','tw':'%t. t'},
 'Arkani_Hamed':{'geom':'%g. g = 0','abasic':'%x. x = 0','aspatiotemporal':'%x. x ~= 0','observable':'%x. x ~= 0','standard_input':'%x. x ~= 0',
  'derived_from':'%x g. x ~= 0 & g = 0','onlooker_parameter':'%x g. False','varies_within_kind':'%x. False','varies_across_kinds':'%x. False',
  'inevitable':'%T. T','candidate':'%T. True','fits_data':'%T. T','awarranted':'%T. T'},
 'C2A2_Integration_Arkani_Hamed':{'wa':'%x. x','ha':'%x. x'},
 'McGilchrist':{ # RH = True; agent False is self-referring and sees only the lifeless thing False
  'mgmode.RH':'True','mgmode.LH':'False','attends':'%a m x. (a & m) | (~ a & ~ m & ~ x)','disclosed':'%a m x. (a & m) | (~ a & ~ m & ~ x)',
  'represents':'%a r x. ~ a','mgvalue':'%x. x','mgreal':'%x. True','living_whole':'%x. x','novel_to':'%a x. a','self_referring':'%a. ~ a',
  'embodied':'%a. a','participates':'%a x. a','understands':'%a x. a','can_attend':'%a x. True','thinkable':'%a x. True','ai_system':'%a. ~ a',
  'material':'%x. True','consciousness':'%x. x','phase_of':'%x c. True'},
 'Fredrickson':{ # time stays the natural numbers; persons 0 and 1 flourish, and their level rises for ever
  'positive':'%a t. a < 2','negative':'%a t. 2 <= a','broad':'%a t. a < 2','narrow':'%a t. 2 <= a','level':'%a t. if a < 2 then t else 0',
  'shared_pos':'%a b t. a < 2 & b < 2','synchrony':'%a b t. True','mutual_care':'%a b t. True','practice':'%a t. True','capacity':'%a t. True','high_vagal':'%a t. True'},
 'Hawkins':{'hwpart':'%c s. c = s','hwactive':'%c. True','models':'%c x. c','anchored':'%c x r. c','hwcandidate':'%c x. c','mismatch':'%c x. c',
  'learns':'%c x. c','component':'%p x. p < x','hwunderstands':'%s x. s','predicts_own_action':'%s x. s','text_trained':'%s. ~ s'},
 'Rohr':{'bears':'%x. True','awake':'%a. a | k','recognizes':'%a x. a | k','excludes':'%a x. ~ (a | k)','transmits':'%a b. a | k',
  'ordered':'%a. True','disordered':'%a. a | k','reordered':'%a. a | k','nondual':'%a. a | k'},
 'Wright':{'knows':'%a c. a & c','wrtrue':'%c. c','framed':'%a c. a & c','self_disclosing':'%c. c','invested':'%a c. a & c',
  'improvises':'%a c. a & c','fits':'%c. c','novel':'%c. c','preserved':'%c. c','correct':'%c. c','in_context':'%c. c',
  'resurrection':'True','inaugurated':'True','consummated':'k'},
 'Fields_Anthropic_FEP':{'Observable':'%s e. True','Sustainable':'%s e. True','Exchanges':'%s e. True','Destroys':'%e s. False',
  'WeaklyCoupled':'%s e. True','ManyDOF':'%s. True','MinimizesVFE':'%s e. True','MutableForm':'%s. True','LimitedFE':'%s. True','Uniform':'%e. e',
  'Layered':'%s. True','BoundaryOpt':'%s. True','Built':'%s. True','Maintains':'%s e. True','StableForm':'%f. f','Between':'%f g h. False',
  'HistProc':'%p. True','Yields':'%p f. f','Persists':'%f. f','CANetwork':'%s. True','Memory':'%s. True','Attends':'%s. True','Categorizes':'%s. True',
  'Veridical':'%s. False','Whole':'True','FreeFor':'%ob f. ob','AgenticFor':'%ob f. ~ ob'},
 'Fields_Anthropic_FEP_Time':{'FPerson':'%s. True','FreeForAt':'%t s f. False','AgenticForAt':'%t s f. True'},
 'C2A2_Integration_Fields':{'pf':'%p. if p then 1 else 0','tf':'%t. t','lf':'%f. f'},
 'C2A2_Integration_SameFEP':{'ff':'%s. s','la':'%a. a'},
 'C2A2_Integration_Rohr_Wright_Ruled':{
  'rwself':'%a. a','rwperson':'%x. True','rwhuman':'%a. True','rwabout':'%c x. c & x','rwlives_by':'%a c. a = c','rwheld':'%a c. a = c',
  'rwgood_use':'%c. c','rwheals':'%c. True','rwfruit_good':'%t p A c. A & c','rwwould_shut':'%t c x. ~ c','rwtrue_for':'%A c. A = c',
  'rwpart_of':'%c A. A & c','rwbelongs':'%x. True','rwmeets':'%x. True','rwwakes':'%x a. a','rwmalformed':'%x. True',
  'rwby_God':'%e. True','rwby_effort':'%e. e','rwevil':'%e. ~ e','rwset_right':'%e. e | k','rwexplained':'%e. e',
  'rwin_our_place_W':'True','rwin_our_place_R':'True'},
 'C2A2_Loughran_Rulings_1223':{'common_appeal':'%A B. A ~= B'},
}
for o in sys.argv[2:]:
    n,t=o.split('=',1); th,c=n.split('.',1); assert c in C[th]; C[th][c]=t; print('override',n,t)
names=open(os.path.dirname(H)+'/ROOT').read().split('theories')[-1].split()
allth=names+['C2A2_Integration_Rohr_Wright_Ruled','C2A2_Loughran_Rulings_1223']; assert len(allth)==36
q=lambda s:'"'+s+'"'
ty=',\n '.join(f'({q(a+"."+b)}, @{{typ {v}}})' for a,d in T.items() for b,v in d.items())
co=',\n '.join(f'({q(a+"."+b)}, {q(v)})' for a,d in C.items() for b,v in d.items())
ml=open(H+'/model_core.ML').read().replace('@THS@',', '.join(map(q,allth))).replace('@TY@',ty).replace('@CO@',co).replace('@OUT@',f'{H}/{D}_result.txt')
os.makedirs(f'{H}/{D}',exist_ok=True)
open(f'{H}/{D}/Joint_Model.thy','w').write('theory Joint_Model imports '+' '.join(f'Rwr_Joint.{x}' for x in allth)+' begin\nML \\<open>\n'+ml+'\n\\<close>\nend\n')
