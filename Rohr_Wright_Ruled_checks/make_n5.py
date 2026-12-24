"""core/: final bridge, Nitpick stripped (heap). n5/: the N5 call alone, as delivered (V0), then with unused types pinned (V2), then smaller (V3)."""
import os,re
H=os.path.dirname(os.path.abspath(__file__)); D='C2A2_Integration_Rohr_Wright_Ruled'
t=open(f'{H}/fin/{D}.thy').read(); calls=re.findall(r'(?ms)^lemma ((?:(?!^lemma|^theorem).)*?)\n\s*(nitpick\[[^\]]*\])',t); assert len(calls)==14
open(f'{H}/core/{D}.thy','w').write(re.sub(r'nitpick\[[^\]]*\]','',t))
s,c=calls[4]; assert 'card time = 3' in c
pin=c.replace('expect','card doctrine = 1, card lform = 1, card lthing = 1, card lquestion = 1, card rwevent = 1, expect')
small=pin.replace('card time = 3','card time = 1').replace('card trad = 3','card trad = 2')
for n,k in (('V0',c),('V2',pin),('V3',small)):
    open(f'{H}/n5/{n}.thy','w').write(f'theory {n} imports Rwr_Core.{D} begin\nlemma {s}\n  {k} oops\nend\n')
