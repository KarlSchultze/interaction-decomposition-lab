"""Deterministic falsification checks for Cycle 303-400."""
import itertools
import numpy as np


def conditional_matrix(states, keys):
    a = np.zeros((len(states), len(states)))
    groups = {}
    for i, state in enumerate(states):
        groups.setdefault(tuple(state[k] for k in keys), []).append(i)
    for members in groups.values():
        for i in members:
            a[i, members] = 1 / len(members)
    return a


def check_branch_stars():
    for branches in range(2, 7):
        states = list(itertools.product((0, 1), repeat=branches + 1))
        e0 = conditional_matrix(states, (0,))
        es = [conditional_matrix(states, (0, i)) for i in range(1, branches + 1)]
        for i in range(branches):
            for j in range(i + 1, branches):
                assert np.allclose(es[i] @ es[j], e0)
                assert np.allclose(es[j] @ es[i], e0)


def check_signature_merge():
    elements = range(4)
    retained = ({0, 1, 2, 3}, {1, 3}, {2, 3})
    signatures = {y: tuple(int(y in down) for down in retained) for y in elements}
    classes = {}
    for y, sig in signatures.items():
        classes.setdefault(sig, []).append(y)
    exact = [np.diag([y + 1.0, 2 * y + 1.0]) for y in elements]
    errors = [np.diag([0.001 * (y + 1), -0.0005 * (y + 1)]) for y in elements]
    for members in classes.values():
        lhs = np.linalg.norm(sum((errors[y] for y in members), np.zeros((2, 2))), 2)
        rhs = sum(np.linalg.norm(errors[y], 2) for y in members)
        assert lhs <= rhs + 1e-12
        assert np.allclose(sum((exact[y] for y in members), np.zeros((2, 2))),
                           sum((exact[y] + errors[y] for y in members), np.zeros((2, 2))) -
                           sum((errors[y] for y in members), np.zeros((2, 2))))


def check_poset_inversion():
    # Diamond: 0 < 1,2 < 3.
    leq = np.array([[1,1,1,1],[0,1,0,1],[0,0,1,1],[0,0,0,1]], dtype=bool)
    q = np.array([3., -2., 5., 7.])
    p = np.array([q[leq[:, x]].sum() for x in range(4)])
    recovered = np.zeros(4)
    for x in range(4):
        recovered[x] = p[x] - recovered[np.logical_and(leq[:, x], np.arange(4) != x)].sum()
    assert np.allclose(recovered, q)


if __name__ == "__main__":
    check_branch_stars()
    check_signature_merge()
    check_poset_inversion()
    print("Cycle 303-400 checks passed: branch stars 2-6, signature bounds, poset inversion")
