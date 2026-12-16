# EZH2 Functional Enrichment Reproducibility Report

Verification date: 2026-12-16
R version: R version 4.5.2 (2025-10-31 ucrt)

## Objective

Verify computational reproducibility of the
EZH2 functional enrichment analysis.

## Testing methodology

- Analysis executed in a temporary directory.
- The staged R script was used.
- Original STRING input datasets were used.
- Generated CSV files were compared with
  the original project results.
- Table contents and MD5 checksums were verified.

## Verification results

- Script execution: PASS
- CSV files compared: 8
- Matching CSV contents: 8
- Identical MD5 checksums: 8
- Generated figure files: 10

## Scientific results

- Total enrichment records: 270
- Significant records: 269
- Primary significant records: 102

## Conclusion

All eight enrichment result tables were
reproduced with identical contents and
identical MD5 checksums.

## Limitations

The test establishes computational reproducibility
using the original input datasets and R environment.

It does not independently validate the statistical
calculations performed by STRING.

Independent data retrieval and cross-platform
reproducibility have not been verified.

Generated figures were not compared pixel by pixel.

The complete enrichment input dataset and selected
outputs are withheld from public redistribution
because KEGG permissions remain unverified.
