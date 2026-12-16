import gen,os,re
from gen import *
tot={k:sum(stats[t][k] for t in ORDER) for k in('triplets','compressed','qual_only','none','props','sourced')}
nth=sum(len(theorems(s)) for s in secs)
nb=len(secs['bridges']); nbs=sum(1 for r in secs['bridges'] if r['src'])
def P(t,n): return L(t,n,None)
o=[]
o+=['# C2A2 Formal: PRS-Formal links','',
f'As of 2026-12-15. Vault commit `{SHA[:7]}`; theory files as in ROOT on 2026-12-14 (16 thinkers). Rows for McGilchrist, Fredrickson, Hawkins, Rohr, Wright and Fields were added 2026-12-15 by transcribing the PRS ids their theory files cite in comments (`inline_rows.py`); they were not re-matched against the triplets, so the coverage shown for those six is a floor. The "What the matching shows" section below was written for the first ten thinkers on 2026-12-11 and has not been revised.','',
f'Of the {tot["triplets"]} PRS triplets the vault holds for the 16 thinkers formalized so far, {tot["compressed"]} are compressed by at least one formal proposition, {tot["qual_only"]} more qualify or contest one, and {tot["none"]} have no formal counterpart yet. '
f'Going the other way, {tot["sourced"]+nbs} of the {tot["props"]+nb} listed propositions (axioms, definitions, bridges, named assumptions and a few results) have at least one PRS source; the rest come from Tom\'s rulings or are structural. '
'This document is the one place where triplets and propositions are joined; it takes over from the "Sources:" notes in `Wolfram.thy` and the Sources column in the accounting doc.','',
'## How to read this','',
'- **Proposition** means anything stated in the Isabelle theory files: an axiom (assumed), a definition (a named shorthand), a bridge (an axiom joining two thinkers), a named assumption (a candidate bridge that is tested but never asserted), a theorem (proved from the others), or a check (something shown not to follow).',
'- **Compresses** means the proposition states, in one line, a claim the triplet\'s Solution or Resource makes at length. This is the relation Tom agreed to on 2026-12-10: the formal propositions are a further compression of the PRS narratives.',
'- **Qualified or contested by** means the triplet bears on the proposition without supporting it as written: it narrows it, leaves it open, or says the opposite.',
'- Every PRS id is a link. It opens the triplet\'s own lines in `prs_triplets.md` on GitHub, pinned to the commit above, so the link cannot drift when the file grows.',
'- Each thinker has three tables: propositions with their sources; theorems with what each rests on (read from the proof by script); and every triplet with the propositions that compress it. Triplets with no entry in the last two columns have no formal counterpart.',
'- The matches are Claude\'s reading and none has been checked with Tom. About 150 triplets were read in full; the rest were matched from their Label, Problem and Solution lines.','',
'## Coverage at a glance','',
'| Thinker | Propositions listed | With a PRS source | Theorems | Triplets in vault | Compressed | Qualify or contest only | No formal counterpart |','| --- | --- | --- | --- | --- | --- | --- | --- |']
for t in ORDER:
    s=stats[t]; o.append(f'| {NAMES[t]} | {s["props"]} | {s["sourced"]} | {len(theorems(t))} | {s["triplets"]} | {s["compressed"]} | {s["qual_only"]} | {s["none"]} |')
o.append(f'| All {len(ORDER)} | {tot["props"]} | {tot["sourced"]} | {nth-len(theorems("bridges"))} | {tot["triplets"]} | {tot["compressed"]} | {tot["qual_only"]} | {tot["none"]} |')
o+=['',f'The integration files add {nb} bridges and named assumptions ({nbs} with a PRS source) and {len(theorems("bridges"))} theorems. A triplet counts as compressed if any proposition compresses it, a bridge included.','']
o+=re.sub(r'\[\[(\w+):(\d+)\]\]',lambda m:P(m.group(1),int(m.group(2))),open('findings.md',encoding='utf-8').read()).split('\n')
for t in ORDER:
    s=stats[t]
    o+=['',f'## {NAMES[t]}','',f'{s["compressed"]} of {s["triplets"]} triplets are compressed; {s["none"]} have no formal counterpart. Files: {", ".join("`"+f+"`" for f in FILES[t])}.','','### Propositions and their sources','']+tbl_props(t)
    o+=['','### Theorems and what they rest on','']+tbl_thm(t)
    o+=['','### Every triplet, with the propositions that compress it','']+tbl_trip(t,False)
o+=['','## Bridges and named assumptions','','Bridges (B-numbers) are asserted as axioms in the integration files. Named assumptions (E, H, K, T, W) are definitions, assumed only inside the theorems that name them. B10 is withdrawn and its number is not reused.','']+tbl_props('bridges')
o+=['','### Theorems of the integration files','']+tbl_thm('bridges')
o+=['','## Method and limits','',
'- The triplet tables, link targets, line numbers, counts and the "rests on" column are produced by script from `prs_formal_links_map.txt` (the matches), the `prs_triplets.md` files, and the `.thy` files. The script refuses an id that does not exist in the vault and checks that every source already cited in `Wolfram.thy` is kept.',
'- The matching itself is judgment and can be wrong in both directions. A missing match may only mean the triplet was read from its first lines.',
'- "Rests on" lists the axioms, definitions, bridges and assumptions a proof cites, followed through any lemma it uses. It is not Isabelle\'s own dependency report (`thm_deps`), which would be the stricter check.',
'- Sources: the theory files in `~/C2A2-Formal/` on the Project Mini; '+', '.join(f'[{NAMES[t]} triplets](https://github.com/tloughran/C2A2-wiki/blob/{SHA}/wiki/traditions/{t}/prs_triplets.md?plain=1)' for t in ORDER)+'.']
open('PRS_FORMAL_LINKS.md','w',encoding='utf-8').write('\n'.join(o)+'\n')
print(len(o),'lines',os.path.getsize('PRS_FORMAL_LINKS.md'),'bytes',tot,nth,nb,nbs)
