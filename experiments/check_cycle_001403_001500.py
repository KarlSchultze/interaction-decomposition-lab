import numpy as np

def check():
    L=np.array([[1.,-1.,0.],[-1.,1.,0.],[0.,0.,0.]])
    b=np.array([0.,1.,-1.]);L2=L+2*np.outer(b,b)
    assert np.all(np.linalg.eigvalsh(L2)+1e-12>=np.linalg.eigvalsh(L))
    for a in [0.,.5,5.]:
        Q=np.linalg.inv(np.eye(3)+a*L);Q2=np.linalg.inv(np.eye(3)+a*L2)
        assert np.linalg.eigvalsh(Q-Q2).min()>-1e-10
        assert np.trace(Q2)<=np.trace(Q)+1e-10
    assert np.isclose(np.trace(np.linalg.inv(np.eye(3)+1e7*L2)),1,atol=1e-5)
    # Two-vertex singular limit: hard first gives consensus; delete first gives identity.
    P=np.ones((2,2))/2
    for eps in [1.,1e-3,1e-6]:
        Le=eps*np.array([[1.,-1.],[-1.,1.]])
        alpha=1e8/eps
        assert np.linalg.norm(np.linalg.inv(np.eye(2)+alpha*Le)-P,2)<1e-5
    assert np.allclose(np.linalg.inv(np.eye(2)+100*np.zeros((2,2))),np.eye(2))

if __name__=='__main__':check();print('Sprint-001500 monotonicity and singular-limit checks passed')
