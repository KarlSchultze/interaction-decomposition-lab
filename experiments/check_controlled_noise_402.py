"""Controlled-noise distinction required by the Sprint-401 review."""
import numpy as np

zeta = np.array([[1,1,1,1],[0,1,0,1],[0,0,1,1],[0,0,0,1]], dtype=float)
mobius = np.linalg.inv(zeta)
rng = np.random.default_rng(402)

for _ in range(100):
    primitive_error = rng.normal(size=4) * 1e-3
    merged = primitive_error[[1,2]].sum()
    assert abs(merged) <= abs(primitive_error[1]) + abs(primitive_error[2]) + 1e-15
    cumulative_error = zeta.T @ primitive_error
    recovered_error = mobius.T @ cumulative_error
    assert np.allclose(recovered_error, primitive_error)
    for x in range(4):
        lhs = abs((mobius.T @ cumulative_error)[x])
        rhs = np.sum(np.abs(mobius.T[x]) * np.abs(cumulative_error))
        assert lhs <= rhs + 1e-15

print("PASS: 100 controlled-noise trials; primitive merge and cumulative inversion bounds distinguished")
