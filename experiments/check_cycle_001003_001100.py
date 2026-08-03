"""Exact checks for Sprint-001003--001100 cover architecture."""

from collections import defaultdict
import numpy as np


def leq(a, b):
    return (a & b) == a


def zeta(domain):
    return np.array([[int(leq(y, x)) for y in domain] for x in domain], dtype=float)


def mobius(domain):
    return np.linalg.inv(zeta(domain))


def restrict(values, domain):
    return np.array([values[x] for x in domain], dtype=float)


def glue(charts, local):
    out = {}
    for chart, values in zip(charts, local):
        for x, value in zip(chart, values):
            if x in out:
                assert abs(out[x] - value) < 1e-10
            out[x] = float(value)
    return out


def weighted_consensus(charts, observations, weights):
    buckets = defaultdict(list)
    for chart, values, chart_weights in zip(charts, observations, weights):
        for x, value, weight in zip(chart, values, chart_weights):
            assert weight > 0
            buckets[x].append((float(value), float(weight)))
    means = {x: sum(v*w for v, w in pairs) / sum(w for _, w in pairs)
             for x, pairs in buckets.items()}
    return [np.array([means[x] for x in chart]) for chart in charts]


def weighted_sqnorm(vectors, weights):
    return sum(float(np.dot(w, v*v)) for v, w in zip(vectors, weights))


def check_equalizer_and_inversion():
    p = tuple(range(8))
    charts = ((0, 1, 2, 3), (0, 1, 4, 5), (0, 2, 4, 6), p)
    primitive = np.array([3, -1, 2, 5, -2, 4, 1, -3], dtype=float)
    cumulative = zeta(p) @ primitive
    local = [restrict(cumulative, d) for d in charts]
    glued = glue(charts, local)
    assert tuple(sorted(glued)) == p
    for d, f_d in zip(charts, local):
        assert np.allclose(mobius(d) @ f_d, restrict(primitive, d))

    # A non-cover cannot determine the omitted coordinate.
    incomplete = charts[:3]
    assert 7 not in glue(incomplete, local[:3])


def check_weighted_projection():
    charts = ((0, 1), (0, 2), (0, 1, 2))
    truth_global = np.array([2.0, -1.0, 4.0])
    truth = [restrict(truth_global, d) for d in charts]
    observations = [truth[0] + [1.0, -2.0], truth[1] + [-1.0, 3.0], truth[2] + [0.5, 1.0, -1.0]]
    weights = [np.array([1.0, 2.0]), np.array([3.0, 1.0]), np.array([2.0, 4.0, 5.0])]
    corrected = weighted_consensus(charts, observations, weights)
    before = weighted_sqnorm([y-e for y, e in zip(observations, truth)], weights)
    after = weighted_sqnorm([c-e for c, e in zip(corrected, truth)], weights)
    assert after <= before + 1e-10


def check_refinement_and_counts():
    p = tuple(range(8))
    coarse = (p,)
    refined = ((0, 1, 2, 3), (0, 1, 4, 5), (0, 2, 4, 6), p)
    values = np.arange(8, dtype=float)
    assert glue(coarse, [values]) == glue(refined, [restrict(values, d) for d in refined])

    occurrences = sum(len(d) for d in refined)
    minimal_comparisons = occurrences - len(p)
    per_point = defaultdict(int)
    for d in refined:
        for x in d:
            per_point[x] += 1
    assert minimal_comparisons == sum(k-1 for k in per_point.values())

    local_pairs = sum(sum(1 for x in d for y in d if leq(y, x)) for d in refined)
    assert local_pairs > 0


if __name__ == "__main__":
    check_equalizer_and_inversion()
    check_weighted_projection()
    check_refinement_and_counts()
    print("Sprint-001100 cover architecture checks passed")
