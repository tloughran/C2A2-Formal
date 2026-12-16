import json,re,os,sys,glob
SHA=os.environ.get('SHA','bfdbd145745428ea99edf436d04e8cabd6e1ab18')   # vault commit the links are pinned to
THY=os.environ.get('THY',os.path.expanduser('~/C2A2-Formal'))
ORIGIN=os.environ.get('ORIGIN_DIR')   # optional: folder of <thinker>.md as they stand at SHA, to confirm line numbers
NAMES={'levin':'Levin','loughran':'Loughran','macintyre':'MacIntyre','friston':'Friston','stump':'Stump','carroll':'Carroll','hoffman':'Hoffman','kastrup':'Kastrup','wolfram':'Wolfram','arkanihamed':'Arkani-Hamed','mcgilchrist':'McGilchrist','fredrickson':'Fredrickson','hawkins':'Hawkins','rohr':'Rohr','wright':'Wright','fields':'Fields'}
ORDER=['levin','loughran','macintyre','friston','stump','carroll','hoffman','kastrup','wolfram','arkanihamed','mcgilchrist','fredrickson','hawkins','rohr','wright','fields']
trip=json.load(open('trip.json'))
errs=[]
# origin files must equal the parsed local ones in triplet line numbers
for t in (ORDER if ORIGIN else []):
    L=open(f'{ORIGIN}/{t}.md',encoding='utf-8').read().split('\n')
    for x in trip[t]:
        if not L[x['line']-1].strip().startswith(x['id']): errs.append(f'line mismatch {t} {x["id"]}')
by={t:{x['n']:x for x in trip[t]} for t in ORDER}
def url(t,n): return f'https://github.com/tloughran/C2A2-wiki/blob/{SHA}/wiki/traditions/{t}/prs_triplets.md?plain=1#L{by[t][n]["line"]}'
def short(t,n,k=90):
    f=by[t][n]['f']; lab=f.get('Label','')
    s=lab.split('—')[-1].strip() if lab else f.get('Problem','')
    s=re.sub(r'[*`|\[\]]','',s).strip()
    return s if len(s)<=k else s[:k].rsplit(' ',1)[0]+' ...'
# theory text for locating propositions
thy={os.path.basename(p):open(p,encoding='utf-8').read().split('\n') for p in glob.glob(f'{THY}/*.thy')}
FILES={'levin':['Levin.thy'],'loughran':['Loughran.thy'],'macintyre':['MacIntyre.thy'],'friston':['Friston.thy'],'stump':['Stump.thy'],'carroll':['Carroll.thy'],'hoffman':['Hoffman.thy','Hoffman_Time.thy'],'kastrup':['Kastrup.thy','Kastrup_Time.thy'],'wolfram':['Wolfram.thy'],'arkanihamed':['Arkani_Hamed.thy'],'mcgilchrist':['McGilchrist.thy'],'fredrickson':['Fredrickson.thy'],'hawkins':['Hawkins.thy'],'rohr':['Rohr.thy'],'wright':['Wright.thy'],'fields':['Fields_Anthropic_FEP.thy','Fields_Anthropic_FEP_Time.thy'],'bridges':sorted(f for f in thy if f.startswith('C2A2_'))}
def locate(sec,pid):
    tok=re.split(r'[ ,(]',pid)[0]
    if tok=='type': tok=pid.split()[1]
    if tok.startswith('TI1'): tok='TI1'
    pats=[rf'^\s*{re.escape(tok)}\s*:',rf'^(definition|theorem|lemma|typedecl)\s+{re.escape(tok)}\b',rf'^\s+{re.escape(tok)}\s+::']
    if sec=='bridges' and ' ' in pid:   # "E1 in_principle": use the definition name
        tok2=pid.split()[1]; pats=[rf'^definition\s+{re.escape(tok2)}\b']
    for f in FILES[sec]:
        for pat in pats:
            for i,l in enumerate(thy[f],1):
                if re.search(pat,l): return f,i
    return None,None
