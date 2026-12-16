"""Draft map rows for thinkers whose .thy files cite PRS ids inline.
Deterministic transcription, no judgment: each axiom/definition gets a row (unsourced
if its comment names no PRS); theorems and types get a row only if their comment
names a PRS id.  Plain words = the file's own comment; if none, the formula.
Every id is credited to the file's own thinker (a possessive-name guess was wrong, 2026-12-15)."""
import re,sys,os
THY=os.path.expanduser('~/C2A2-Formal')
NAMES={'levin':'Levin','loughran':'Loughran','macintyre':'MacIntyre','friston':'Friston','stump':'Stump','carroll':'Carroll','hoffman':'Hoffman','kastrup':'Kastrup','wolfram':'Wolfram','arkanihamed':'Arkani-Hamed','mcgilchrist':'McGilchrist','fredrickson':'Fredrickson','hawkins':'Hawkins','rohr':'Rohr','wright':'Wright','fields':'Fields'}
BYNAME={v:k for k,v in NAMES.items()}
def ids(txt):
    out=[]
    for m in re.finditer(r'PRS-(\d+)((?:\s*(?:,|\.\.|-)\s*(?:PRS-)?\d+)*)',txt):
        who=None   # 2026-12-15: a "<Thinker>'s" prefix guess credited Fredrickson's own PRS-36..38 to Rohr; ids are the file's own thinker's
        nums=[int(m.group(1))]
        for sep,n in re.findall(r'\s*(,|\.\.|-)\s*(?:PRS-)?(\d+)',m.group(2)):
            n=int(n)
            if sep in('..','-') and n>nums[-1]: nums+=list(range(nums[-1]+1,n+1))
            else: nums.append(n)
        out+=[f'{who}:{n}' if who else str(n) for n in nums]
    return list(dict.fromkeys(out))
def clean(s): return re.sub(r'\s+',' ',re.sub(r'\\<(\w+)>',lambda m:{'longrightarrow':'->','Longrightarrow':'=>','and':'&','or':'|','not':'~','exists':'EX','forall':'ALL','le':'<=','Rightarrow':'=>'}.get(m.group(1),m.group(1)),s)).strip().replace('|','/')
def comment(L,i):
    txt=L[i]
    for j in range(i+1,min(i+4,len(L))):
        if re.match(r'^\s+[A-Z]{2,4}\d+[a-z]?:|^(definition|theorem|lemma|typedecl|axiomatization)\b|^\s*\(\*',L[j]): break
        txt+=' '+L[j]
    c=re.search(r'\\<comment>\s*\\<open>(.*?)(\\<close>|$)',txt)
    if c: return clean(c.group(1))
    if i>0 and L[i-1].rstrip().endswith('*)'):          # Fields style: (* ... *) just above
        j=i-1
        while j>0 and '(*' not in L[j]: j-=1
        return clean(' '.join(L[j:i]).replace('(*','').replace('*)',''))
    return ''
def groups(L):   # Fredrickson: comments inside fr_model name groups "FR2a-b", "FR5-6"
    g={}
    for l in L:
        m=re.search(r'\\<comment>\s*\\<open>(FR\d[a-z]?(?:-[a-z0-9])?)\.\s+(.*?)\\<close>',l)
        if not m: continue
        lab,say=m.groups(); base=re.match(r'FR(\d)([a-z]?)(?:-([a-z0-9]))?',lab)
        n,a,b=base.groups()
        if b and b.isdigit(): names=[f'FR{k}' for k in range(int(n),int(b)+1)]
        elif b: names=[f'FR{n}{chr(c)}' for c in range(ord(a),ord(b)+1)]
        else: names=[f'FR{n}{a}']
        g[tuple(names)]=clean(say)
    return g
def rows(fname):
    L=open(f'{THY}/{fname}',encoding='utf-8').read().split('\n')
    start=next(i for i,l in enumerate(L) if l.startswith('typedecl') or l.startswith('begin'))
    out=[];grp=groups(L);done=set()
    for i in range(start,len(L)):
        l=L[i]
        if m:=re.match(r'^\s+([A-Z]{2,4}\d+[a-z]?):\s*"(.*?)"',l): kind,pid,formula='axiom',m.group(1),m.group(2)
        elif m:=re.match(r'^(definition|theorem|typedecl)\s+(\w+)',l):
            kind={'typedecl':'type'}.get(m.group(1),m.group(1)); pid=('type ' if kind=='type' else '')+m.group(2); formula=''
        elif m:=re.match(r'^lemma\s+(FR\d[a-z]?)\s*:',l):
            g=next(k for k in grp if m.group(1) in k)
            if g in done: continue
            done.add(g); out.append((', '.join(g),'axiom',grp[g]+' (derived from the single axiom FR)',ids(grp[g]))); continue
        else: continue
        say=comment(L,i); ns=ids(say)
        if kind in('theorem','type') and not ns: continue
        if kind=='definition' and pid=='fr_model': say='All of the axioms stated once, as one model; FR asserts it and FR1a-FR6 are derived from it.'
        out.append((pid,kind,say or f'(formula) {clean(formula)}',ns))
    return out
if __name__=='__main__':
    for sec,files in [a.split('=') for a in sys.argv[1:]]:
        print('@'+sec)
        for f in files.split(','):
            for pid,kind,say,ns in rows(f): print(f'{pid} | {kind} | {say} | {" ".join(ns)} |')
