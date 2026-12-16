# In Silico Investigation of EZH2 in Breast Cancer

**An integrated cancer bioinformatics and reproducible computational research project**

## Project Overview

This project investigates the expression, clinical associations, genomic alterations and functional characteristics of Enhancer of Zeste Homolog 2 (EZH2) in breast invasive carcinoma (BRCA).

The investigation integrates publicly available cancer genomics resources, protein association networks, functional enrichment analysis and reproducible R-based computational workflows.

## Biological Background

EZH2 is a catalytic component of Polycomb Repressive Complex 2 (PRC2). It contributes to epigenetic gene regulation through histone H3 lysine 27 methylation, particularly H3K27me3.

Dysregulation of EZH2 has been associated with altered chromatin regulation and cancer progression. This project investigates its molecular and clinical characteristics in breast cancer.

## Research Question

Is EZH2 dysregulated in breast cancer, and what are its clinical associations and functional characteristics?

## Research Objectives

- Characterize the genomic and protein features of EZH2.
- Compare EZH2 expression between normal and primary tumour tissues.
- Investigate expression across breast cancer subclasses.
- Evaluate associations between EZH2 expression and overall survival.
- Characterize genomic alterations.
- Analyze protein association networks and network centrality.
- Investigate enriched biological processes and pathways.
- Establish computational reproducibility of the R-based analyses.

## Databases and Computational Tools

| Resource | Application |
|---|---|
| NCBI Gene | Gene characterization |
| UniProt | Protein characterization |
| UALCAN | Gene expression, clinical subclasses and survival |
| TCGA-BRCA | Cancer genomics and clinical data source |
| cBioPortal | Genomic alteration characterization |
| STRING v12.5 | Protein associations and functional enrichment |
| Gene Ontology | Functional annotation |
| KEGG | Pathway annotation |
| Reactome | Biological pathway annotation |
| R 4.5.2 | Computational analysis and visualization |

## Analytical Workflow

```text
Literature review and gene characterization
                    |
        Tumour versus normal expression
                    |
        Clinical subclass comparison
                    |
            Survival analysis
                    |
       Genomic alteration analysis
                    |
      Protein association network
                    |
         Functional enrichment
                    |
     Integrated biological interpretation
                    |
       Computational reproducibility
                    |
        Research manuscript
```

## Key Findings

| Analysis | Principal finding |
|---|---|
| Gene expression | Higher EZH2 expression in primary tumours; p < 0.001 |
| Clinical subclasses | Triple-negative group showed the highest visual median |
| Multiple-testing correction | 5 of 6 comparisons significant after BH correction; 4 after Holm correction |
| Overall survival | No statistically significant association; p = 0.72 |
| Genomic alterations | 15 of 996 samples altered (1.51%) |
| Protein network | 11 proteins and 42 associations |
| Network centrality | EZH2, EED and SUZ12 shared the highest degree |
| Functional enrichment | 102 significant records across five primary categories |
| Computational reproducibility | 12 of 12 CSV files reproduced byte-for-byte |

## Selected Research Visualizations

### Protein Association Network

![EZH2 protein association network](05_Figures/05_Protein_Network/08_EZH2_Protein_Association_Network.png)

Source: STRING v12.5. Functional association network centred on EZH2.

### Protein Degree Centrality

![Protein degree centrality](05_Figures/05_Protein_Network/14_EZH2_Protein_Degree_Centrality.png)

Generated in R using STRING association data.

### GO Biological Process Enrichment

![GO biological process enrichment](05_Figures/06_Functional_Enrichment/15_EZH2_GO_BP_Dotplot.png)

Generated in R using STRING enrichment results.

### Reactome Pathway Enrichment

![Reactome pathway enrichment](05_Figures/06_Functional_Enrichment/19_EZH2_Reactome_Dotplot.png)

Generated in R using STRING enrichment results.

## Biological Interpretation

The findings support differential EZH2 expression in breast cancer and highlight its association with chromatin regulation, epigenetic silencing and PRC2-related biological functions.

The protein association network identifies EZH2, EED and SUZ12 as highly connected components within the selected network.

However, the survival analysis did not establish a statistically significant prognostic association. EZH2 cannot be considered an independently validated prognostic biomarker based on this investigation.

## Repository Organization

```text
02_Raw_Data/       Input datasets and retrieval documentation
04_Scripts/        Reproducible R analysis scripts
05_Figures/        Scientific figures and attribution
06_Results/        Statistical and biological results
07_Report/         Public research manuscript
08_Reproducibility/ Computational verification evidence
README.md          Project overview and instructions
```

## Computational Reproducibility

The protein network and functional enrichment workflows use base R and were tested using R 4.5.2.

Both scripts were executed in separate temporary working directories using the original input datasets.

| Verification | Network | Enrichment |
|---|---|---|
| Script execution | PASS | PASS |
| CSV files compared | 4 | 8 |
| Matching CSV contents | 4 | 8 |
| Identical MD5 checksums | 4 | 8 |
| Figure files generated | 2 | 10 |