secs={};cur=None
for l in open('prs_formal_links_map.txt',encoding='utf-8'):
    l=l.rstrip('\n')
    if not l.strip(): continue
    if l.startswith('@'): cur=l[1:];secs[cur]=[];continue
    p=[x.strip() for x in l.split('|')]
    if len(p)!=5: errs.append('bad row '+l);continue
    def ids(s):
        o=[]
        for w in s.split():
            if ':' in w: t,n=w.split(':')
            else: t,n=cur,w
            n=int(n)
            if t not in by or n not in by[t]: errs.append(f'unknown {t}:{n} in {p[0]}')
            else: o.append((t,n))
        return o
    f,ln=locate(cur,p[0])
    if p[1] in('axiom','definition','theorem','bridge','assumption','type') and f is None: errs.append(f'not located: {cur} {p[0]}')
    secs[cur].append({'id':p[0],'kind':p[1],'plain':p[2],'src':ids(p[3]),'qual':ids(p[4]),'file':f,'line':ln})
# Wolfram: map must include every id the theory file already cites after "Sources:"
for i,l in enumerate(thy['Wolfram.thy']):
    m=re.search(r'Sources:\s*(.*)',l)
    if m and i>30:
        ax=re.match(r'\s*(WO\d+)',thy['Wolfram.thy'][i-1]); 
        if not ax: continue
        have={n for r in secs['wolfram'] if r['id'].startswith(ax.group(1)) and re.split(r'[ ,]',r['id'])[0]==ax.group(1) for t,n in r['src']}
        for n in re.findall(r'PRS-(\d+)',m.group(1)):
            if int(n) not in have: errs.append(f'Wolfram {ax.group(1)} lacks thy source PRS-{n}')
# reverse index
rev={t:{} for t in ORDER}
for sec,rows in secs.items():
    for r in rows:
        for kind,lst in(('c',r['src']),('q',r['qual'])):
            for t,n in lst: rev[t].setdefault(n,[]).append((kind,sec,r['id']))
stats={}
for t in ORDER:
    rows=secs[t]; ax=[r for r in rows if r['kind'] in('axiom','definition','type')]
    comp={n for n,v in rev[t].items() if any(k=='c' for k,_,_ in v)}
    qual={n for n,v in rev[t].items() if any(k=='q' for k,_,_ in v)}-comp
    stats[t]={'props':len(rows),'sourced':sum(1 for r in rows if r['src']),'unsourced':[r['id'] for r in rows if not r['src']],'triplets':len(by[t]),'compressed':len(comp),'qual_only':len(qual),'none':len(by[t])-len(comp)-len(qual)}
def L(t,n,sec=None):
    lab=f'PRS-{n:02d}' if (sec==t) else f'{NAMES[t]} PRS-{n:02d}'
    return f'[{lab}]({url(t,n)})'
def cell(lst,sec): return ', '.join(L(t,n,sec) for t,n in lst) if lst else ''
out=[]
def tbl_props(sec):
    o=['| Proposition | Kind | In plain words | Compresses | Qualified or contested by |','| --- | --- | --- | --- | --- |']
    for r in secs[sec]:
        loc=f' ({r["file"]}:{r["line"]})' if r['file'] else ''
        o.append(f'| {r["id"]}{loc} | {r["kind"]} | {r["plain"]} | {cell(r["src"],sec) or "none in the vault"} | {cell(r["qual"],sec)} |')
    return o
def tbl_trip(t,only_matched):
    o=['| Triplet | What it is about | Compressed by | Qualifies or contests |','| --- | --- | --- | --- |']
    for x in trip[t]:
        v=rev[t].get(x['n'],[])
        if only_matched and not v: continue
        c='; '.join(dict.fromkeys(i for k,s,i in v if k=='c')); q='; '.join(dict.fromkeys(i for k,s,i in v if k=='q'))
        o.append(f'| {L(t,x["n"],t)} | {short(t,x["n"])} | {c} | {q} |')
    return o
def unmatched(t):
    return ', '.join(L(t,x['n'],t) for x in trip[t] if x['n'] not in rev[t])
