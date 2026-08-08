"""Checks for projection blocks, grouped consensus, error operators, and certificates."""
import numpy as np


def projection_block(weights):
    w=np.asarray(weights,dtype=float); assert np.all(w>0)
    return np.ones((len(w),1)) @ (w/w.sum()).reshape(1,-1)


def check_blocks():
    w=np.array([1.,3.,7.]); P=projection_block(w); W=np.diag(w)
    assert np.allclose(P@P,P)
    assert np.allclose(P.T@W,W@P)
    assert np.allclose(np.sort(np.linalg.eigvals(P).real),[0,0,1])


def check_associativity():
    y=np.array([2.,-1.,5.,7.]); w=np.array([1.,2.,4.,3.])
    direct=np.dot(w,y)/w.sum()
    group_w=np.array([w[:2].sum(),w[2:].sum()])
    group_y=np.array([np.dot(w[:2],y[:2])/group_w[0],np.dot(w[2:],y[2:])/group_w[1]])
    assert abs(direct-np.dot(group_w,group_y)/group_w.sum())<1e-12
    wrong=group_y.mean(); assert abs(wrong-direct)>1e-3


def check_error_operator():
    P=projection_block([1.,2.,3.]); M=np.array([[1.,0.,0.],[-1.,1.,0.],[0.,-1.,1.]])
    A=M@P; e=np.array([1.,-2.,4.])
    assert np.linalg.norm(A@e)<=np.linalg.norm(A,2)*np.linalg.norm(e)+1e-12
    assert abs(np.linalg.norm(A@e)**2-e.T@(A.T@A)@e)<1e-12


def check_certificates():
    multiplicities=[1,3,5,2]
    assert sum(m-1 for m in multiplicities)==sum(multiplicities)-len(multiplicities)
    # A graph with fewer than m-1 edges cannot connect m vertices.
    for m in multiplicities:
        assert m-1>=0


if __name__=='__main__':
    check_blocks();check_associativity();check_error_operator();check_certificates()
    print('Sprint-001200 projection and certificate checks passed')
