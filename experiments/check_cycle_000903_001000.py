"""Executable checks for the Sprint-000903--001000 locality cycle."""

from itertools import combinations
import numpy as np


def subsets(n):
    return tuple(range(1 << n))


def leq(a, b):
    return (a & b) == a


def zeta(domain):
    return np.array([[int(leq(y, x)) for y in domain] for x in domain], dtype=int)


def mobius(domain):
    return np.rint(np.linalg.inv(zeta(domain))).astype(int)


def is_downset(domain):
    d = set(domain)
    return all(not leq(y, x) or y in d for x in d for y in range(max(d, default=0) + 1))


def check_restriction_naturality():
    domain = subsets(4)
    primitive = np.arange(1, 17)
    cumulative = zeta(domain) @ primitive
    ideals = [tuple(x for x in domain if bin(x).count("1") <= r) for r in range(5)]
    for ideal in ideals:
        assert is_downset(ideal)
        idx = [domain.index(x) for x in ideal]
        assert np.array_equal(mobius(ideal) @ cumulative[idx], primitive[idx])


def check_non_downset_failure():
    # On chain 0<1<2, restriction to {1,2} loses the contribution at 0.
    global_zeta = np.tril(np.ones((3, 3), dtype=int))
    primitive = np.array([5, 7, 11])
    cumulative = global_zeta @ primitive
    local = np.array([[1, 0], [1, 1]])
    recovered = np.linalg.inv(local).astype(int) @ cumulative[[1, 2]]
    assert not np.array_equal(recovered, primitive[[1, 2]])
    positive = (0, 1)
    assert np.array_equal(mobius(positive) @ cumulative[[0, 1]], primitive[[0, 1]])


def check_gluing_and_noise():
    domain = subsets(3)
    charts = [(0, 1, 2, 3), (0, 1, 4, 5), (0, 2, 4, 6), (0, 1, 2, 3, 4, 5, 6, 7)]
    primitive = np.array([2, -1, 3, 4, -2, 1, 5, -3])
    cumulative = zeta(domain) @ primitive
    glued = {}
    for chart in charts:
        for x, value in zip(chart, cumulative[list(chart)]):
            assert x not in glued or glued[x] == value
            glued[x] = value
    assert np.array_equal(np.array([glued[x] for x in domain]), cumulative)
    assert np.array_equal(mobius(domain) @ cumulative, primitive)

    # Orthogonal projection onto compatible copies is nonexpansive in l2.
    observations = np.array([4.0, 8.0])
    corrected = np.repeat(observations.mean(), 2)
    target = np.array([6.0, 6.0])
    assert np.linalg.norm(corrected - target) <= np.linalg.norm(observations - target) + 1e-12


def check_products():
    d1, d2 = (0, 1, 2, 3), (0, 1)
    assert is_downset(d1) and is_downset(d2)
    assert np.array_equal(zeta(d1), np.kron(zeta((0, 1)), zeta((0, 1))))
    assert np.array_equal(mobius(d1), np.kron(mobius((0, 1)), mobius((0, 1))))
    # {00,01,10} is a down-set but not a rectangle, so its zeta shape cannot
    # equal a full two-factor Kronecker product.
    nonrectangular = (0, 1, 2)
    assert zeta(nonrectangular).shape == (3, 3)
    assert zeta(nonrectangular).shape != np.kron(zeta((0, 1)), zeta((0, 1))).shape


if __name__ == "__main__":
    check_restriction_naturality()
    check_non_downset_failure()
    check_gluing_and_noise()
    check_products()
    print("Sprint-001000 locality checks passed")
