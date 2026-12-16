# In Silico Investigation of EZH2 in Breast Cancer: An Integrated Genomic and Functional Analysis

## Abstract

Enhancer of zeste homolog 2 (EZH2), a catalytic component of Polycomb Repressive Complex 2 (PRC2), plays an important role in epigenetic regulation and has been implicated in breast cancer progression. This study investigated EZH2 expression, clinical associations, genomic alterations and functional relationships in breast invasive carcinoma using publicly available bioinformatics resources. Gene expression and survival analyses were conducted using UALCAN, genomic alterations were examined using cBioPortal, and protein association networks and functional enrichment were evaluated using STRING and R.

EZH2 expression was significantly elevated in primary breast tumours compared with normal tissues (p < 0.001). Triple-negative breast cancer exhibited the highest observed median expression among the evaluated clinical subclasses. However, overall survival analysis revealed no statistically significant association with EZH2 expression (p = 0.72). Genomic alterations were observed in 15 of 996 selected samples (1.51%). Protein association analysis identified a network of 11 proteins and 42 associations, with EZH2, EED and SUZ12 exhibiting the highest degree centrality. Functional enrichment identified significant associations with chromatin regulation, transcriptional repression and PRC2-related processes.

These findings support the biological relevance of EZH2 in breast cancer but do not establish its independent prognostic significance. Further validation using independent cohorts and multivariable analyses is warranted.

## Keywords

EZH2; breast cancer; TCGA; gene expression; epigenetic regulation; PRC2; protein association network; functional enrichment.

# Introduction

## Breast cancer background

Breast cancer is a heterogeneous malignancy characterized by diverse molecular, genomic and clinical features. Differences in hormone receptor status, HER2 expression and molecular characteristics influence tumour behaviour, treatment response and patient outcomes. Identifying molecular factors associated with these differences is an important objective of cancer bioinformatics research.

## Biological significance of EZH2

Enhancer of zeste homolog 2 (EZH2) is a protein-coding gene located on chromosome 7q36.1. It encodes a histone methyltransferase that functions as a catalytic component of Polycomb Repressive Complex 2 (PRC2). EZH2 contributes to transcriptional repression through methylation of histone H3 at lysine 27, particularly the formation of H3K27me3. This epigenetic mechanism participates in cellular differentiation, developmental regulation and maintenance of cellular identity [6,7].

## EZH2 in breast cancer

Dysregulation of EZH2 has been associated with aggressive tumour characteristics in breast cancer. Kleer et al. demonstrated elevated EZH2 expression in invasive breast carcinoma and reported associations with adverse clinical characteristics and patient outcomes [4]. These observations established EZH2 as an important candidate for investigating breast cancer progression.

Anwar et al. described both canonical and noncanonical functions of EZH2 in breast cancer, highlighting mechanisms beyond conventional PRC2-mediated transcriptional repression [1]. Noncanonical activities include interactions with transcriptional regulators and methylation of nonhistone substrates. Wozniak and Czyz further discussed the context-dependent oncogenic activities and potential therapeutic relevance of EZH2 across multiple cancer types [2].

## Prognostic significance and existing evidence

Although elevated EZH2 expression has frequently been associated with aggressive cancer phenotypes, its prognostic significance is not consistent across all studies. A meta-analysis by Chen et al. reported an association between elevated EZH2 expression and poorer overall survival across multiple cancer types. However, the breast cancer-specific overall survival subgroup did not demonstrate a statistically significant association [3].

Li et al. employed integrated transcriptome and network analysis to identify EZH2, CCNB1 and PPARG as candidate prognostic factors in breast cancer. Their findings highlighted associations between EZH2 expression, cell-cycle-related processes and breast cancer prognosis [5]. Nevertheless, differences in study populations, measurement platforms, expression thresholds and survival endpoints complicate direct comparisons between studies.

## Research gap and study rationale

Existing literature supports the biological importance of EZH2 in breast cancer, but its relationship with patient survival remains context-dependent. Increased expression alone does not establish independent prognostic significance. Integrating expression patterns, clinical subclass associations, genomic alterations and functional relationships can provide a broader understanding of EZH2 biology.

The present study therefore investigates EZH2 using publicly available breast cancer datasets and bioinformatics resources. Gene expression and clinical associations are evaluated using UALCAN, genomic alterations using cBioPortal, and protein associations and functional enrichment using STRING and R.

This exploratory study aims to characterize the molecular and clinical relevance of EZH2 while distinguishing differential expression, prognostic association and functional annotation. It does not assume that EZH2 is an independently validated prognostic biomarker or therapeutic target.

# Research Objectives and Hypotheses

## Primary objective

To investigate the molecular, clinical and functional relevance of EZH2 in breast invasive carcinoma through an integrated bioinformatics approach.

## Specific objectives

1. Characterize the genomic location, protein structure annotations and biological functions of EZH2.

2. Compare EZH2 mRNA expression between normal breast tissue and primary breast tumours.

3. Investigate differences in EZH2 expression across major breast cancer subclasses.

4. Evaluate the association between EZH2 expression and overall survival.

5. Characterize the frequency and types of EZH2 genomic alterations in breast cancer.

6. Construct and characterize an EZH2-centred protein association network.

7. Identify enriched biological processes, molecular functions, cellular components and biological pathways.

8. Integrate computational findings with published literature to evaluate the biological and clinical relevance of EZH2.

## Research hypotheses

### Hypothesis 1: Differential gene expression

- H0: Mean EZH2 mRNA expression does not differ between primary breast tumours and normal breast tissues.
- H1: Mean EZH2 mRNA expression differs between primary breast tumours and normal breast tissues.

The anticipated biological direction was higher expression in tumour tissues.

### Hypothesis 2: Survival association

- H0: Overall survival distributions do not differ between the high and low/medium EZH2 expression groups.
- H1: Overall survival distributions differ between the high and low/medium EZH2 expression groups.

## Exploratory analyses

