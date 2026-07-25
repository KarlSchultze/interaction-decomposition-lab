# Classical Translation Table

**Checkpoint:** Sprint-102  
**Status:** Complete comparison audit; no novelty claim

## Common Dictionary

Let `N={1,...,d}` and let `X=(X_i)_(i in N)` have product law
`mu=product_i mu_i`. The project space `H=L^2(mu)` is the classical
square-integrable function space.

| Project notation | Classical notation | Exact relation |
|---|---|---|
| `P(N)` | subsets `u subset {1,...,d}` | Identical index lattice. |
| `E_A f` | `E[f(X) | X_A]` | Equal up to almost-sure representatives; the project's finite averaging formula is a concrete version. |
| `E_empty f` | `E[f]` | Constant component. |
| `E_N` | identity operator | No coordinates are averaged out. |
| `Pi_A f` | Hoeffding/functional-ANOVA effect `f_A` | Exactly the same alternating conditional-expectation formula under product independence. |
| `m_F(A)` for `F(A)=E_Af` | Boolean Möbius transform of the conditional-mean set function | Exactly `Pi_Af`. |
| `T_k f` | ANOVA truncation through interaction order `k` | `sum_(|A|<=k) f_A`. |

## Formula Translation

The project formula

```text
Pi_A f = sum_(B subset A) (-1)^(|A|-|B|) E_B f
```

is the standard independent-input Hoeffding/functional-ANOVA component formula

```text
f_A(X_A) = sum_(B subset A) (-1)^(|A|-|B|)
           E[f(X) | X_B].
```

The project identity `E_A E_B=E_(A intersection B)` is the product-law
conditional-expectation identity

```text
E[E[f | X_B] | X_A] = E[f | X_(A intersection B)].
```

It is not valid for arbitrary dependent coordinates.

## Claim-by-Claim Verdict

| Claim | Hypothesis translation | Classical verdict | Residual distinction |
|---|---|---|---|
| C-010 | A finite set function with sup-norm perturbation at most `delta`. | Routine norm estimate for the Boolean Möbius transform: a row has `2^|A|` coefficients of absolute value one. | The explicit sharpness witness is useful exposition, not a new framework. |
| C-011 | Finite product probability space; `E_A=E[·|X_A]`. | Exact classical conditional-expectation projection algebra under independence. | The abstract relation can later be studied without a probability representation. |
| C-012 | Same product law and `L^2` space. | Exact Hoeffding/functional-ANOVA decomposition. Orthogonality and hierarchical centering are equivalent descriptions here. | “Canonical” means relative to the chosen product measure and coordinate sigma-algebras. |
| C-013 | Orthogonal components from C-012. | Parseval is exact. For general `f`, `sum_A ||Pi_Af||^2=||f||^2`; variance is `sum_(A nonempty)||Pi_Af||^2`. | The manuscript must not call the full squared-norm identity a variance decomposition unless the constant component is removed. |
| C-014 | A measure-preserving permutation of coordinates and their factor spaces. | Elementary equivariance of conditional expectation and the subset formula. | No distinct novelty identified. |
| C-015 | Hilbert-valued set function `F_f(A)=E_Af`. | Exact algebraic identification of the ANOVA component with its Boolean Möbius coefficient. | This is a bridge between standard languages, not a new decomposition. |

## Equivalence Boundaries

1. The finite pointwise project model avoids almost-sure equivalence classes;
   general `L^2` conditional expectations are defined only almost surely.
2. Product independence is sufficient for the intersection composition law.
   It is not replaceable by an arbitrary joint law.
3. Orthogonal uniqueness is stronger than bare subset-sum reconstruction:
   it uses the hierarchical centering/orthogonal-subspace constraints.
4. A chosen product measure is part of the construction. Changing it can
   change every conditional expectation and component.
5. C-015 is an exact translation between two classical descriptions; it does
   not establish historical priority for the translation.

## Sprint-102 Decision

C-011 through C-013 and C-015 are exact classical equivalences under the stated
product-space hypotheses. C-010 and C-014 are elementary classical
consequences. No portion of C-010 through C-015 is retained as a defensible
standalone novelty target. Sprint-103 must compare normalization, centering,
and uniqueness conventions across sources before the program searches beyond
the Boolean product-space setting.
