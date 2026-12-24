"""broken/<x>: the final bridge with one change each (only the N5 call has its idle types pinned, so it does not run out of time).
evid/Ev_<x>: same axioms, failing theorems removed; each expected-to-fail Nitpick claim is refuted by proof, each expected-to-fail theorem gets a Nitpick countermodel."""
import os,re
H=os.path.dirname(os.path.abspath(__file__)); D='C2A2_Integration_Rohr_Wright_Ruled'
def one(t,a,b): assert t.count(a)==1,(a,t.count(a)); return t.replace(a,b)
PIN=', card doctrine = 1, card lform = 1, card lthing = 1, card lquestion = 1, card rwevent = 1'
t=open(f'{H}/fin/{D}.thy').read()
t=one(t,'card time = 3, card person = 1, card trad = 3','card time = 3, card person = 1, card trad = 3'+PIN)
KX=r'KX:  "rwshuts_out c x \<longrightarrow> \<not> rwgood_use c"'
add=lambda a: one(t,KX,KX+' and\n  NEW: "'+a+'"')
EX=r'(\<exists>t p. rwdefining t A \<and> mature t p A) \<and> '
B={
'a':add(r'correct c \<and> self_disclosing c \<longrightarrow> (\<exists>a. rwlives_by a c \<and> knows a c)'),
'b':one(t,r'(\<forall>t p. rwdefining t A \<and> mature t p A',r'(\<forall>t p. mature t p A'),
'c':one(t,r'correct c \<longleftrightarrow> rwfruitful c',r'rwfruitful c \<longrightarrow> correct c'),
'd':one(t,EX,''),
'e':add(r'rwfruitful c \<longrightarrow> rwgood_use c'),
'f':one(t,r'(\<exists>a. rwlives_by a c) \<and> (\<forall>a. rwlives_by a c \<longrightarrow> excludes (rwself a) x)',r'\<exists>a. rwlives_by a c \<and> excludes (rwself a) x'),
'g':one(t,r'\<longrightarrow> rwtrue_for A c" and',r'\<longrightarrow> rwtrue_for A c \<and> wrtrue c" and'),
'h':one(t,r' \<and> (\<forall>t p B. rival A B \<and> dual t p A B \<longrightarrow> \<not> prefers t p B A)',''),
'i':add(r'mature t p A \<longrightarrow> (\<exists>s q. le s t \<and> q \<noteq> p \<and> mature s q A)').replace('card person = 1','card person = 2')}
NP={'a':[3],'b':[6],'e':[3,7,8],'g':[9,10]}
last3=['the_fruit_lasts_from_then_on','a_right_reading_needs_a_course_that_meets_every_rival','what_shuts_out_even_there_is_not_right']
TH={'c':['fruit_and_fit_never_disagree']+last3,'d':last3,'f':['exclusion_counts_against_the_use_and_the_reader']}
BASE='card roob = 1, card wrag = 1, card wrclaim = 1, card time = %d, card person = 1, card trad = %d'
SC={'c':BASE%(1,2),'d':BASE%(3,3),'f':'card roob = 2, card wrag = 2, card wrclaim = 2, card time = 1, card person = 1, card trad = 2'}
root=[]
for x,s in B.items():
    os.makedirs(f'{H}/broken/{x}',exist_ok=True); open(f'{H}/broken/{x}/{D}.thy','w').write(s)
    root.append(f'session Rwr_B{x} in "broken/{x}" = Rwr_Base + options [timeout = 240, threads = 2] theories {D}')
    if x in 'hi': continue
    calls=re.findall(r'(?ms)^lemma ((?:(?!^lemma|^theorem).)*?)\n\s*nitpick\[',s); assert len(calls)==14
    e=re.sub(r'nitpick\[[^\]]*\]','',s); e=one(e,f'theory {D}',f'theory Ev_{x}'); ev=''
    for n in NP.get(x,[]):
        ev+=f'theorem N{n}_false: "\\<not> ({calls[n-1].strip()[1:-1]})"\n  using K1 K8 KX RO3 K9{" NEW" if x in "ae" else ""} unfolding rwshuts_out_def {"rwfruitful_def" if x=="g" else "rwbears_fruit_def"} by meson\n'
    for n in TH.get(x,[]):
        m=re.search(rf'(?ms)^theorem {n}:\s*(".*?")\n.*?by [^\n]*\n',e); e=e.replace(m.group(0),'')
        ev+=f'lemma {m.group(1)}\n  nitpick[user_axioms, {BASE%(3,3) if n==last3[1] else SC[x]}{PIN}, expect = genuine] oops\n'
    assert e.rstrip().endswith('end'); e=e.rstrip()[:-3]+'section \\<open>Evidence\\<close>\n'+ev+'end\n'
    os.makedirs(f'{H}/evid',exist_ok=True); open(f'{H}/evid/Ev_{x}.thy','w').write(e)
root.append('session Rwr_Evid in "evid" = Rwr_Base + options [timeout = 240, threads = 2] theories '+' '.join(f'Ev_{x}' for x in 'abcdefg'))
R=open(f'{H}/ROOT').read().split('session Rwr_B')[0] if False else ''.join(l for l in open(f'{H}/ROOT') if not re.match(r'session Rwr_(B[a-i]|Evid) ',l))
open(f'{H}/ROOT','w').write(R+'\n'.join(root)+'\n')

# ctrl/<x>: expected failures taken out (theorem removed; Nitpick call set to expect = none), idle types pinned in every call
os.makedirs(f'{H}/ctrl',exist_ok=True); rc=[]
for x,s in {**B,'0':t}.items():
    k=[0]
    def f(m):
        k[0]+=1; c=m.group(0)
        for p in PIN[2:].split(', '):
            if p.rsplit(' = ',1)[0]+' =' not in c: c=c.replace(', expect',', '+p+', expect')
        return c.replace('expect = genuine','expect = none') if k[0] in NP.get(x,[]) else c
    s=re.sub(r'nitpick\[[^\]]*\]',f,s); assert k[0]==14
    for n in TH.get(x,[]): s,q=re.subn(rf'(?ms)^theorem {n}:.*?\n  (?:unfolding|using) [^\n]*by meson\n','',s); assert q==1
    os.makedirs(f'{H}/ctrl/{x}',exist_ok=True); open(f'{H}/ctrl/{x}/{D}.thy','w').write(s)
    rc.append(f'session Rwr_C{x} in "ctrl/{x}" = Rwr_Base + options [timeout = 240, threads = 2] theories {D}')
R=''.join(l for l in open(f'{H}/ROOT') if not re.match(r'session Rwr_C[0a-i] ',l))
open(f'{H}/ROOT','w').write(R+'\n'.join(rc)+'\n')
