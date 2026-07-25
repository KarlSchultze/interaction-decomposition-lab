from fractions import Fraction

def mobius(v,n):
 out={}
 for a in range(1<<n):
  b=a;t=Fraction(0)
  while True:
   t+=(-1)**(bin(a).count("1")-bin(b).count("1"))*v[b]
   if b==0: break
   b=(b-1)&a
  out[a]=t
 return out

cases=0
for n in range(8):
 f={s:Fraction(3*s-2*bin(s).count("1"),7) for s in range(1<<n)}
 e={s:Fraction((-1)**(s+bin(s).count("1")),11) for s in f}
 g={s:f[s]+e[s] for s in f}; mf=mobius(f,n); mg=mobius(g,n); d=max(map(abs,e.values()))
 for a in f:
  assert abs(mf[a]-mg[a])<=2**bin(a).count("1")*d; cases+=1
print(f"PASS: stability verified in {cases} rational cases")
