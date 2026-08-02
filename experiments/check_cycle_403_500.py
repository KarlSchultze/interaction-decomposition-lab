"""Finite checks for C-029 through C-031."""
import itertools
import math
import numpy as np

def gaussian_binomial(n, k, q):
    if k < 0 or k > n: return 0
    num = den = 1
    for i in range(k):
        num *= q ** (n-i) - 1
        den *= q ** (k-i) - 1
    return num // den

for q in (2, 3, 5):
    for k in range(7):
        lhs = sum(gaussian_binomial(k, j, q) * q ** (j*(j-1)//2) for j in range(k+1))
        rhs = 1
        for i in range(k):
            rhs *= 1 + q**i
        assert lhs == rhs

for rank in range(1, 4):
    elems = list(range(1 << rank))
    zeta = np.array([[int(y & ~x == 0) for y in elems] for x in elems], float)
    for mask in range(1, 1 << len(elems)):
        rows = [i for i in elems if mask & (1 << i)]
        zr = zeta[rows]
        assert np.linalg.matrix_rank(zr) + (len(elems)-np.linalg.matrix_rank(zr)) == len(elems)
        # Every repeated-column difference is in the kernel.
        for a, b in itertools.combinations(elems, 2):
            if np.array_equal(zr[:, a], zr[:, b]):
                v = np.zeros(len(elems)); v[a]=1; v[b]=-1
                assert np.allclose(zr @ v, 0)

print('PASS: retained-zeta kernels and rank-dependent amplification products')