Clinical subclass comparisons, genomic alteration characterization, protein network analysis and functional enrichment were conducted as exploratory analyses.

## Statistical significance

A nominal significance threshold of 0.05 was used. Multiple-testing correction was applied to clinical subclass comparisons using the Benjamini-Hochberg method, with Holm correction as a sensitivity analysis. Functional enrichment was evaluated using STRING-reported false discovery rates.

The study was exploratory and was not formally preregistered.

# Materials and Methods

## 1. Study design

This study was an exploratory, retrospective, in silico investigation of EZH2 in breast invasive carcinoma (BRCA). Publicly available genomic, transcriptomic, clinical and protein association resources were used. No new biological samples were collected.

## 2. Gene and protein characterization

Genomic information was obtained from NCBI Gene using Gene ID 2146. Gene nomenclature, chromosomal localization, exon count, genomic coordinates and reference genome assembly were recorded.

Protein information was obtained from the reviewed UniProtKB/Swiss-Prot entry Q15910. Protein length, biological functions, catalytic activity, subcellular localization, domain annotations and protein associations were documented. The canonical protein sequence was downloaded in FASTA format.

## 3. Literature review

Five relevant publications were selected to investigate EZH2 function, breast cancer progression, prognostic associations and computational evidence.

The selected literature included original research articles, narrative reviews and a meta-analysis. Individual paper summaries and a consolidated literature review were prepared.

The literature review was targeted rather than systematic.

## 4. Differential gene expression analysis

EZH2 mRNA expression was investigated using the UALCAN portal and TCGA breast invasive carcinoma data.

- Gene: EZH2
- Cancer type: Breast invasive carcinoma
- Normal samples: 114
- Primary tumour samples: 1097
- Expression unit: Transcripts per million (TPM)
- Statistical test: Portal-reported unpaired two-sample t-test
- Access date: 15 December 2026

Expression distributions were examined using portal-generated boxplots. The reported p-value was recorded. Patient-level expression values were not independently downloaded or reanalysed.

## 5. Clinical subclass analysis

EZH2 expression was compared across the major breast cancer subclasses available in UALCAN.

- Normal: 114 samples
- Luminal: 566 samples
- HER2 positive: 37 samples
- Triple negative: 116 samples

Six pairwise comparisons were extracted from the portal. Benjamini-Hochberg correction was applied in R to control the false discovery rate across these comparisons.

Holm correction was additionally performed as a sensitivity analysis. For p-values reported only as less than 1e-12, the upper bound of 1e-12 was used conservatively during adjustment.

The portal-defined subclass labels were retained without assuming equivalence to PAM50 molecular subtypes.

## 6. Survival analysis

The association between EZH2 expression and patient survival was investigated using UALCAN.

- High expression group: 270 patients
- Low/medium expression group: 811 patients
- Total: 1081 patients
- Survival visualization: Kaplan-Meier curves

According to published UALCAN methodology, high expression is defined using the upper quartile of expression, with the remaining patients assigned to the low/medium group. Overall survival is compared using the log-rank test.

The portal-reported survival p-value was recorded. The exact numerical TPM cutoff and current portal implementation were not independently verified. No multivariable Cox regression or adjusted hazard ratio was calculated.

## 7. Genomic alteration analysis

EZH2 genomic alterations were investigated using cBioPortal and the Breast Invasive Carcinoma TCGA PanCancer Atlas study.

- Study identifier: brca_tcga_pan_can_atlas_2018
- Total study samples: 1084
- Selected analysis samples: 996
- Molecular profiles: Mutations and GISTIC copy-number alterations

Alteration frequencies, amplification, deep deletion and mutation counts were recorded from portal visualizations.

Mutation records were downloaded and examined for protein changes, mutation classifications, copy-number status and variant allele frequencies.

Variant allele frequency was checked in R using variant reads divided by the sum of variant and reference reads.

Portal mutation annotations were treated as computational annotations rather than experimentally validated functional effects.

## 8. Protein association network analysis

An EZH2-centred protein association network was investigated using STRING.

- Organism: Homo sapiens
- Taxonomy identifier: 9606
- Query protein: EZH2
- Minimum interaction confidence: 0.700
- Maximum first-shell interactors: 10
- Second-shell interactors: 0
- Network type: Full functional association network

STRING version 12.5 was identified through its version API on the analysis date. The original enrichment request was not explicitly version-pinned.

Network interaction and node-degree tables were downloaded. An undirected adjacency matrix was constructed using base R.

The network was examined for duplicate edges, self-loops and confidence-score consistency.

Network statistics included node count, edge count, average degree, density, local clustering coefficients and normalized degree centrality.

Normalized degree centrality was calculated as node degree divided by the number of other nodes in the network.

R-calculated node degrees were compared with STRING-reported degrees as an internal consistency check.

## 9. Functional enrichment analysis

Functional enrichment was performed using the 11 proteins identified in the EZH2-centred STRING network.

Enrichment results were retrieved through the STRING TSV enrichment API using the human taxonomy identifier 9606.

The primary functional categories were:

- Gene Ontology Biological Process
- Gene Ontology Molecular Function
- Gene Ontology Cellular Component
- KEGG pathways
- Reactome pathways

STRING-reported false discovery rates were used without additional adjustment. Terms with FDR below 0.05 were considered statistically significant.

No custom background gene list was supplied. The exact reference background composition was not independently verified.

Gene ratio was calculated as the number of input proteins associated with a term divided by the total number of input proteins.

For visualization, up to ten significant terms per primary category were selected according to ascending FDR, with term identifiers used to resolve ties.

Dot size represented the number of associated input proteins, while colour represented negative log10-transformed FDR.

## 10. Statistical analysis and visualization

Statistical processing, data validation and custom visualizations were performed using base R.

- R version: 4.5.2
- Nominal significance threshold: 0.05
- Multiple-testing correction: Benjamini-Hochberg and Holm
- Enrichment significance threshold: FDR below 0.05

