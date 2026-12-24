"""fin/: the delivered drafts; one proof method changed. Imports point at the base heap."""
import os
H=os.path.dirname(os.path.abspath(__file__)); D='C2A2_Integration_Rohr_Wright_Ruled.thy'
def one(t,a,b): assert t.count(a)==1,(a,t.count(a)); return t.replace(a,b)
t=open(f'{H}/{D}').read()
t=one(t,'  unfolding rwdefining_def using K8 TI2 rwfruitful_def rwbears_fruit_def rwdefining_def by meson\n',
        '  using K8 once_through_always_through unfolding rwfruitful_def rwbears_fruit_def by meson\n')
open(f'{H}/final/{D}','w').write(t)
t=one(t,'imports Rohr Wright Loughran','imports Rwr_Base.Rohr Rwr_Base.Wright Rwr_Base.Loughran')
open(f'{H}/fin/{D}','w').write(t)
L='C2A2_Loughran_Rulings_1223.thy'
os.makedirs(f'{H}/finl',exist_ok=True); open(f'{H}/finl/{L}','w').write(one(open(f'{H}/{L}').read(),'imports Loughran','imports Rwr_Base.Loughran'))
