# EZH2 Expression Across Breast Cancer Subclasses

## Data source
UALCAN, TCGA-BRCA, 15 December 2026.

## Sample counts
- Normal: 114
- Luminal: 566
- HER2-positive: 37
- TNBC: 116

## Results
- TNBC showed the highest observed median expression.
- All three tumor subclasses differed significantly from normal.
- Luminal vs TNBC was statistically significant.
- Luminal vs HER2 was significant after BH but not Holm correction.
- HER2 vs TNBC was not statistically significant.

## Statistical methodology
Six pairwise comparisons with BH and Holm correction.
Upper bounds substituted for two reported p-value inequalities.
Significance threshold: 0.05.

## Biological interpretation
Elevated EZH2 expression in TNBC is consistent with
published associations with aggressive breast cancer features.

## Limitations
- Unequal subgroup sizes.
- Small HER2-positive group.
- Exact medians not extracted.
- Subclass definitions not yet verified.
- Only 719 of 1097 tumor samples represented.
- Reason for remaining 378 samples not established.
- No independent patient-level analysis.
- Expression does not establish prognosis or causality.

## Source
https://ualcan.path.uab.edu/
