"""Executable checks for C-063 through C-066."""
import numpy as np


def incidence(n, edges):
    B=np.zeros((len(edges),n))
    for k,(i,j) in enumerate(edges): B[k,i]=1;B[k,j]=-1
    return B


def check_c063():
    edges=[(0,1),(1,2),(2,3)];g=np.array([2.,5.,3.]);B=incidence(4,edges);L=B.T@np.diag(g)@B;x=np.array([1.,4.,-2.,3.])
    assert np.isclose(x@L@x,sum(g[k]*(x[i]-x[j])**2 for k,(i,j) in enumerate(edges)))
    assert np.allclose(L,L.T);assert np.linalg.eigvalsh(L).min()>-1e-12
    assert np.linalg.matrix_rank(L)==3;assert np.allclose(L@np.ones(4),0)


def check_c064():
    B=incidence(4,[(0,1),(1,2),(2,3)]);L=B.T@B;P=np.ones((4,4))/4
    vals=np.linalg.eigvalsh(L);gap=vals[1]
    for a in [1.,10.,100.]:
        R=np.linalg.inv(np.eye(4)+a*L)
        assert np.linalg.norm(R-P,2)<=1/(1+a*gap)+1e-10
    assert np.linalg.norm(np.linalg.inv(np.eye(4)+1e6*L)-P,2)<1e-5


def check_c065():
    B1=incidence(2,[(0,1)]);B2=incidence(3,[(0,1),(1,2)]);L1=B1.T@B1;L2=B2.T@B2
    L=np.block([[L1,np.zeros((2,3))],[np.zeros((3,2)),L2]])
    a=7.;R=np.linalg.inv(np.eye(5)+a*L)
    expected=np.block([[np.linalg.inv(np.eye(2)+a*L1),np.zeros((2,3))],[np.zeros((3,2)),np.linalg.inv(np.eye(3)+a*L2)]])
    assert np.allclose(R,expected)


def check_c066():
    # On a tree the unique unit flow uses every path edge, so energies add as resistances.
    conductance=np.array([2.,4.,5.]);path_resistance=np.sum(1/conductance)
    assert np.isclose(path_resistance,.5+.25+.2)
    # Direct Laplacian pseudoinverse agrees for the endpoint resistance.
    B=incidence(4,[(0,1),(1,2),(2,3)]);L=B.T@np.diag(conductance)@B;q=np.array([1.,0.,0.,-1.])
    assert np.isclose(q@np.linalg.pinv(L)@q,path_resistance)


if __name__=='__main__':
    check_c063();check_c064();check_c065();check_c066();print('Sprint-001400 penalty and resistance checks passed')
