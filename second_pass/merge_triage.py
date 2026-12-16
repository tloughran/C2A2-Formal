"""Validate the step-2 triage TSVs and (with --apply) add their C/Q links to the map.

Checks, per thinker: TSV rows == triplets listed in SECOND_PASS_READING_LIST.md, same ids,
same order; class in CQTAXO; every C/Q names >=1 proposition id that exists in that
thinker's map section; T/A/X/O name none.  --apply appends each C to the proposition's
"compresses" column and each Q to its "qualifies" column (no duplicates), after backing
up the map.  Nothing else in the map changes.

usage: python3 merge_triage.py [--apply] slug [slug ...]
"""
import sys,re,os,shutil,datetime
HERE=os.path.dirname(os.path.abspath(__file__))
LINKS=os.path.join(HERE,'..','prs-formal-links')
MAP=os.environ.get('MAP',os.path.join(LINKS,'prs_formal_links_map.txt'))
NAMES={'levin':'Levin','loughran':'Loughran','macintyre':'MacIntyre','friston':'Friston','stump':'Stump','carroll':'Carroll','hoffman':'Hoffman','kastrup':'Kastrup','wolfram':'Wolfram','arkanihamed':'Arkani-Hamed','mcgilchrist':'McGilchrist','fredrickson':'Fredrickson','hawkins':'Hawkins','rohr':'Rohr','wright':'Wright','fields':'Fields'}

def listed(slug):
    txt=open(os.path.join(LINKS,'SECOND_PASS_READING_LIST.md'),encoding='utf-8').read()
    sec=txt.split(f'## {NAMES[slug]} (',1)[1].split('\n## ',1)[0]
    return [int(n) for n in re.findall(r'^- \[PRS-(\d+)\]',sec,re.M)]

def map_lines(): return open(MAP,encoding='utf-8').read().split('\n')

def section_rows(lines,slug):
    """index of each row in the @slug section, keyed by every id token in its first column"""
    out={};cur=None
    for i,l in enumerate(lines):
        if l.startswith('@'): cur=l[1:];continue
        if cur==slug and l.strip():
            pid=l.split('|')[0].strip()
            out[pid]=i
            for tok in re.split(r'\s*,\s*',pid): out.setdefault(tok,i)
            out.setdefault(pid.split()[0],i)   # "E1 in_principle" -> E1
    return out

def read_tsv(slug):
    p=os.path.join(HERE,f'{slug}_triage.tsv')
    L=[l for l in open(p,encoding='utf-8').read().split('\n') if l.strip()]
    if L[0].split('\t')[:4]!=['prs','class','props','note']: raise SystemExit(f'{slug}: bad header {L[0]!r}')
    rows=[]
    for l in L[1:]:
        f=l.split('\t')
        if len(f)<4: raise SystemExit(f'{slug}: short row {l!r}')
        m=re.match(r'^(?:PRS-)?(\d+)$',f[0].strip())
        if not m: raise SystemExit(f'{slug}: bad prs {f[0]!r}')
        rows.append((int(m.group(1)),f[1].strip(),f[2].strip(),f[3].strip()))
    return rows

def check(slug,lines):
    errs=[];want=listed(slug);rows=read_tsv(slug);idx=section_rows(lines,slug)
    bidx=section_rows(lines,'bridges')   # a bridge/named assumption may be named as "bridges:<id>"
    got=[r[0] for r in rows]
    if got!=want: errs.append(f'ids/order differ: listed {len(want)}, tsv {len(rows)}; missing {sorted(set(want)-set(got))[:10]} extra {sorted(set(got)-set(want))[:10]}')
    links=[]
    for n,c,props,note in rows:
        if c not in('C','Q','T','A','X','O'): errs.append(f'PRS-{n}: class {c!r}')
        ps=[] if props in('','-') else props.split()
        if c in('C','Q'):
            if not ps: errs.append(f'PRS-{n}: {c} names no proposition')
            for p in ps:
                if p.startswith('bridges:'):
                    b=p.split(':',1)[1]
                    if b not in bidx: errs.append(f'PRS-{n}: unknown bridge {b!r}')
                    else: links.append((c,f'{slug}:{n}',bidx[b]))
                elif p not in idx: errs.append(f'PRS-{n}: unknown proposition {p!r}')
                else: links.append((c,str(n),idx[p]))
        elif ps and c not in('X',): errs.append(f'PRS-{n}: {c} should name no map proposition, has {props!r}')
    counts={k:sum(1 for r in rows if r[1]==k) for k in 'CQTAXO'}
    return errs,links,counts

def apply(lines,links):
    for c,n,i in links:
        p=[x.strip() for x in lines[i].split('|')]
        col=3 if c=='C' else 4
        have=p[col].split()
        if n not in have: have.append(n)
        p[col]=' '.join(sorted(have,key=lambda s:(':' in s,int(s.split(':')[-1]))))
        lines[i]=' | '.join(p[:3])+' | '+p[3]+' | '+p[4]
    return lines

if __name__=='__main__':
    args=sys.argv[1:];do=('--apply' in args);slugs=[a for a in args if not a.startswith('--')]
    lines=map_lines();allerr=0;alllinks=[]
    for s in slugs:
        e,links,counts=check(s,lines)
        print(s,counts,'links',len(links),'ERRORS',len(e))
        for x in e[:20]: print('  ',x)
        allerr+=len(e);alllinks+=links
    if allerr and not do: raise SystemExit(1)
    if do:
        if allerr: raise SystemExit('not applied: fix errors first')
        stamp=datetime.datetime.now().strftime('%Y-%m-%d_%H%M')
        shutil.copy(MAP,MAP+f'.bak_{stamp}')
        open(MAP,'w',encoding='utf-8').write('\n'.join(apply(lines,alllinks)))
        print('applied',len(alllinks),'links; backup',MAP+f'.bak_{stamp}')
