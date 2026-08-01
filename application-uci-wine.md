# UCI Wine Application Packet

## Status

Reproducible descriptive application; not causal and not evidence for a
universal interpretation of interaction components.

## Source

Stefan Aeberhard and M. Forina, *Wine* (1992), UCI Machine Learning
Repository, DOI 10.24432/C5PC7J, CC BY 4.0.

## Frozen protocol

- Dataset: 178 rows, 13 chemical measurements, 3 cultivar classes.
- Features: the first six measurements in repository order.
- Split: deterministic, every fifth row held out after source-order loading.
- Models: nearest centroid and diagonal Gaussian classifier.
- Coalition value: holdout accuracy using only the selected feature coalition.
- Empty coalition: training-set majority-class accuracy.
- Algebraic check: exact Boolean Möbius reconstruction of all 64 values.
- Negative control: deterministic cyclic permutation of training labels.
- Interpretation: components describe this protocol's score table only.

## Decision

The packet is eligible as an independent-data implementation example. It is
not eligible as a validated scientific discovery. The score components change
when the model, split, feature set, or metric changes.