Network and enrichment analysis scripts were retained. Custom figures were exported in PNG and SVG formats.

Portal-reported statistical results were distinguished from independently calculated R results.

## 11. Reproducibility and data management

The project was organized into separate directories for research planning, literature, raw data, processed data, scripts, figures, results and manuscript preparation.

Downloaded tables, analysis outputs, statistical summaries and biological interpretations were retained locally.

The analyses were exploratory and were not formally preregistered. Portal-based analyses may involve overlapping TCGA cohorts and therefore do not constitute independent external validation.

# Results

## 1. Genomic and protein characterization of EZH2

EZH2 was identified as a protein-coding gene located on chromosome 7q36.1. The NCBI reference annotation contained 26 exons, with the gene located on the negative strand of the GRCh38 reference genome.

The reviewed UniProt entry Q15910 contained a canonical protein sequence of 746 amino acids. Functional annotations identified EZH2 as a catalytic component of Polycomb Repressive Complex 2 (PRC2), associated with histone H3 lysine 27 methylation and transcriptional repression.

## 2. Differential expression of EZH2 in breast cancer

UALCAN-based analysis of TCGA-BRCA data demonstrated elevated EZH2 mRNA expression in primary breast tumours compared with normal breast tissue.

The analysis included 1097 primary tumour samples and 114 normal samples, representing a total of 1211 samples.

| Sample category | Sample count |
|---|---:|
| Normal breast tissue | 114 |
| Primary tumour | 1097 |
| Total | 1211 |

The portal-reported unpaired two-sample t-test yielded a p-value of 1.11022302462516e-16 (p < 0.001). The observed expression distribution was higher in primary tumour samples.

Exact group medians, fold changes and confidence intervals were not independently calculated because patient-level expression data were unavailable in the retained analysis.

**Figure 1.** EZH2 expression in normal breast tissue and primary breast tumours.

## 3. EZH2 expression across major breast cancer subclasses

EZH2 expression differed across the major breast cancer subclasses represented in UALCAN.

| Subclass | Sample count |
|---|---:|
| Normal | 114 |
| Luminal | 566 |
| HER2 positive | 37 |
| Triple negative | 116 |
| Total | 833 |

Triple-negative breast cancer exhibited the highest visually observed median EZH2 expression, followed by HER2-positive and luminal breast cancer.

Six pairwise comparisons were evaluated using the portal-reported p-values and multiple-testing corrections.

| Comparison | Raw p-value | BH-adjusted p-value | Holm-adjusted p-value |
|---|---:|---:|---:|
| Normal vs Luminal | <1e-12 | <=2e-12 | <=5e-12 |
| Normal vs HER2 positive | 4.015e-5 | 6.0225e-5 | 0.00012045 |
| Normal vs Triple negative | <1e-12 | <=2e-12 | <=5e-12 |
| Luminal vs HER2 positive | 0.040258 | 0.0483096 | 0.080516 |
| Luminal vs Triple negative | 8.881784e-16 | 5.329071e-15 | 5.329071e-15 |
| HER2 positive vs Triple negative | 0.102841 | 0.102841 | 0.102841 |

Five comparisons remained significant following Benjamini-Hochberg correction, whereas four remained significant following Holm correction.

The luminal versus HER2-positive comparison was significant under BH correction but not under Holm correction. The HER2-positive versus triple-negative comparison was not statistically significant under either correction.

Adjusted values for censored raw p-values represent conservative upper bounds.

The subclass analysis included 719 tumour samples, compared with 1097 primary tumour samples in the overall expression analysis. The reason for this difference in sample representation was not independently established.

**Figure 2.** EZH2 expression across major breast cancer subclasses.

## 4. Association between EZH2 expression and survival

Kaplan-Meier survival analysis included 1081 patients with breast cancer.

| Expression group | Patient count |
|---|---:|
| High expression | 270 |
| Low/medium expression | 811 |
| Total | 1081 |

The portal-reported survival comparison yielded a p-value of 0.72.

No statistically significant survival difference was detected between the two expression groups at the nominal significance threshold of 0.05.

Consequently, the null hypothesis of no survival association was not rejected under the investigated grouping and analysis conditions.

An adjusted hazard ratio was not estimated. The non-significant result does not establish equivalence between the groups or exclude a prognostic association under alternative analytical conditions.

**Figure 3.** Kaplan-Meier survival curves stratified by EZH2 expression.

## 5. Genomic alteration landscape of EZH2

Genomic alteration analysis of the TCGA Breast Invasive Carcinoma PanCancer Atlas study identified EZH2 alterations in 15 of 996 selected samples.

The overall alteration frequency was approximately 1.51%. The remaining 981 samples had no detected EZH2 alteration within the selected molecular profiles.

| Alteration category | Sample count | Percentage |
|---|---:|---:|
| Amplification | 7 | 0.70 |
| Deep deletion | 5 | 0.50 |
| Mutation | 3 | 0.30 |
| Total altered | 15 | 1.51 |
| Unaltered | 981 | 98.49 |

Three mutation records were identified in the downloaded mutation table.

| Protein change | Mutation classification | Copy-number status | Reported tumour VAF |
|---|---|---|---:|
| E197Rfs*12 | Frameshift deletion | Shallow deletion | 0.15 |
| S644* | Nonsense mutation | Diploid | 0.23 |
| T723I | Missense mutation | Gain | 0.49 |

The mutation positions were retained according to the cBioPortal transcript annotation. Exact mapping to the canonical UniProt protein sequence was not independently verified.

No direct functional effect or patient-level relationship between copy-number alteration and EZH2 expression was established.

**Figure 4.** Genomic alteration landscape of EZH2.

## 6. Protein association network analysis

The EZH2-centred STRING network contained 11 proteins connected by 42 undirected associations.

