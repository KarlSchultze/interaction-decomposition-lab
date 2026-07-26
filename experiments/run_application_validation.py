"""Synthetic application controls for the Boolean transform."""

from fractions import Fraction


def mobius(values, n):
    out = list(values)
    for bit in range(n):
        for mask in range(1 << n):
            if mask & (1 << bit):
                out[mask] -= out[mask ^ (1 << bit)]
    return out


def zeta(values, n):
    out = list(values)
    for bit in range(n):
        for mask in range(1 << n):
            if mask & (1 << bit):
                out[mask] += out[mask ^ (1 << bit)]
    return out


n = 6
coefficients = [Fraction(0) for _ in range(1 << n)]
coefficients[0] = Fraction(3, 2)
coefficients[1] = Fraction(2)
coefficients[6] = Fraction(-5, 3)
coefficients[42] = Fraction(7, 4)
assert mobius(zeta(coefficients, n), n) == coefficients

reliabilities = [Fraction(4, 5), Fraction(3, 4), Fraction(2, 3), Fraction(5, 6)]
values = []
for mask in range(1 << len(reliabilities)):
    value = Fraction(1)
    for i, probability in enumerate(reliabilities):
        if mask & (1 << i):
            value *= probability
    values.append(value)
assert zeta(mobius(values, len(reliabilities)), len(reliabilities)) == values

print("PASS: two synthetic application protocols validated")
