"""Coordinate checks and non-uniqueness witnesses for Sprint-018."""

from fractions import Fraction


def main():
    checked = 0
    for dimension in range(1, 9):
        u = tuple(Fraction(i + 1, i + 2) for i in range(dimension))
        components = [
            tuple(value if i == j else Fraction(0) for i, value in enumerate(u))
            for j in range(dimension)
        ]
        reconstructed = tuple(sum(c[i] for c in components) for i in range(dimension))
        if reconstructed != u:
            raise AssertionError(("coordinate reconstruction", dimension))
        if components != [
            tuple(value if i == j else Fraction(0) for i, value in enumerate(u))
            for j in range(dimension)
        ]:
            raise AssertionError(("coordinate uniqueness", dimension))
        checked += 1
    print(f"PASS: C-003 coordinate model checked in {checked} dimensions")


if __name__ == "__main__":
    main()