| Network parameter | Value |
|---|---:|
| Number of nodes | 11 |
| Number of edges | 42 |
| Expected edges reported by STRING | 12 |
| Average node degree | 7.64 |
| Network density | 0.7636 |
| Average local clustering coefficient | 0.8675 |
| STRING PPI enrichment p-value | 7.9e-12 |

The observed association confidence scores ranged from 0.793 to 0.999, exceeding the selected minimum confidence threshold of 0.700.

No duplicate undirected edges or self-loops were detected during network validation.

### 6.1 Degree centrality

| Protein | Degree | Normalized degree centrality |
|---|---:|---:|
| EZH2 | 10 | 1.0 |
| EED | 10 | 1.0 |
| SUZ12 | 10 | 1.0 |
| RBBP4 | 9 | 0.9 |
| HDAC1 | 8 | 0.8 |
| DNMT1 | 7 | 0.7 |
| PHF1 | 7 | 0.7 |
| DNMT3B | 6 | 0.6 |
| JARID2 | 6 | 0.6 |
| MTF2 | 6 | 0.6 |
| USP7 | 5 | 0.5 |

EZH2, EED and SUZ12 exhibited the highest degree centrality within the selected network.

R-calculated node degrees agreed with STRING-reported node degrees for all 11 proteins.

These centrality values describe the selected query-centred network and do not establish genome-wide or breast cancer-specific protein essentiality.

**Figure 5.** EZH2-centred protein association network.

**Figure 6.** Degree centrality of the 11 network proteins.

## 7. Functional enrichment analysis

STRING enrichment analysis returned 270 annotation records across 16 functional categories. Of these, 269 records satisfied the FDR threshold of 0.05.

The five primary functional categories contained 103 returned records, of which 102 were statistically significant.

| Functional category | Returned terms | Significant terms |
|---|---:|---:|
| GO Biological Process | 25 | 24 |
| GO Molecular Function | 21 | 21 |
| GO Cellular Component | 15 | 15 |
| KEGG pathways | 3 | 3 |
| Reactome pathways | 39 | 39 |
| Total | 103 | 102 |

### 7.1 Gene Ontology Biological Process

The most significant biological process was epigenetic negative regulation of gene expression (GO:0045814), involving 9 of the 11 input proteins, with an FDR of 2.55e-13.

Chromatin remodeling involved 10 input proteins and had an FDR of 5.80e-11.

Additional significant terms included negative regulation of macromolecule biosynthetic process, facultative heterochromatin formation and heterochromatin formation.

### 7.2 Gene Ontology Molecular Function

Transcription corepressor binding (GO:0001222) was the most significant molecular function, involving six input proteins with an FDR of 2.48e-10.

Chromatin binding involved nine input proteins and had an FDR of 2.20e-9.

Other significant molecular functions included histone reader activity and nucleosome binding.

### 7.3 Gene Ontology Cellular Component

The ESC/E(Z) complex (GO:0035098) was the most significant cellular component, involving seven input proteins with an FDR of 2.92e-17.

Other significant cellular components included heterochromatin, catalytic complex, nucleoplasm and chromatin silencing complex.

### 7.4 KEGG pathway enrichment

| Pathway | Input proteins | FDR |
|---|---:|---:|
| Polycomb repressive complex | 9 | 4.26e-18 |
| MicroRNAs in cancer | 4 | 0.00026 |
| Cysteine and methionine metabolism | 2 | 0.0386 |

All three returned KEGG pathways satisfied the selected FDR threshold.

### 7.5 Reactome pathway enrichment

The most significant Reactome pathway was PRC2 methylates histones and DNA (HSA-212300), involving nine input proteins with an FDR of 3.87e-20.

Epigenetic regulation of gene expression involved ten input proteins with an FDR of 4.62e-15.

These findings represent enrichment of functional annotations among selected network proteins, rather than measured pathway activation in breast tumours.

**Figures 7-11.** Functional enrichment dot plots for GO Biological Process, GO Molecular Function, GO Cellular Component, KEGG and Reactome.

## 8. Summary of primary hypothesis testing

| Hypothesis | Result | Statistical decision |
|---|---|---|
| No difference in EZH2 expression between tumour and normal tissue | p < 0.001 | Reject null hypothesis |
| No survival association under the selected expression grouping | p = 0.72 | Fail to reject null hypothesis |

The primary expression analysis supported differential EZH2 expression in breast cancer, whereas the survival analysis did not establish a statistically significant prognostic association.

## Main Research Figures

## Figure 1. EZH2 expression in breast cancer

*Figure 1 is omitted from this public version because redistribution permissions have not been verified. The corresponding findings are retained.*

Comparison of EZH2 mRNA expression between primary breast tumours (n = 1097) and normal breast tissues (n = 114) using TCGA-BRCA data through UALCAN. Expression is reported in TPM. Tumour expression was significantly higher than normal tissue expression (p < 0.001).

## Figure 2. EZH2 expression across breast cancer subclasses

*Figure 2 is omitted from this public version because redistribution permissions have not been verified. The corresponding findings are retained.*

EZH2 expression in normal tissues (n = 114), luminal tumours (n = 566), HER2-positive tumours (n = 37), and triple-negative tumours (n = 116). Triple-negative tumours showed the highest visually estimated median expression. Five of six pairwise comparisons remained significant after Benjamini-Hochberg correction. Source: UALCAN.

## Figure 3. Overall survival according to EZH2 expression

*Figure 3 is omitted from this public version because redistribution permissions have not been verified. The corresponding findings are retained.*

Kaplan-Meier survival analysis comparing high EZH2 expression (n = 270) with low or medium expression (n = 811) in TCGA-BRCA. No statistically significant survival difference was observed (reported p = 0.72). Source: UALCAN. The analysis was unadjusted.

## Figure 4. Genomic alterations of EZH2

*This cBioPortal figure is omitted from the public release because dataset-specific redistribution permissions have not been verified. The corresponding scientific findings are retained.*

