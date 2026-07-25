# Worked Set-Function Example

Let `N = {1, 2, 3}` and define

```text
f(S) = 2 + sum over i in S of a_i
       + 5 if {1,2} is contained in S, otherwise 0
       - 3 if {1,2,3} is contained in S, otherwise 0,
```

with `a_1 = 1`, `a_2 = 2`, and `a_3 = 4`. Möbius inversion returns:

- `m(empty) = 2`;
- singleton coefficients `1, 2, 4`;
- `m({1,2}) = 5`;
- the other pair coefficients are zero; and
- `m({1,2,3}) = -3`.

Thus `f(N) = 11). Order-two truncation gives `14`, with remainder `-3`.
The example demonstrates algebraic recovery and truncation. It does not assign
causal, statistical, or physical meaning to the coefficients.
