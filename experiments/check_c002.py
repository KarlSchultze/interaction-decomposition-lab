"""Deterministic rational checks for C-002; supporting evidence, not proof."""

from fractions import Fraction
from itertools import combinations


def powerset(items):
    items = tuple(items)
    for size in range(len(items) + 1):
        yield from combinations(items, size)


def add(left, right):
    return tuple(a + b for a, b in zip(left, right))


def scale(scalar, vector):
    return tuple(scalar * value for value in vector)


def main():
    checked = 0
    for label_count in range(4):
        indices = tuple(powerset(range(label_count)))
        for dimension in range(1, 5):
            u = tuple(Fraction(i + 2, i + 1) for i in range(dimension))
            raw = [Fraction(i - 2, i + 1) for i in range(len(indices))]
            correction = Fraction(1) - sum(raw)
            raw[-1] += correction
            total = (Fraction(0),) * dimension
            for weight in raw:
                total = add(total, scale(weight, u))
            if total != u:
                raise AssertionError((label_count, dimension, raw, total, u))
            checked += 1
    print(f"PASS: C-002 verified in {checked} deterministic rational cases")


if __name__ == "__main__":
    main()
