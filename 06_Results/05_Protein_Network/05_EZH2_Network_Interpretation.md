# EZH2 Protein Association Network Interpretation

## Aim
To investigate the functional association network
of EZH2 and identify associated biological mechanisms.

## Data source
STRING database.
Organism: Homo sapiens.
Access date: 15 December 2026.

## Network settings
- Full STRING functional association network.
- Minimum confidence threshold: 0.700.
- First shell: maximum 10 interactors.
- Second shell: none.

## Network statistics
- Number of proteins: 11.
- Number of associations: 42.
- Expected associations: 12.
- Average node degree: 7.6364.
- Network density: 0.7636.
- Average clustering coefficient: 0.8675.
- Minimum combined score: 0.793.
- Maximum combined score: 0.999.
- Mean combined score: 0.965619.
- STRING PPI enrichment p-value: 7.9e-12.

## Connectivity analysis
EZH2, EED and SUZ12 shared the highest degree
of 10 and normalized degree centrality of 1.
RBBP4 and HDAC1 followed with degrees of 9 and 8.

## Biological interpretation
The network contains several proteins associated
with epigenetic regulation and chromatin organization.

EZH2, EED and SUZ12 are core components of PRC2.
Their functional association is consistent with
the established role of PRC2 in H3K27 methylation
and transcriptional repression.

RBBP4, PHF1, JARID2 and MTF2 participate in
chromatin regulation or PRC2-associated functions.

DNMT1 and DNMT3B participate in DNA methylation,
whereas HDAC1 participates in histone deacetylation.

USP7 is a deubiquitinating enzyme involved
in protein regulation.

Together, these associations suggest a functional
network involving multiple epigenetic mechanisms.

## Reproducibility verification
Network statistics were calculated using base R.
All 11 calculated protein degrees matched
the original STRING node degree export.
Percentage agreement: 100%.

## Relevance to breast cancer
Elevated EZH2 expression in breast cancer may
be relevant to epigenetic dysregulation.
The network provides biological context for
the observed expression differences.
These mechanisms were not directly tested
in the breast cancer cohort.

## Limitations
- STRING associations are not necessarily physical interactions.
- The network is not breast-cancer-specific.
- The network was constructed around EZH2.
- High EZH2 connectivity is influenced by query selection.
- Degree centrality does not establish biological essentiality.
- STRING enrichment statistics were not recalculated in R.
- Degree agreement is computational verification,
  not independent biological validation.
- No causal or therapeutic conclusions can be established.

## Conclusion
The EZH2-associated network demonstrates strong
functional connectivity among proteins involved
in chromatin regulation and epigenetic processes.
Functional enrichment analysis will further
characterize the associated biological pathways.

## Source
https://string-db.org/
