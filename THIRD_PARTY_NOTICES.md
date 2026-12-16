# Third-Party Notices and Attribution

Project: In Silico Investigation of EZH2 in Breast Cancer

## 1. Scope

This repository contains original computational work
and selected materials derived from external scientific
databases and public analysis platforms.

Any license applied to original project materials
does not automatically extend to third-party content.

Third-party materials remain subject to their
respective licensing and attribution requirements.

## 2. STRING Database

- Database version: STRING v12.5
- Organism: Homo sapiens
- Query protein: EZH2
- Access date: 2026-12-15
- Website: https://string-db.org/
- License information: https://string-db.org/cgi/access?footer_active_subpage=licensing
- CC BY 4.0: https://creativecommons.org/licenses/by/4.0/

Selected STRING network datasets and visualizations
are attributed to STRING v12.5.

R-generated network and enrichment figures are
identified as modified or derived visualizations.

STRING licensing does not override separate
restrictions applicable to third-party content.

See [Figure Attribution](05_Figures/FIGURE_ATTRIBUTION.csv)
and [Raw Data Documentation](02_Raw_Data/README.md).

## 3. cBioPortal for Cancer Genomics

- Website: https://www.cbioportal.org/
- Documentation: https://docs.cbioportal.org/
- Study: Breast Invasive Carcinoma, TCGA PanCancer Atlas
- Study ID: brca_tcga_pan_can_atlas_2018

Selected genomic alteration visualizations
are attributed to cBioPortal and the TCGA study.

The portal provides figure reuse guidance.
However, dataset-specific redistribution conditions
require separate consideration.

All four cBioPortal figures are withheld
pending dataset-specific redistribution permission.

Original mutation exports and selected variant-level
tables are retained locally and are not distributed.

## 4. UALCAN

- Website: https://ualcan.path.uab.edu/
- Source dataset: TCGA Breast Invasive Carcinoma

Gene expression, clinical subgroup and survival
findings are attributed to UALCAN.

Original UALCAN visualizations are withheld
because redistribution permission has not been verified.

Selected aggregate findings and original
scientific interpretations are retained.

## 5. Gene Ontology

- Website: https://geneontology.org/

Gene Ontology terms were used to interpret
biological processes, molecular functions
and cellular components.

Selected enrichment results acknowledge
the Gene Ontology Consortium and STRING.

## 6. Reactome

- Website: https://reactome.org/

Reactome pathway annotations were used
in functional enrichment interpretation.

Selected pathway results and derived visualizations
acknowledge Reactome and STRING.

## 7. KEGG

- Website: https://www.kegg.jp/

KEGG pathway information contributed to
the original functional enrichment investigation.

The complete enrichment input dataset,
selected enrichment result tables and KEGG figures
are withheld because redistribution permission
has not been verified.

The enrichment script can regenerate these outputs
locally when the required dataset is supplied.

Local regeneration does not establish permission
to redistribute the generated outputs.

## 8. NCBI Gene and UniProt

- NCBI Gene: https://www.ncbi.nlm.nih.gov/gene/2146
- UniProt: https://www.uniprot.org/uniprotkb/Q15910

These resources supported the biological
characterization of EZH2.

Their respective database rights and
attribution requirements remain applicable.

## 9. TCGA and Genomic Data Commons

- Website: https://portal.gdc.cancer.gov/

The Cancer Genome Atlas data contributors
are acknowledged for the cancer datasets
underlying the portal-based analyses.

No original patient-level TCGA dataset
is intentionally included in this release.

## 10. Scientific Publications

Scientific publications are acknowledged
through bibliographic references.

Downloaded literature PDFs are retained locally
and are not included in the public repository.

See [Scientific References](REFERENCES.md).

## 11. Original Project Materials

Original R scripts, scientific interpretations
and project documentation are distinguished
from third-party database content.

Eligible original R scripts are licensed under the MIT License.
Eligible original scientific documentation is licensed under CC BY 4.0. Third-party materials are excluded from these grants.

## 12. Redistribution Limitations

Public accessibility of a database does not
automatically establish unrestricted redistribution rights.

Citation and attribution do not replace
applicable licensing or permission requirements.

Materials with unresolved redistribution conditions
must be reviewed or withheld before publication.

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