OncoPrint showing EZH2 mutations and copy-number alterations in the TCGA Breast Invasive Carcinoma PanCancer Atlas cohort. Alterations were observed in 15 of 996 profiled samples (1.51%). Source: cBioPortal.

## Figure 5. EZH2-centred protein association network

![Figure 5](../05_Figures/05_Protein_Network/08_EZH2_Protein_Association_Network.png)

STRING functional protein association network comprising 11 proteins and 42 edges. The minimum confidence threshold was 0.700. The network showed significant association enrichment (p = 7.9e-12). Edges represent functional associations and do not necessarily indicate direct physical binding.

## Figure 6. Protein degree centrality

![Figure 6](../05_Figures/05_Protein_Network/14_EZH2_Protein_Degree_Centrality.png)

Degree centrality calculated in R from the STRING interaction network. EZH2, EED and SUZ12 shared the highest degree of 10. Degree represents the number of neighbouring proteins within the selected network.

## Figure 7. GO biological process enrichment

![Figure 7](../05_Figures/06_Functional_Enrichment/15_EZH2_GO_BP_Dotplot.png)

Top enriched Gene Ontology biological processes ranked by false discovery rate. Epigenetic negative regulation of gene expression and chromatin remodeling were prominent terms. Gene ratio represents the proportion of the 11 network proteins associated with each term. Dot size represents protein count and colour represents statistical significance.

## Figure 8. Reactome pathway enrichment

![Figure 8](../05_Figures/06_Functional_Enrichment/19_EZH2_Reactome_Dotplot.png)

Top enriched Reactome pathways associated with the EZH2-centred protein network. PRC2 methylates histones and DNA was the most significantly enriched pathway (FDR = 3.87e-20). Enrichment indicates annotation overrepresentation rather than experimentally demonstrated pathway activation.

# Discussion

## 1. Overview of the principal findings

The present study investigated the molecular and clinical relevance of EZH2 in breast cancer through an integrated analysis of gene expression, clinical subclasses, survival, genomic alterations, protein associations and functional enrichment.

The principal findings included elevated EZH2 expression in breast tumours, variation across clinical subclasses, a non-significant survival association, a relatively low genomic alteration frequency and substantial enrichment of chromatin-associated biological functions.

Together, these observations support the biological relevance of EZH2 in breast cancer while highlighting the distinction between differential expression and prognostic utility.

## 2. EZH2 overexpression in breast cancer

The significantly elevated expression of EZH2 in primary breast tumours compared with normal tissue is consistent with previous investigations describing increased EZH2 expression in breast malignancies.

Kleer et al. (2003) reported elevated EZH2 expression in aggressive breast cancers and demonstrated associations with adverse clinicopathological characteristics.

Similarly, Li et al. (2023) identified EZH2 as an upregulated hub gene through integrated transcriptomic and protein network analyses.

The present findings are biologically compatible with the established role of EZH2 in epigenetic regulation. As a catalytic component of PRC2, EZH2 participates in histone H3 lysine 27 methylation, which contributes to transcriptional repression and regulation of cellular identity.

Anwar et al. (2021) additionally described noncanonical EZH2 functions in breast cancer, including regulatory activities that extend beyond conventional PRC2-mediated transcriptional repression.

However, elevated EZH2 mRNA expression alone does not establish increased enzymatic activity, altered H3K27 methylation or direct repression of specific tumour suppressor genes.

The expression results therefore support an association with the malignant state rather than demonstrating a causal mechanism.

## 3. Clinical subclass-specific expression

The highest visually observed median EZH2 expression occurred in triple-negative breast cancer, followed by HER2-positive and luminal breast cancer.

This pattern is compatible with previous literature linking elevated EZH2 expression to aggressive breast cancer characteristics and hormone receptor-negative disease.

Kleer et al. (2003) reported associations between elevated EZH2 expression and negative estrogen and progesterone receptor status.

Anwar et al. (2021) also discussed the relevance of EZH2 in aggressive breast cancer phenotypes, including triple-negative breast cancer.

Nevertheless, the present statistical comparisons require careful interpretation. Although triple-negative breast cancer exhibited the highest observed median, its expression was not significantly different from the HER2-positive group.

Furthermore, the luminal versus HER2-positive comparison was sensitive to the selected multiple-testing correction.

Five comparisons remained significant following Benjamini-Hochberg correction, whereas four remained significant following Holm correction.

These observations illustrate the importance of multiple-testing control when evaluating several clinical categories.

Unequal subgroup sizes, particularly the relatively small HER2-positive group, may also influence statistical precision.

The findings support subclass-associated expression differences but do not establish EZH2 as a reliable classifier of individual breast cancer subclasses.

## 4. Differential expression versus prognostic significance

Despite the significant tumour-associated elevation of EZH2 expression, the survival analysis did not identify a statistically significant difference between the high-expression and low/medium-expression groups (p = 0.72).

This finding is particularly important because differential expression and prognostic association represent distinct biological and statistical questions.

A gene may distinguish malignant from non-malignant tissue without reliably predicting survival among patients who already have the disease.

Chen et al. (2015) reported that elevated EZH2 expression was associated with adverse overall survival across multiple cancer types. However, their breast cancer-specific overall survival subgroup did not demonstrate a statistically significant association.

The breast cancer subgroup yielded a pooled hazard ratio of 1.53 with a 95% confidence interval of 0.78-3.00 and a p-value of 0.216.

This breast cancer-specific result provides relevant context for the non-significant survival association observed in the present study.

In contrast, Kleer et al. (2003) reported associations between elevated EZH2 expression and adverse breast cancer outcomes, including disease-specific survival.

Li et al. (2023) also identified EZH2 as a candidate prognostic factor through transcriptomic and network-based investigations.

Differences in survival endpoints, expression measurement platforms, patient populations, treatment characteristics, expression thresholds and statistical models may contribute to variation among studies.

These explanations remain plausible hypotheses rather than factors directly tested in the present analysis.

The current survival comparison was unadjusted and did not provide an independently estimated hazard ratio.

