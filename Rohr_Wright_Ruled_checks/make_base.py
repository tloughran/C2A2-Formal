"""Base heap: Rohr, Wright, Loughran with Nitpick calls stripped (axioms, definitions, proofs untouched), so each copy need not reload them."""
import os,re
H=os.path.dirname(os.path.abspath(__file__)); R=os.path.dirname(H)
for x in ('Rohr','Wright','Loughran'):
    t,k=re.subn(r'\bnitpick\s*\[[^\]]*\]','',open(f'{R}/{x}.thy').read()); open(f'{H}/base/{x}.thy','w').write(t); print(x,k)
