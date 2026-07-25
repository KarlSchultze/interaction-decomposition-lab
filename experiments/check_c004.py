"""Deterministic l1-norm checks for C-004; supporting evidence only."""

from fractions import Fraction
from itertools import combinations


def l1(vector):
    return sum(abs(value) for value in vector)


def main():
    checked = 0
    for count in range(1, 10):
        components = [
            (Fraction(i - 3, i + 1), Fraction(2 * i + 1, i + 2))
            for i in range(count)
        ]
        for kept_size in range(count + 1):
            for kept in combinations(range(count), kept_size):
                kept = set(kept)
                remainder = tuple(
                    sum(component[j] for i, component in enumerate(components) if i not in kept)
                    for j in range(2)
                )
                bound = sum(l1(component) for i, component in enumerate(components) if i not in kept)
                if l1(remainder) > bound:
                    raise AssertionError((count, kept))
                checked += 1
    print(f"PASS: C-004 verified in {checked} deterministic rational cases")


if __name__ == "__main__":
    main()