Consequently, the results neither establish independent prognostic significance nor exclude a prognostic association under alternative analytical conditions.

## 5. Genomic alterations and expression regulation

EZH2 genomic alterations were identified in approximately 1.51% of the selected TCGA-BRCA PanCancer Atlas samples.

The detected alterations included amplifications, deep deletions and mutations.

The relatively low alteration frequency contrasts with the broader elevation of EZH2 expression observed in the tumour-versus-normal comparison.

This contrast suggests that genomic alterations alone may not account for the observed expression pattern.

Potential alternative explanations include transcriptional regulation, epigenetic mechanisms, altered cellular composition and post-transcriptional regulation.

Wozniak and Czyz (2025) described diverse oncogenic and noncanonical EZH2 activities across cancer types, emphasizing the complexity of EZH2 regulation and function.

However, the expression and genomic alteration analyses were not linked at the individual patient level.

The present study therefore cannot determine whether specific copy-number alterations or mutations were associated with altered EZH2 expression.

The identified frameshift, nonsense and missense variants represent candidates for further investigation, but their functional consequences were not experimentally established.

## 6. Protein association network and epigenetic regulation

The STRING-derived EZH2-centred network demonstrated substantial connectivity among proteins associated with chromatin regulation and epigenetic modification.

EZH2, EED and SUZ12 shared the highest degree centrality within the selected network.

This observation is consistent with the established biological organization of PRC2, in which these proteins contribute to complex formation and catalytic function.

The presence of DNMT1, DNMT3B, HDAC1, RBBP4, JARID2, MTF2, PHF1 and USP7 provides additional functional context involving chromatin modification, transcriptional regulation and protein-associated regulatory mechanisms.

Anwar et al. (2021) and Wozniak and Czyz (2025) described both canonical and noncanonical EZH2 activities, supporting the interpretation of EZH2 within a broader regulatory framework.

The agreement between independently calculated node degrees and STRING-reported degrees supports the computational consistency of the network analysis.

Nevertheless, the network was deliberately constructed around EZH2 using selected high-confidence associations.

High connectivity is therefore partly influenced by the network construction procedure.

STRING associations may represent functional relationships rather than direct physical binding, and the selected network was not derived specifically from breast tumour samples.

The centrality results should not be interpreted as proof of cancer-specific protein essentiality.

## 7. Functional enrichment and biological interpretation

Functional enrichment identified substantial representation of epigenetic regulation, chromatin remodeling, transcription corepressor binding, Polycomb complexes and PRC2-associated pathways.

The consistency of these themes across GO, KEGG and Reactome supports the established functional context of the selected EZH2-associated proteins.

The strongest enrichment signals were associated with PRC2-related functions and epigenetic negative regulation of gene expression.

These observations are compatible with the canonical role of EZH2 in histone methylation and chromatin-associated transcriptional regulation.

The identification of additional pathways involving microRNAs in cancer and methionine metabolism provides potential directions for further investigation.

However, these annotations do not establish direct regulation of those pathways by EZH2.

Similarly, the Reactome pathway describing PRC2-associated histone and DNA methylation should not be interpreted as evidence that EZH2 directly catalyzes DNA methylation.

The enrichment analysis was performed on selected network proteins rather than experimentally measured differentially expressed genes.

Accordingly, the results represent functional annotation overrepresentation and not evidence of pathway activation in breast cancer.

The overlapping biological annotations across databases also mean that enrichment results should not be treated as independent lines of experimental validation.

## 8. Integrated biological interpretation

The combined findings support a model in which EZH2 is associated with the malignant expression phenotype and established epigenetic regulatory machinery.

Elevated tumour expression and subclass-associated variation suggest potential relevance to breast cancer heterogeneity.

The protein network and functional enrichment analyses provide mechanistic context consistent with established PRC2 biology.

However, the non-significant survival association demonstrates that biological relevance does not necessarily translate into clinically useful prognostic performance.

The low genomic alteration frequency further highlights the importance of investigating regulatory mechanisms beyond direct genomic alterations.

This integrated analysis therefore positions EZH2 as a biologically relevant candidate for further breast cancer research rather than a clinically validated prognostic biomarker.

## 9. Implications for future research

Future investigations should evaluate EZH2 using patient-level expression and clinical data, including multivariable Cox proportional hazards models adjusted for relevant clinicopathological factors.

Independent cohort validation would help assess the reproducibility of expression and survival associations.

Additional analyses could investigate continuous expression measurements, alternative expression thresholds, subclass-specific survival associations and matched copy-number and expression data.

Protein abundance and histone methylation measurements would help determine whether transcript-level differences correspond to altered functional activity.

Experimental validation would ultimately be required to establish causal mechanisms and evaluate therapeutic relevance.

The present study provides a structured exploratory foundation for these investigations without establishing clinical utility or therapeutic efficacy.

# Study Limitations

## 1. Retrospective study design

The present investigation relied on publicly available retrospective datasets and computational resources. Consequently, the observed associations cannot establish causal relationships between EZH2 expression and breast cancer development or progression.

## 2. Gene expression measurement

The expression analysis utilized bulk tissue RNA sequencing data. Differences in tumour purity, stromal composition, immune infiltration and cellular heterogeneity may influence measured EZH2 expression.

Transcript abundance does not necessarily reflect protein abundance, enzymatic activity or histone methylation status.

## 3. Clinical subclass representation

The clinical subclass groups differed substantially in sample size, with relatively limited representation of HER2-positive breast cancer.

Not all primary tumour samples were represented in the selected subclass analysis. The reasons for this difference were not independently verified.

Exact expression medians and patient-level effect sizes were not independently calculated from the underlying expression measurements.

## 4. Survival analysis

The survival analysis was based on an unadjusted comparison between expression-defined groups.

According to published UALCAN methodology, high expression is defined using the upper quartile, while the remaining samples constitute the low/medium-expression group.

