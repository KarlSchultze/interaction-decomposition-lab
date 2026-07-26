"""Deterministic verification of the fast Boolean Möbius transform."""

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


for n in range(9):
    source = [Fraction((17 * i + 3) % 29 - 14, i % 5 + 1) for i in range(1 << n)]
    assert zeta(mobius(source, n), n) == source

print("PASS: fast Boolean Möbius inversion verified through n=8")
