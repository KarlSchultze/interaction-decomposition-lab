from fractions import Fraction
from itertools import product

def states(sz): return list(product(*[range(x) for x in sz]))
def E(v,sz,keep):
 xs=states(sz);return {x:sum((v[y] for y in xs if all(y[i]==x[i] for i in keep)),Fraction(0))/sum(1 for y in xs if all(y[i]==x[i] for i in keep)) for x in xs}
def P(v,sz,a):
 out={x:Fraction(0) for x in states(sz)};b=a
 while True:
  z=E(v,sz,{i for i in range(len(sz)) if b>>i&1});sg=(-1)**(bin(a).count("1")-bin(b).count("1"))
  out={x:out[x]+sg*z[x] for x in out}
  if b==0:return out
  b=(b-1)&a
cases=0
for sz in [(2,),(2,2),(2,3),(2,2,2)]:
 xs=states(sz);v={x:Fraction(sum((i+2)*(u+1) for i,u in enumerate(x)),7)+Fraction((sum(x)+1)**2,11) for x in xs};ps=[P(v,sz,a) for a in range(1<<len(sz))]
 assert {x:sum((z[x] for z in ps),Fraction(0)) for x in xs}==v
 for a in range(len(ps)):
  for b in range(len(ps)):
   ip=sum((ps[a][x]*ps[b][x] for x in xs),Fraction(0))/len(xs)
   if a!=b:assert ip==0
   cases+=1
print(f"PASS: product decomposition verified in {cases} component-pair cases")