All 12 computational result tables were reproduced with identical MD5 checksums.

These tests establish reproducibility using the original datasets and R environment. Independent data retrieval, cross-platform execution and pixel-level figure equivalence were not verified.

### Reproducibility Evidence

The following reports document computational verification performed on 2026-12-16 using R 4.5.2.

| Analysis | Verification report | Detailed audit |
|---|---|---|
| Protein network | [Summary report](08_Reproducibility/EZH2_Network_Reproducibility_Summary.md) | [CSV audit](08_Reproducibility/EZH2_Network_Reproducibility_Audit.csv) |
| Functional enrichment | [Summary report](08_Reproducibility/EZH2_Enrichment_Reproducibility_Summary.md) | [CSV audit](08_Reproducibility/EZH2_Enrichment_Reproducibility_Audit.csv) |

All 12 result tables were reproduced using the original input datasets in the same R environment, with execution in separate temporary working directories.

Three reproduced enrichment result tables are withheld from public redistribution. Their filenames and verification statuses are retained in the audit, but their restricted data are not included.

These results demonstrate computational reproducibility under the tested conditions, not independent biological or statistical validation.

### Running the Analysis

Open R or RStudio with the repository root as the working directory.

Run the protein network analysis:

```r
source("04_Scripts/05_EZH2_Protein_Network_Analysis.R")
```

The required network input datasets are included in the repository.

Before running functional enrichment, retrieve the complete enrichment dataset according to the raw data documentation.

```r
source("04_Scripts/06_EZH2_Functional_Enrichment_Analysis.R")
```

Run the scripts in a separate working copy if you wish to preserve the staged result files.

Expression, clinical subgroup, survival and genomic alteration analyses rely on public database interfaces and were not independently reproduced from patient-level datasets.

## Data Availability

Two STRING network input datasets are included in this public release.

The complete functional enrichment input dataset and selected KEGG-containing outputs are withheld because redistribution permissions have not been verified.

Selected UALCAN visualizations and variant-level data are also withheld. The corresponding aggregate scientific findings are retained.

- [Raw data documentation](02_Raw_Data/README.md)
- [Figure attribution](05_Figures/FIGURE_ATTRIBUTION.csv)

## Research Manuscript

Read the complete public-release research manuscript:

[EZH2 Illustrated Public Manuscript](07_Report/EZH2_Public_Manuscript.md)

The public manuscript contains 10 embedded scientific figures and omission notices for nine withheld figures.

## Study Limitations

- Retrospective database-based investigation.
- No independent external cohort validation.
- No multivariable survival adjustment.
- No experimental validation.
- Unequal clinical subgroup sample sizes.
- Protein associations do not necessarily represent direct physical interactions.
- The query-centred STRING network is not breast cancer-specific.
- Functional enrichment does not establish pathway activation.
- Enrichment results depend on the selected protein network.
- Portal-derived findings were not independently reproduced from patient-level data.

## References and Attribution

This project acknowledges NCBI Gene, UniProt, TCGA, UALCAN, cBioPortal, STRING, Gene Ontology, KEGG and Reactome.

Scientific references are documented in the research manuscript.

Third-party datasets and visualizations remain subject to their respective licensing and attribution requirements. STRING-derived material is attributed to STRING v12.5, with third-party exceptions respected.

Original project materials and third-party content must be distinguished when applying repository licensing.

## Disclaimer

This independent academic bioinformatics project is intended for research and educational purposes and is not intended for clinical decision-making.

## Final Public Release Scope

- 10 unique figures are included in PNG and SVG formats.
- 20 figure files are included with attribution records.
- UALCAN, cBioPortal and KEGG figures are withheld.
- Scientific findings associated with omitted figures are retained.
- All 12 computational result tables were reproduced.
- Nine reproduced tables are included in the public release.
- Three enrichment tables are withheld because redistribution permissions remain unresolved.
- Computational verification used separate temporary working directories within the same R session.
- Independent data retrieval, fresh-session execution and cross-platform reproducibility have not been verified.
- Original research files are preserved locally.


## Scientific References and Third-Party Notices

- [Scientific References](REFERENCES.md)
- [Third-Party Notices](THIRD_PARTY_NOTICES.md)
- [Figure Attribution](05_Figures/FIGURE_ATTRIBUTION.csv)


## Licensing and Citation

- [Project Licensing](LICENSE.md)
- [MIT License for R Scripts](04_Scripts/LICENSE)
- [Citation Metadata](CITATION.cff)

Public author: EZH2 Research Project

Initial release version: 1.0.0

## Figure Quality Limitations

Original STRING enrichment figures may have
reduced label readability and background
rendering limitations.

Complete image boundaries of the protein
association network have not been verified.

R-generated dotplots and accompanying result
tables provide alternative representations.

Pixel-level figure equivalence was not
evaluated during computational verification.
