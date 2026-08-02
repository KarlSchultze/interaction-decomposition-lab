from itertools import product
import numpy as np

def kron_all(xs):
    out=np.array([[1]],dtype=int)
    for x in xs: out=np.kron(out,x)
    return out

z=np.array([[1,1],[0,1]],dtype=int)
m=np.array([[1,-1],[0,1]],dtype=int)
for n in range(1,6):
    zn=kron_all([z]*n); mn=kron_all([m]*n)
    assert np.array_equal(zn@mn,np.eye(2**n,dtype=int))
    assert max(np.abs(mn).sum(axis=1))==2**n

# Deleted Boolean-square element leaves a three-chain; its long Mobius entry is zero.
z3=np.array([[1,1,1],[0,1,1],[0,0,1]],dtype=int)
m3=np.array([[1,-1,0],[0,1,-1],[0,0,1]],dtype=int)
assert np.array_equal(z3@m3,np.eye(3,dtype=int)) and m3[0,2]==0
assert kron_all([m,m])[0,3]==1

for r in range(9):
    direct=sum(1 for a in range(2**r) for b in range(2**r) if a!=b and (a&b)==a)
    assert direct==3**r-2**r
    fast=0
    values=list(range(2**r))
    for bit in range(r):
        for mask in range(2**r):
            if mask&(1<<bit):
                values[mask]+=values[mask^(1<<bit)]; fast+=1
    assert fast==(0 if r==0 else r*2**(r-1))

# Representative-independence and composition in a concrete quotient model.
za=np.array([[1,0,1],[0,1,0]],dtype=int)
zb=np.array([[1,0],[0,1]],dtype=int)
t=np.array([[1,0,1],[0,1,0]],dtype=int)
u=np.array([[2,1],[1,3]],dtype=int)
k=np.array([1,0,-1])
assert np.array_equal(za@k,np.zeros(2,dtype=int))
assert np.array_equal(zb@(t@k),np.zeros(2,dtype=int))
for a in product(range(-2,3),repeat=3):
    a=np.array(a)
    assert np.array_equal(u@(t@(a+k)),u@(t@a))
print('PASS: C-035 through C-038 quotient, product, deletion, and Boolean-count checks')
