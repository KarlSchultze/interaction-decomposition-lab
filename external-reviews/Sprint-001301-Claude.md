# Sprint-001301 Claude referee report

Claude found all four candidates correct in substance but requested explicit boundaries.

- C-059: replace the undefined phrase â€œcompatible targetâ€ by every `e in C`; state that `W` is SPD and `Pi` is the `W`-orthogonal projection onto a linear subspace. The affine analogue is separate.
- C-060: use one fixed inner-product space and the same norm at every node; define child total weights and residual energies recursively; include one-child and single-leaf cases.
- C-061: define the induced norm explicitly and state that the full top generalized eigenspace supplies all maximizing directions; uniqueness up to scale holds only for a simple top eigenvalue.
- C-062: include isolated vertices and the empty-edge case, state orientation independence, and say forest deletion raises the component count by exactly `k` for `k<=|E|`.

Claude also asserted that the signed-incidence kernel statement fails in characteristic two. That assertion is not accepted: in characteristic two an edge equation is `x_u+x_v=0`, which is still equivalent to `x_u=x_v`; propagation along paths still makes the kernel component-constant. The monograph remains over the reals, so no finite-field extension is needed.
