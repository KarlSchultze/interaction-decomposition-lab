"""Exhaustive small-instance check for candidate C-001.

This experiment is supporting evidence and is not used as deductive proof.
"""

from fractions import Fraction
from itertools import combinations


def powerset(items):
    items = tuple(items)
    for size in range(len(items) + 1):
        yield from combinations(items, size)


def add(left, right):
    return tuple(a + b for a, b in zip(left, right))


def subtract(left, right):
    return tuple(a - b for a, b in zip(left, right))


def vector_sum(vectors, dimension):
    total = (Fraction(0),) * dimension
    for vector in vectors:
        total = add(total, vector)
    return total


def component(index_number, dimension):
    return tuple(
        Fraction((index_number + 1) * (coordinate + 2), coordinate + 1)
        for coordinate in range(dimension)
    )


def main():
    checked = 0
    for label_count in range(4):
        indices = tuple(powerset(range(label_count)))
        for dimension in range(1, 4):
            components = {
                index: component(number, dimension)
                for number, index in enumerate(indices)
            }
            system_value = vector_sum(components.values(), dimension)
            for retained in powerset(indices):
                retained_set = set(retained)
                truncation = vector_sum(
                    (components[index] for index in retained_set), dimension
                )
                remainder = subtract(system_value, truncation)
                omitted_sum = vector_sum(
                    (
                        components[index]
                        for index in indices
                        if index not in retained_set
                    ),
                    dimension,
                )
                if remainder != omitted_sum:
                    raise AssertionError(
                        f"C-001 failed for N={label_count}, "
                        f"dimension={dimension}, retained={retained}"
                    )
                checked += 1
    print(f"PASS: C-001 verified in {checked} deterministic rational cases")


if __name__ == "__main__":
    main()
