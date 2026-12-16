# Raw Data and Retrieval Instructions

## Data sources

- UALCAN: https://ualcan.path.uab.edu/
- cBioPortal: https://www.cbioportal.org/
- STRING: https://string-db.org/

## Included datasets

The following STRING network datasets are included:

- 03_STRING/01_EZH2_Network_Interactions.tsv
- 03_STRING/02_EZH2_Node_Degrees.tsv

Source: STRING v12.5.
Organism: Homo sapiens.
Query protein: EZH2.

## Original STRING Network Parameters

| Parameter | Setting |
|---|---|
| Database version | STRING v12.5 |
| Query protein | EZH2 |
| Organism | Homo sapiens |
| Network type | Full functional association network |
| Minimum interaction score | 0.700 (high confidence) |
| First interaction shell | Maximum 10 interactors |
| Second interaction shell | 0 interactors |
| Observed proteins | 11 |
| Observed associations | 42 |
| Access date | 2026-12-15 |

These settings document the original analysis.
Independent retrieval has not been verified.

The network represents functional protein associations
and is not specific to breast cancer tissue.

## Functional enrichment dataset

The original functional enrichment dataset is not
distributed because it contains third-party KEGG
content whose redistribution permission is unverified.

To retrieve the dataset:

1. Open STRING.
2. Search for EZH2 in Homo sapiens.
3. Reconstruct the original 11-protein network
   using the documented network parameters.
4. Open the functional enrichment results.
5. Download the complete enrichment TSV file.
6. Save it as:

   03_STRING/06_EZH2_Functional_Enrichment.tsv

Use the original database version and parameters
where available. Newer versions may produce
different results.

## UALCAN and cBioPortal

Original portal exports are retained locally.
Selected summarized findings are provided
in the 06_Results directory.

## Reproducibility limitations

Portal-based expression, clinical subgroup,
survival and alteration analyses were not
independently reproduced from patient-level data.

The functional enrichment R script requires
the separately retrieved enrichment dataset.

## Licensing and attribution

Third-party datasets remain subject to their
respective source licensing conditions.
See DATA_MANIFEST.csv for release decisions.
