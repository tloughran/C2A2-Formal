"""Maps every error in build_broken.log to a theorem name or N-number."""
import re,os,sys
H=os.path.dirname(os.path.abspath(__file__)); L=open(f'{H}/{sys.argv[1]}').read()
for m in sorted(set(re.findall(r'At command "(\w+)" \(line (\d+) of "([^"]*)"',L)),key=lambda m:(m[2],int(m[1]))):
    c,n,f=m; n=int(n); T=open(os.path.expanduser(f)).read().split('\n')[:n]
    nk=sum('nitpick[' in l for l in T); th=[l for l in T if re.match('theorem|lemma',l)][-1]
    print(f.split('checks/')[1].split('/C2A2')[0],n,c,f'N{nk}' if c=='nitpick' else th[:90])