json.dump({'sha':SHA,'stats':stats,'sections':{s:[{**r,'src':[f'{t}:PRS-{n:02d}' for t,n in r['src']],'qual':[f'{t}:PRS-{n:02d}' for t,n in r['qual']]} for r in rows] for s,rows in secs.items()},
  'triplets':{t:{f'PRS-{x["n"]:02d}':{'url':url(t,x['n']),'about':short(t,x['n'],160),'compressed_by':[i for k,s,i in rev[t].get(x['n'],[]) if k=='c'],'qualifies':[i for k,s,i in rev[t].get(x['n'],[]) if k=='q']} for x in trip[t]} for t in ORDER}},open('prs_formal_links.json','w'),indent=1,ensure_ascii=False)
import pickle;pickle.dump((secs,rev,stats),open('state.pkl','wb'))
if __name__=='__main__':
    print('ERRORS',len(errs)); [print(' ',e) for e in errs[:40]]
    for t in ORDER: print(t,{k:v for k,v in stats[t].items()})
    print('bridge rows',len(secs['bridges']),'unsourced',[r['id'] for r in secs['bridges'] if not r['src']])

# ---------- theorems: what each rests on (read from the proof text) ----------
def tokset(pid):
    return set(re.findall(r'[A-Za-z_][A-Za-z_0-9]*',pid.replace('TI1-TI4','TI1 TI2 TI3 TI4')))
KW=re.compile(r'^(theorem|lemma|section|subsection|text|definition|axiomatization|end|consts|typedecl)\b')
def theorems(sec):
    known={}
    for s2 in secs:
        for r in secs[s2]:
            if r['kind'] in('axiom','definition','bridge','assumption','type'):
                for tk in tokset(r['id']): known.setdefault(tk,r['id'])
    res=[];names={}
    for f in FILES[sec]:
        Ls=thy[f];i=0
        while i<len(Ls):
            m=re.match(r'(theorem|lemma)\s+(\w+)\s*:',Ls[i])
            if m:
                j=i+1
                while j<len(Ls) and not KW.match(Ls[j]): j+=1
                blk='\n'.join(Ls[i:j])
                cm=re.search(r'\\<comment>\s*\\<open>(.*?)\\<close>',blk,re.S)
                names[m.group(2)]={'kind':m.group(1),'file':f,'line':i+1,'blk':blk,'say':re.sub(r'\s+',' ',cm.group(1)).strip() if cm else ''}
                i=j
            else: i+=1
    def rests(n,seen=()):
        out=[]
        blk=names[n]['blk']
        for tk in re.findall(r'[A-Za-z_][A-Za-z_0-9]*',blk.split(':',1)[1]):
            base=tk[:-4] if tk.endswith('_def') else tk
            if base in names and base!=n and base not in seen: out+=rests(base,seen+(n,))
            elif base in known and (tk.endswith('_def') or re.match(r'^[A-Z]{1,3}\d+[ab]?$',base) or known[base].split()[0] in('E1','E2','E3','E4','H1','H2','H3','H4','K1','K2','K3','K4','K5','T1','T2','T3','T4','W1','W2','W3','W4','W5','W6','W7','W8','closed_everywhere','mirrored_everywhere')):
                out.append(known[base])
        return list(dict.fromkeys(out))
    direct={tk:r for r in secs[sec] if r['kind']=='theorem' for tk in tokset(r['id'])}
    for n,v in names.items():
        if v['kind']!='theorem': continue
        d=direct.get(n)
        res.append({'name':n,'file':v['file'],'line':v['line'],'say':v['say'],'rests':rests(n),'direct':d['src'] if d else []})
    return res
def tbl_thm(sec):
    o=['| Theorem | What it says | Rests on | Direct PRS match |','| --- | --- | --- | --- |']
    for r in theorems(sec):
        o.append(f'| {r["name"]} ({r["file"]}:{r["line"]}) | {r["say"]} | {", ".join(r["rests"])} | {cell(r["direct"],sec)} |')
    return o
if __name__=='__main__':
    n=0
    for s in secs:
        th=theorems(s); n+=len(th); print(s,len(th),'theorems; no rests:',[t['name'] for t in th if not t['rests']])
    print('total theorems',n)
