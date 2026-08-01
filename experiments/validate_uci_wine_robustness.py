"""Five deterministic holdouts for the descriptive UCI Wine vignette."""
import csv
from pathlib import Path

from validate_uci_wine import (
    FEATURES, coalition_table, diagonal_gaussian, invert, nearest_centroid,
    reconstruct, standardizer, transform,
)

data = Path(__file__).parents[1] / "fixtures" / "uci-wine" / "wine.data"
rows = []
with data.open(newline="", encoding="ascii") as handle:
    for row in csv.reader(handle):
        rows.append((int(row[0]), tuple(float(x) for x in row[1:FEATURES + 1])))

for name, model in (("nearest-centroid", nearest_centroid),
                    ("diagonal-gaussian", diagonal_gaussian)):
    scores = []
    magnitudes = []
    for fold in range(5):
        train = [r for i, r in enumerate(rows) if i % 5 != fold]
        test = [r for i, r in enumerate(rows) if i % 5 == fold]
        means, scales = standardizer(train)
        train, test = transform(train, means, scales), transform(test, means, scales)
        values = coalition_table(model, train, test)
        components = invert(values)
        recovered = reconstruct(components)
        assert max(abs(values[k] - recovered[k]) for k in values) < 1e-12
        scores.append(values[(1 << FEATURES) - 1])
        magnitudes.append(max(abs(v) for v in components.values()))
    print(f"{name}: full_accuracy=[{min(scores):.6f},{max(scores):.6f}] "
          f"max_component=[{min(magnitudes):.6f},{max(magnitudes):.6f}]")
print("PASS: five folds, two models, exact reconstruction in all ten tables")
