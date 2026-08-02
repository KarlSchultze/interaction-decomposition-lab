import math, numpy as np

# C-043: zero restriction iff representative independence in a concrete model.
A=np.array([[1.,0.,1.]]); k=np.array([1.,0.,-1.]); assert np.allclose(A@k,0)
T0=np.array([[1.,0.,1.]]); assert np.allclose(T0@k,0)
T1=np.array([[1.,0.,0.]]); assert not np.allclose(T1@k,0)

# C-044: relative tensor product bound.
B=[np.array([[1.,.2],[0.,2.]]),np.array([[2.,0.],[.1,1.]])]
d=[.03,.04]; A2=[B[i]+d[i]*B[i] for i in range(2)]
lhs=np.linalg.norm(np.kron(*A2)-np.kron(*B),2)
rhs=((1+d[0])*(1+d[1])-1)*np.linalg.norm(B[0],2)*np.linalg.norm(B[1],2)
assert lhs<=rhs+1e-12

# C-045 and C-046.
for r in range(1,11):
  universe=range(2**r)
  for d0 in range(r+1):
    D={x for x in universe if x.bit_count()<=d0}
    assert len(D)==sum(math.comb(r,k) for k in range(d0+1))
    covers=sum(x.bit_count() for x in D)
    exact=r*sum(math.comb(r-1,j) for j in range(d0)) if d0 else 0
    assert covers==exact
  D1={x for x in universe if x.bit_count()<=r//2}; D2={x for x in universe if (x & ~((1<<(max(1,r-1)))-1))==0}
  for D in (D1|D2,D1&D2):
    assert all((x^(1<<b)) in D for x in D for b in range(r) if x&(1<<b))
print('PASS: C-043 through C-046 zero, relative tensor, and down-set count checks')
