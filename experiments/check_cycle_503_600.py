"""Deterministic checks for C-032 through C-034."""
import numpy as np

rng = np.random.default_rng(503600)

# Quotient descent: construct A and a T that annihilates ker(A) through T=C A.
for _ in range(50):
    A = rng.integers(-2, 3, size=(3, 5)).astype(float)
    C = rng.integers(-2, 3, size=(4, 3)).astype(float)
    T = C @ A
    _, _, vh = np.linalg.svd(A)
    rank = np.linalg.matrix_rank(A)
    kernel = vh[rank:].T
    assert np.allclose(T @ kernel, 0, atol=1e-10)

# Chain zeta matrices: product transform and inverse factor exactly.
def chain_zeta(n):
    return np.array([[int(j <= i) for j in range(n)] for i in range(n)], float)

for a in range(2, 6):
    for b in range(2, 5):
        za, zb = chain_zeta(a), chain_zeta(b)
        zp = np.kron(za, zb)
        mp = np.linalg.inv(zp)
        assert np.allclose(mp, np.kron(np.linalg.inv(za), np.linalg.inv(zb)))
        row = a*b-1
        assert np.isclose(np.abs(mp[row]).sum(),
                          np.abs(np.linalg.inv(za)[a-1]).sum() * np.abs(np.linalg.inv(zb)[b-1]).sum())

print('PASS: quotient descent and tensor-factorized transforms/amplification')
