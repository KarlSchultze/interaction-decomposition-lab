"""Executable checks for C-059 through C-062."""
import numpy as np


def weighted_mean(x, w):
    return float(np.dot(x, w) / np.sum(w))


def check_c059():
    x = np.array([1.0, 4.0, 9.0, -2.0])
    w = np.array([1.0, 2.0, 3.0, 5.0])
    p = np.full_like(x, weighted_mean(x, w))
    e = np.full_like(x, 3.25)
    lhs = np.dot(w, (x - e) ** 2)
    rhs = np.dot(w, (x - p) ** 2) + np.dot(w, (p - e) ** 2)
    assert np.isclose(lhs, rhs)
    assert abs(np.dot(w, x - p)) < 1e-12


def check_c060():
    groups = [(np.array([1.0, 3.0]), np.array([1.0, 2.0])),
              (np.array([8.0, 10.0, 12.0]), np.array([3.0, 1.0, 4.0]))]
    xs = np.concatenate([g[0] for g in groups]); ws = np.concatenate([g[1] for g in groups])
    grand = weighted_mean(xs, ws)
    within = 0.0; between = 0.0
    for x, w in groups:
        mu = weighted_mean(x, w); total = np.sum(w)
        within += np.dot(w, (x - mu) ** 2); between += total * (mu - grand) ** 2
    assert np.isclose(np.dot(ws, (xs - grand) ** 2), within + between)


def check_c061():
    A = np.array([[1.0, 2.0], [-1.0, 3.0]])
    WH = np.diag([2.0, 5.0]); WZ = np.diag([7.0, 3.0])
    B = np.linalg.cholesky(WZ) @ A @ np.linalg.inv(np.linalg.cholesky(WH))
    sharp = np.linalg.svd(B, compute_uv=False)[0] ** 2
    generalized = np.linalg.eigvals(np.linalg.solve(WH, A.T @ WZ @ A)).real.max()
    assert np.isclose(sharp, generalized)


def incidence(n, edges):
    B = np.zeros((len(edges), n))
    for r, (i, j) in enumerate(edges): B[r, i] = 1; B[r, j] = -1
    return B


def check_c062():
    for n, edges, components in [(1, [], 1), (4, [(0,1),(1,2),(2,3)], 1),
                                  (5, [(0,1),(2,3)], 3)]:
        B = incidence(n, edges)
        rank = 0 if B.shape[0] == 0 else np.linalg.matrix_rank(B)
        assert rank == n - components
        assert n - rank == components


if __name__ == '__main__':
    check_c059(); check_c060(); check_c061(); check_c062()
    print('Sprint-001300 energy and incidence checks passed')
