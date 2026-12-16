# EZH2 Functional Enrichment Interpretation

## Aim
To characterize the biological functions and
pathways associated with the EZH2 protein network.

## Data source
STRING functional enrichment API.
Organism: Homo sapiens (9606).
Access date: 15 December 2026.

## Input proteins
EZH2, EED, SUZ12, RBBP4, HDAC1, DNMT1,
DNMT3B, PHF1, JARID2, MTF2 and USP7.

## Methodology
- Functional enrichment results obtained from STRING.
- All 11 network proteins were represented.
- Significance threshold: FDR < 0.05.
- Original STRING FDR values retained.
- Gene ratio calculated as protein count divided by 11.
- Visualization performed using base R.
- Dot size represents protein count.
- Dot colour represents negative log10 FDR.
- Up to 10 significant terms plotted per category.
- Terms ranked by ascending FDR.
- GO Component used instead of COMPARTMENTS.

## Overall results
- Total enrichment records: 270.
- Significant records across all categories: 269.
- Total annotation categories: 16.
- Primary significant functional records: 102.

## Primary functional categories
- GO Biological Process: 24 significant terms.
- GO Molecular Function: 21 significant terms.
- GO Cellular Component: 15 significant terms.
- KEGG: 3 significant pathways.
- Reactome: 39 significant pathways.

## GO Biological Process
Negative regulation of gene expression, epigenetic
(GO:0045814) included 9 of 11 proteins
with FDR 2.55e-13.

Chromatin remodeling (GO:0006338) included
10 of 11 proteins with FDR 5.80e-11.

These results indicate overrepresentation of
chromatin regulation and gene repression functions.

## GO Molecular Function
Transcription corepressor binding (GO:0001222)
included 6 proteins with FDR 2.48e-10.

Chromatin binding (GO:0003682) included
9 proteins with FDR 2.20e-09.

These findings are consistent with the molecular
functions of chromatin-associated proteins.

## GO Cellular Component
ESC/E(Z) complex (GO:0035098) included
7 proteins with FDR 2.92e-17.

This result supports the association of the
selected network with Polycomb complexes.

## KEGG pathway enrichment
- Polycomb repressive complex: 9 proteins;
  FDR 4.26e-18.
- MicroRNAs in cancer: 4 proteins;
  FDR 2.60e-04.
- Cysteine and methionine metabolism: 2 proteins;
  FDR 3.86e-02.

Polycomb repressive complex was the most
significant KEGG term.

## Reactome pathway enrichment
PRC2 methylates histones and DNA (HSA-212300)
included 9 proteins with FDR 3.87e-20.

Epigenetic regulation of gene expression
(HSA-212165) included 10 proteins
with FDR 4.62e-15.

These annotations are consistent with the
established epigenetic functions of PRC2.

## Integrated biological interpretation
The selected EZH2-associated proteins are enriched
for functions involving chromatin remodeling,
epigenetic regulation and transcriptional repression.

EZH2, EED and SUZ12 are core PRC2 components.
EZH2 catalyzes histone H3K27 methylation
within the PRC2 complex.

These established functions provide biological
context for the observed EZH2 expression differences
in breast cancer.

## Limitations
- The network contains only 11 selected proteins.
- Protein selection was centered on EZH2.
- Enrichment is influenced by network selection.
- Functional annotations overlap across categories.
- The enrichment is not breast-cancer-specific.
- Enrichment does not demonstrate pathway activation.
- No patient-level pathway activity was measured.
- This is not expression-based GSEA.
- STRING statistics were not recalculated in R.
- No causal or clinical conclusions are established.
- Exact STRING version and background details
  remain to be verified.

## Conclusion
Functional enrichment identified strong associations
between the selected EZH2 network and epigenetic
regulation, particularly PRC2-associated functions.

The results provide functional context for EZH2
in breast cancer and support further investigation,
but do not independently validate EZH2 as a
prognostic biomarker.

## Source
https://string-db.org/
