import re,json,sys,os
V=os.environ.get('VAULT',os.path.expanduser('~/Documents/Claude/Projects/RC Karpathy Wiki Project/wiki/traditions'))
TH=['levin','loughran','macintyre','friston','stump','carroll','hoffman','kastrup','wolfram','arkanihamed','mcgilchrist','fredrickson','hawkins','rohr','wright','fields']
out={}
for t in TH:
    L=open(f'{V}/{t}/prs_triplets.md',encoding='utf-8').read().split('\n')
    trip=[];cur=None
    for i,l in enumerate(L,1):
        m=re.match(r'^\**(PRS-(\d+))\**:?\**\s*$',l.strip()) if not l.startswith(' ') else None
        if m:
            cur={'id':m.group(1),'n':int(m.group(2)),'line':i,'f':{}};trip.append(cur);key=None;continue
        if cur is None: continue
        if l.startswith('## ') or l.strip()=='---':
            cur=None;continue
        m=re.match(r'^\s+([A-Z][A-Za-z ]+):\s*(.*)$',l)
        if m: key=m.group(1);cur['f'][key]=m.group(2)
        elif key and l.strip(): cur['f'][key]+=' '+l.strip()
    out[t]=trip
json.dump(out,open('trip.json','w'))
for t in TH: print(t,len(out[t]),[x['id'] for x in out[t] if not x['f'].get('Problem')][:5])
