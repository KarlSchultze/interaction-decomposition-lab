"""Deterministic checks added during Sprints 203–300."""

from fractions import Fraction
from itertools import product


def conditional_projection(partition):
    n = sum(len(block) for block in partition)
    matrix = [[Fraction(0) for _ in range(n)] for _ in range(n)]
    for block in partition:
        weight = Fraction(1, len(block))
        for i in block:
            for j in block:
                matrix[i][j] = weight
    return matrix


def multiply(a, b):
    return [
        [sum(a[i][k] * b[k][j] for k in range(len(b))) for j in range(len(b))]
        for i in range(len(a))
    ]


def check_three_branch():
    states = list(product(range(2), repeat=4))

    def partition(indices):
        groups = {}
        for i, state in enumerate(states):
            groups.setdefault(tuple(state[j] for j in indices), []).append(i)
        return list(groups.values())

    pz = conditional_projection(partition((0,)))
    branches = [
        conditional_projection(partition((0, 1))),
        conditional_projection(partition((0, 2))),
        conditional_projection(partition((0, 3))),
    ]
    for i in range(3):
        for j in range(i + 1, 3):
            assert multiply(branches[i], branches[j]) == pz
            assert multiply(branches[j], branches[i]) == pz


def check_noncommuting_control():
    # Uniform mass on five atoms; the two partitions have a common constant
    # space but their averaging projections do not commute.
    p = conditional_projection([[0, 1], [2, 3, 4]])
    q = conditional_projection([[0, 1, 2], [3, 4]])
    assert multiply(p, q) != multiply(q, p)


def mobius(elements, leq):
    mu = {}
    for x in elements:
        for y in elements:
            if not leq(x, y):
                continue
            if x == y:
                mu[x, y] = 1
            else:
                mu[x, y] = -sum(
                    mu[x, z] for z in elements if leq(x, z) and leq(z, y) and z != y
                )
    return mu


def check_small_lattices():
    n5 = ("0", "a", "b", "c", "1")
    order = {
        "0": {"0", "a", "b", "c", "1"},
        "a": {"a", "b", "1"},
        "b": {"b", "1"},
        "c": {"c", "1"},
        "1": {"1"},
    }
    mu = mobius(n5, lambda x, y: y in order[x])
    assert sum(abs(mu[x, "1"]) for x in n5) == 4

    for rank in range(1, 9):
        masks = tuple(range(1 << rank))
        bm = mobius(masks, lambda x, y: x & y == x)
        assert sum(abs(bm[x, masks[-1]]) for x in masks) == 2**rank


if __name__ == "__main__":
    check_three_branch()
    check_noncommuting_control()
    check_small_lattices()
    print("PASS: cycle 203–300 semilattice and dependent-information checks")
