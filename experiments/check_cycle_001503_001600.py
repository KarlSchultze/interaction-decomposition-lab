import numpy as np

def q(alpha, epsilon):
    L = epsilon*np.array([[1.,-1.],[-1.,1.]])
    return np.linalg.inv(np.eye(2)+alpha*L)

P=np.ones((2,2))/2
for tau in (0.0,0.25,2.0,100.0):
    got=q(tau/0.01 if tau else 0.0,0.01)
    want=P+(1/(1+2*tau))*(np.eye(2)-P)
    assert np.allclose(got,want)

rng=np.random.default_rng(7)
X=rng.normal(size=(5,5));L=X.T@X;b=rng.normal(size=5);alpha=.8;eps=.3
A=np.eye(5)+alpha*L
left=np.linalg.inv(A+alpha*eps*np.outer(b,b))
right=np.linalg.inv(A)-(alpha*eps*np.outer(np.linalg.solve(A,b),np.linalg.solve(A,b)))/(1+alpha*eps*b@np.linalg.solve(A,b))
assert np.allclose(left,right)

def path_lap(n):
    B=np.zeros((n-1,n))
    for i in range(n-1): B[i,i]=1;B[i,i+1]=-1
    return B.T@B
n1,n2=3,5
L0=np.zeros((n1+n2,n1+n2));L0[:n1,:n1]=path_lap(n1);L0[n1:,n1:]=path_lap(n2)
b=np.zeros(n1+n2);b[n1-1]=1;b[n1]=-1
coef=1/n1+1/n2
for eps in (1e-3,5e-4,2e-4):
    vals=np.linalg.eigvalsh(L0+eps*np.outer(b,b))
    assert abs(vals[1]/eps-coef)<0.01

print('cycle 001503-001600 checks passed')
