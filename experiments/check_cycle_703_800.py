import itertools, numpy as np

# C-039: nonzero image of a kernel vector prevents representative independence.
A=np.array([[1.,0.,1.]]); B=np.eye(2); T=np.array([[1.,0.,0.],[0.,0.,1.]])
k=np.array([1.,0.,-1.]); assert np.allclose(A@k,0) and np.linalg.norm(B@T@k)>0

# C-040: telescoping bound for two factors.
A1=np.array([[1.,2.],[0.,1.]]); A2=np.array([[2.,0.],[1.,1.]])
B1=A1+0.01*np.eye(2); B2=A2-0.02*np.eye(2)
lhs=np.linalg.norm(np.kron(A1,A2)-np.kron(B1,B2),2)
rhs=np.linalg.norm(A1,2)*np.linalg.norm(A2-B2,2)+np.linalg.norm(A1-B1,2)*np.linalg.norm(B2,2)
assert lhs<=rhs+1e-12

# C-041: deletion requires recomputation.
z4=np.array([[1,1,1,1],[0,1,0,1],[0,0,1,1],[0,0,0,1]],int)
m4=np.rint(np.linalg.inv(z4)).astype(int); idx=[0,1,3]
z3=z4[np.ix_(idx,idx)]; m3=np.rint(np.linalg.inv(z3)).astype(int)
assert m3[0,2]==0 and m4[np.ix_(idx,idx)][0,2]==1

# C-042: restricted down-set transform and inverse.
for r in range(1,7):
  masks=list(range(2**r)); D=[x for x in masks if x.bit_count()<=max(0,r-2)]
  f={x:x*x-3*x+1 for x in D}; g=f.copy(); updates=0
  for bit in range(r):
    for x in D:
      if x&(1<<bit): g[x]+=g[x^(1<<bit)]; updates+=1
  h=g.copy()
  for bit in range(r):
    for x in D:
      if x&(1<<bit): h[x]-=h[x^(1<<bit)]
  assert h==f and updates<=r*len(D)
print('PASS: C-039 through C-042 sensitivity, tensor, subposet, and down-set checks')