The exact numerical expression threshold and current portal implementation were not independently reproduced.

Categorization of continuous expression measurements may reduce statistical information.

Potential confounding variables, including age, tumour stage, clinical subclass and treatment history, were not incorporated into a multivariable survival model.

Hazard ratios and corresponding confidence intervals were not independently estimated.

The non-significant survival result should therefore not be interpreted as definitive evidence of the absence of a prognostic association.

## 5. Independent cohort validation

The expression and survival findings were not validated using an independent external breast cancer cohort.

The TCGA-derived datasets accessed through different analytical platforms may contain overlapping patients and should not be considered independent validation cohorts.

## 6. Genomic alteration analysis

The genomic alteration analysis was restricted to the selected samples and mutation and copy-number profiles available through cBioPortal.

Genomic alterations and expression measurements were not matched at the individual patient level.

The functional consequences of the identified EZH2 variants were not experimentally evaluated.

Differences between the protein reference sequences used by cBioPortal and UniProt also require careful consideration when interpreting variant positions and protein domains.

## 7. Protein association network

The STRING network was constructed around EZH2 using a restricted set of high-confidence associated proteins.

Network topology and centrality measurements are influenced by the selected query protein, confidence threshold, network size and available database annotations.

STRING associations may represent functional relationships rather than experimentally established direct physical interactions.

The network was not specifically reconstructed from breast cancer tissue measurements.

## 8. Functional enrichment analysis

Functional enrichment was performed using a selected set of eleven network proteins rather than an experimentally derived list of differentially expressed genes.

The selection procedure may preferentially enrich established EZH2-associated chromatin and epigenetic functions.

Overlapping gene annotations across GO, KEGG and Reactome may produce related enrichment results.

The exact effective enrichment background was not independently reconstructed.

Functional annotation overrepresentation does not demonstrate pathway activation, inhibition or causal regulatory activity in breast cancer.

## 9. Statistical and computational reproducibility

Although network statistics and functional enrichment outputs were processed using R, the portal-derived expression and survival analyses were not independently reproduced from patient-level data.

Database updates and changes in analytical platform implementations may influence future results.

The multiple-testing corrections applied to the clinical subclass comparisons were exploratory and were not formally preregistered.

## 10. Experimental and clinical validation

No laboratory experiments were performed to validate the computational findings.

The study did not evaluate diagnostic accuracy, independent prognostic performance, therapeutic response or clinical utility.

Accordingly, EZH2 should be considered a biologically relevant research candidate rather than a clinically validated biomarker on the basis of the present investigation.

# Conclusion

The present study integrated gene expression analysis, clinical subclass comparisons, survival analysis, genomic alteration profiling, protein association network analysis and functional enrichment to investigate the biological and potential prognostic significance of EZH2 in breast invasive carcinoma.

EZH2 expression was significantly elevated in primary breast tumour samples compared with normal breast tissue. Clinical subclass analysis demonstrated heterogeneous expression patterns, with triple-negative breast cancer exhibiting the highest visually observed median expression. However, the difference between HER2-positive and triple-negative groups was not statistically significant.

Despite the observed expression differences, the survival analysis did not identify a statistically significant association between EZH2 expression groups and overall survival (p = 0.72). Therefore, the present findings do not establish EZH2 as an independent prognostic biomarker.

Genomic alterations affecting EZH2 were observed in approximately 1.51% of the selected breast cancer samples. These findings suggest that detectable genomic alterations alone are unlikely to provide a complete explanation for the observed expression patterns, although matched patient-level analyses would be necessary to investigate this relationship.

Protein association network analysis identified EZH2, EED and SUZ12 as highly connected proteins within the selected network. Functional enrichment further highlighted biological processes associated with Polycomb-mediated regulation, chromatin organization, transcriptional repression and epigenetic modification.

Together, these findings support the biological relevance of EZH2 in breast cancer and its established association with epigenetic regulatory mechanisms. However, differential expression and functional associations do not independently demonstrate prognostic performance, causal involvement or therapeutic effectiveness.

Future investigations should incorporate independent breast cancer cohorts, continuous expression-based survival modelling, multivariable Cox regression, matched genomic and transcriptomic data, protein-level validation and experimental functional studies.

In conclusion, EZH2 represents a biologically relevant candidate for further investigation in breast cancer, particularly in the context of epigenetic regulation and clinical heterogeneity. Its independent prognostic significance and clinical utility require further validation.

# References

1. Anwar T, Gonzalez ME, Kleer CG. Noncanonical functions of the Polycomb group protein EZH2 in breast cancer. Am J Pathol. 2021;191(5):774-783. https://doi.org/10.1016/j.ajpath.2021.01.013

2. Wozniak M, Czyz M. Exploring oncogenic roles and clinical significance of EZH2: focus on non-canonical activities. Ther Adv Med Oncol. 2025;17. https://doi.org/10.1177/17588359241306026

3. Chen S, et al. Enhancer of Zeste Homolog 2 as an independent prognostic marker for cancer: a meta-analysis. PLoS One. 2015;10(5):e0125480. https://doi.org/10.1371/journal.pone.0125480

4. Kleer CG, et al. EZH2 is a marker of aggressive breast cancer and promotes neoplastic transformation of breast epithelial cells. Proc Natl Acad Sci U S A. 2003;100(20):11606-11611. https://doi.org/10.1073/pnas.1933744100

5. Li Y, Chen G, Zhang K, Cao J, Zhao H, Cong Y, Qiao G. Integrated transcriptome and network analysis identifies EZH2/CCNB1/PPARG as prognostic factors in breast cancer. Front Genet. 2023;13:1117081. https://doi.org/10.3389/fgene.2022.1117081

6. National Center for Biotechnology Information. NCBI Gene: EZH2, Gene ID 2146. https://www.ncbi.nlm.nih.gov/gene/2146

7. UniProt Consortium. UniProtKB: Histone-lysine N-methyltransferase EZH2, accession Q15910. https://www.uniprot.org/uniprotkb/Q15910

