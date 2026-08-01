"""Independent-data coalition decomposition on the UCI Wine dataset."""

import csv
import math
import random
from pathlib import Path


DATA = Path(__file__).parents[1] / "fixtures" / "uci-wine" / "wine.data"
FEATURES = 6


def load():
    rows = []
    with DATA.open(newline="", encoding="ascii") as handle:
        for row in csv.reader(handle):
            rows.append((int(row[0]), tuple(float(x) for x in row[1 : FEATURES + 1])))
    train = [r for i, r in enumerate(rows) if i % 5]
    test = [r for i, r in enumerate(rows) if not i % 5]
    return train, test


def standardizer(train):
    means = [sum(x[j] for _, x in train) / len(train) for j in range(FEATURES)]
    scales = []
    for j in range(FEATURES):
        variance = sum((x[j] - means[j]) ** 2 for _, x in train) / len(train)
        scales.append(math.sqrt(variance) or 1.0)
    return means, scales


def transform(rows, means, scales):
    return [(y, tuple((x[j] - means[j]) / scales[j] for j in range(FEATURES))) for y, x in rows]


def majority_accuracy(train, test):
    labels = sorted({y for y, _ in train})
    majority = max(labels, key=lambda label: sum(y == label for y, _ in train))
    return sum(y == majority for y, _ in test) / len(test)


def nearest_centroid(train, test, mask):
    if not mask:
        return majority_accuracy(train, test)
    labels = sorted({y for y, _ in train})
    centroids = {
        label: tuple(
            sum(x[j] for y, x in train if y == label) / sum(y == label for y, _ in train)
            for j in mask
        )
        for label in labels
    }
    correct = 0
    for y, x in test:
        predicted = min(labels, key=lambda label: sum((x[j] - centroids[label][k]) ** 2 for k, j in enumerate(mask)))
        correct += predicted == y
    return correct / len(test)


def diagonal_gaussian(train, test, mask):
    if not mask:
        return majority_accuracy(train, test)
    labels = sorted({y for y, _ in train})
    model = {}
    for label in labels:
        group = [x for y, x in train if y == label]
        means = [sum(x[j] for x in group) / len(group) for j in mask]
        variances = [
            max(sum((x[j] - means[k]) ** 2 for x in group) / len(group), 1e-9)
            for k, j in enumerate(mask)
        ]
        model[label] = (len(group) / len(train), means, variances)
    correct = 0
    for y, x in test:
        def score(label):
            prior, means, variances = model[label]
            return math.log(prior) - 0.5 * sum(
                math.log(v) + (x[j] - means[k]) ** 2 / v
                for k, (j, v) in enumerate(zip(mask, variances))
            )
        predicted = max(labels, key=score)
        correct += predicted == y
    return correct / len(test)


def coalition_table(model, train, test):
    values = {}
    for mask in range(1 << FEATURES):
        selected = tuple(j for j in range(FEATURES) if mask & (1 << j))
        values[mask] = model(train, test, selected)
    return values


def invert(values):
    components = dict(values)
    for bit in range(FEATURES):
        for mask in range(1 << FEATURES):
            if mask & (1 << bit):
                components[mask] -= components[mask ^ (1 << bit)]
    return components


def reconstruct(components):
    values = dict(components)
    for bit in range(FEATURES):
        for mask in range(1 << FEATURES):
            if mask & (1 << bit):
                values[mask] += values[mask ^ (1 << bit)]
    return values


def main():
    train, test = load()
    means, scales = standardizer(train)
    train = transform(train, means, scales)
    test = transform(test, means, scales)
    reports = []
    for name, model in (("nearest-centroid", nearest_centroid), ("diagonal-gaussian", diagonal_gaussian)):
        values = coalition_table(model, train, test)
        components = invert(values)
        recovered = reconstruct(components)
        assert max(abs(values[k] - recovered[k]) for k in values) < 1e-12
        reports.append((name, values[0], values[(1 << FEATURES) - 1], max(abs(v) for v in components.values())))

    shuffled_labels = [y for y, _ in train]
    random.Random(20260725).shuffle(shuffled_labels)
    permuted = [(shuffled_labels[i], x) for i, (_, x) in enumerate(train)]
    control = coalition_table(nearest_centroid, permuted, test)
    print(f"PASS: UCI Wine; train={len(train)} test={len(test)} coalitions={1 << FEATURES}")
    for report in reports:
        print("%s empty=%.6f full=%.6f max_component=%.6f" % report)
    print("shuffled-control-full=%.6f" % control[(1 << FEATURES) - 1])


if __name__ == "__main__":
    main()
