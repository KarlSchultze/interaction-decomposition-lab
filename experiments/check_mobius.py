from fractions import Fraction
from itertools import permutations


def subsets(n):
    return range(1 << n)


def popcount(mask):
    return bin(mask).count("1")


def mobius(values, n):
    result = {}
    for a in subsets(n):
        total = Fraction(0)
        b = a
        while True:
            total += (-1) ** (popcount(a) - popcount(b)) * values[b]
            if b == 0:
                break
            b = (b - 1) & a
        result[a] = total
    return result


def reconstruct(coefficients, s):
    total = Fraction(0)
    a = s
    while True:
        total += coefficients[a]
        if a == 0:
            break
        a = (a - 1) & s
    return total


def permute_mask(mask, permutation):
    out = 0
    for old, new in enumerate(permutation):
        if mask & (1 << old):
            out |= 1 << new
    return out


cases = 0
for n in range(0, 7):
    values = {
        s: Fraction((s + 3) * (popcount(s) + 1) - 7, n + 1)
        for s in subsets(n)
    }
    coefficients = mobius(values, n)
    for s in subsets(n):
        assert reconstruct(coefficients, s) == values[s]
        cases += 1

    for permutation in list(permutations(range(n)))[:120]:
        transported = {
            permute_mask(s, permutation): value for s, value in values.items()
        }
        transported_coefficients = mobius(transported, n)
        for s in subsets(n):
            assert (
                transported_coefficients[permute_mask(s, permutation)]
                == coefficients[s]
            )
            cases += 1

print(f"PASS: reconstruction and relabeling verified in {cases} rational cases")