8. UALCAN. TCGA breast invasive carcinoma gene expression and survival analysis portal. https://ualcan.path.uab.edu/

9. Chandrashekar DS, et al. UALCAN: A portal for facilitating tumor subgroup gene expression and survival analyses. Neoplasia. 2017;19(8):649-658. https://doi.org/10.1016/j.neo.2017.05.002

10. Chandrashekar DS, et al. UALCAN: An update to the integrated cancer data analysis platform. Neoplasia. 2022;25:18-27. https://doi.org/10.1016/j.neo.2022.01.001

11. cBioPortal for Cancer Genomics. Breast Invasive Carcinoma, TCGA PanCancer Atlas. Study ID: brca_tcga_pan_can_atlas_2018. https://www.cbioportal.org/

12. STRING database. Protein association networks and functional enrichment. Version 12.5. https://string-db.org/

13. Gene Ontology Consortium. Gene Ontology resource. https://geneontology.org/

14. Kyoto Encyclopedia of Genes and Genomes. KEGG pathway database. https://www.kegg.jp/

15. Reactome. Biological pathway knowledgebase. https://reactome.org/

16. National Cancer Institute. Genomic Data Commons. https://portal.gdc.cancer.gov/

# Supplementary Materials

Supplementary materials provide additional statistical, genomic and functional information supporting the integrated investigation of EZH2 in breast cancer.

## Supplementary Tables

| Table | Description |
|---|---|
| S1 | Tumour versus normal expression statistics |
| S2 | Clinical subclass comparisons and adjusted p-values |
| S3 | Survival analysis statistics |
| S4 | Genomic alteration frequencies |
| S5 | Mutation characterization |
| S6 | Variant allele frequency validation |
| S7 | Protein network statistics |
| S8 | Protein degree centrality |
| S9 | Network degree validation |
| S10 | Functional enrichment category summary |
| S11 | Complete functional enrichment results |
| S12 | Top enriched biological terms |
| S13 | Integrated analysis results |
| S14 | Database version information |

## Supplementary Figures

Additional expression, survival, genomic alteration, protein network and functional enrichment visualizations are retained in the project figure directory. Final supplementary figure numbering will be assigned during figure organization.

## Computational Reproducibility

R scripts supporting protein network analysis and functional enrichment processing are available in the 04_Scripts directory.

Portal-derived expression and survival statistics were recorded from UALCAN and were not independently recalculated from patient-level data.

## Data Availability

The study uses publicly accessible bioinformatics resources, including UALCAN, cBioPortal, STRING, NCBI Gene and UniProt.

Derived summary tables and computational outputs are retained within the project directory.

Raw patient-level records and third-party research article PDFs are excluded from the planned public repository release.

# Supplementary Figures

## Figure S01. EZH2 alteration frequency

*This cBioPortal figure is omitted from the public release because dataset-specific redistribution permissions have not been verified. The corresponding scientific findings are retained.*

Frequency of EZH2 genomic alterations in the selected TCGA-BRCA PanCancer Atlas cohort. Source: cBioPortal.

## Figure S02. Absolute genomic alteration counts

*This cBioPortal figure is omitted from the public release because dataset-specific redistribution permissions have not been verified. The corresponding scientific findings are retained.*

Distribution of seven amplifications, five deep deletions and three mutation records among 996 profiled samples. Source: cBioPortal.

## Figure S03. EZH2 mutation distribution

*This cBioPortal figure is omitted from the public release because dataset-specific redistribution permissions have not been verified. The corresponding scientific findings are retained.*

Protein lollipop representation of E197Rfs*12, S644* and T723I alterations. Transcript-specific residue numbering requires consideration when comparing cBioPortal and UniProt annotations.

## Figure S04. STRING biological process enrichment

![Figure S04](../05_Figures/06_Functional_Enrichment/09_EZH2_GO_Biological_Process.png)

Original STRING visualization of enriched GO biological processes associated with the EZH2-centred network.

## Figure S05. STRING molecular function enrichment

![Figure S05](../05_Figures/06_Functional_Enrichment/10_EZH2_GO_Molecular_Function.png)

Original STRING visualization of enriched GO molecular functions.

## Figure S06. STRING cellular component enrichment

![Figure S06](../05_Figures/06_Functional_Enrichment/11_EZH2_GO_Cellular_Component.png)

Original STRING visualization of enriched GO cellular components.

## Figure S07. STRING KEGG pathway enrichment

*Figure S07 is omitted from this public version because redistribution permissions have not been verified. The corresponding findings are retained.*

Original STRING visualization of enriched KEGG pathways.

## Figure S08. STRING Reactome pathway enrichment

![Figure S08](../05_Figures/06_Functional_Enrichment/13_EZH2_Reactome_Pathways.png)

Original STRING visualization of enriched Reactome pathways.

## Figure S09. GO molecular function dot plot

![Figure S09](../05_Figures/06_Functional_Enrichment/16_EZH2_GO_MF_Dotplot.png)

R-generated visualization of enriched molecular functions, including transcription corepressor binding and chromatin binding.

## Figure S10. GO cellular component dot plot

![Figure S10](../05_Figures/06_Functional_Enrichment/17_EZH2_GO_CC_Dotplot.png)

R-generated visualization of enriched cellular components. The ESC/E(Z) complex was the most significantly enriched term (FDR = 2.92e-17).

## Figure S11. KEGG pathway dot plot

*Figure S11 is omitted from this public version because redistribution permissions have not been verified. The corresponding findings are retained.*

R-generated visualization of three significantly enriched KEGG pathways: Polycomb repressive complex, MicroRNAs in cancer, and cysteine and methionine metabolism.


## Public Release Notice

This manuscript is a public-release version of the complete EZH2 research project.
Selected third-party figures are omitted because redistribution permissions have not been verified.
Scientific interpretations and original figure numbering are preserved.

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

