# Run this script from the project root directory.
# This analysis uses base R.

if (!dir.exists("02_Raw_Data/03_STRING")) {
    stop("Please run this script from the project root.")
}

# ==================================================
# EZH2 Breast Cancer Bioinformatics Project
# Functional Enrichment Analysis
# Source: STRING
# ==================================================


results_dir <- "06_Results/06_Functional_Enrichment"
figure_dir <- "05_Figures/06_Functional_Enrichment"

dir.create(results_dir, recursive = TRUE,
           showWarnings = FALSE)

dir.create(figure_dir, recursive = TRUE,
           showWarnings = FALSE)

# 1. Import original data

enrichment <- read.delim(
  "02_Raw_Data/03_STRING/06_EZH2_Functional_Enrichment.tsv",
  check.names = FALSE,
  stringsAsFactors = FALSE
)

# 2. Import network proteins

network <- read.delim(
  "02_Raw_Data/03_STRING/01_EZH2_Network_Interactions.tsv",
  check.names = FALSE,
  comment.char = "",
  stringsAsFactors = FALSE
)

proteins <- sort(unique(c(
  network[["#node1"]],
  network[["node2"]]
)))

n_proteins <- length(proteins)

# 3. Quality control

observed <- unique(trimws(unlist(
  strsplit(enrichment$preferredNames, ",")
)))

stopifnot(
  n_proteins == 11,
  setequal(proteins, observed),
  all(enrichment$ncbiTaxonId == 9606),
  all(is.finite(enrichment$fdr)),
  all(enrichment$fdr >= 0),
  all(enrichment$fdr <= 1),
  all(is.finite(enrichment$p_value)),
  all(enrichment$p_value >= 0),
  all(enrichment$p_value <= 1),
  !anyDuplicated(
    enrichment[, c("category", "term")]
  ),
  all(enrichment$number_of_genes >= 1),
  all(enrichment$number_of_genes <= n_proteins),
  all(lengths(strsplit(
    enrichment$preferredNames, ","
  )) == enrichment$number_of_genes)
)

# 4. Calculate visualization parameters

enrichment$Gene_Ratio <-
  enrichment$number_of_genes / n_proteins

enrichment$Gene_Percentage <-
  enrichment$Gene_Ratio * 100

enrichment$Neg_Log10_FDR <-
  -log10(pmax(
    enrichment$fdr,
    .Machine$double.xmin
  ))

enrichment$Significant <-
  enrichment$fdr < 0.05

enrichment <- enrichment[
  order(enrichment$category,
        enrichment$fdr,
        enrichment$term),
]

# 5. Save complete results

write.csv(
  enrichment,
  file.path(
    results_dir,
    "01_EZH2_Complete_Enrichment_Results.csv"
  ),
  row.names = FALSE
)

# 6. Category summary

category_summary <- data.frame(
  Category = sort(unique(enrichment$category))
)

category_summary$Total_Terms <- sapply(
  category_summary$Category,
  function(x) sum(enrichment$category == x)
)

category_summary$Significant_Terms <- sapply(
  category_summary$Category,
  function(x) sum(
    enrichment$category == x &
      enrichment$Significant
  )
)

write.csv(
  category_summary,
  file.path(
    results_dir,
    "02_EZH2_Enrichment_Category_Summary.csv"
  ),
  row.names = FALSE
)

# 7. Define categories and output names

categories <- c(
  "Process", "Function", "Component",
  "KEGG", "RCTM"
)

titles <- c(
  "GO Biological Process",
  "GO Molecular Function",
  "GO Cellular Component",
  "KEGG Pathways",
  "Reactome Pathways"
)

file_stems <- c(
  "03_EZH2_GO_Biological_Process",
  "04_EZH2_GO_Molecular_Function",
  "05_EZH2_GO_Cellular_Component",
  "06_EZH2_KEGG_Pathways",
  "07_EZH2_Reactome_Pathways"
)

figure_stems <- c(
  "15_EZH2_GO_BP_Dotplot",
  "16_EZH2_GO_MF_Dotplot",
  "17_EZH2_GO_CC_Dotplot",
  "18_EZH2_KEGG_Dotplot",
  "19_EZH2_Reactome_Dotplot"
)

# 8. Define common colour scale

primary <- subset(
  enrichment,
  category %in% categories & Significant
)

colour_limits <- range(primary$Neg_Log10_FDR)

palette <- colorRampPalette(
  c("#398CA0", "#8064B5", "#9D285E")
)(100)

# 9. Define dot plot function

draw_dotplot <- function(data, title) {
  
  data <- data[order(data$fdr, data$term), ]
  data <- head(data, 10)
  data <- data[rev(seq_len(nrow(data))), ]
  
  labels <- vapply(
    data$description,
    function(x) paste(
      strwrap(x, width = 37),
      collapse = "\n"
    ),
    character(1)
  )
  
  y <- seq_len(nrow(data))
  
  colour_index <- 1 + round(
    99 * (data$Neg_Log10_FDR -
            colour_limits[1]) /
      max(diff(colour_limits), 1e-10)
  )
  
  colour_index <- pmax(
    1, pmin(100, colour_index)
  )
  
  # Separate plotting and legend panels
  
  layout(
    matrix(c(1, 2), ncol = 1),
    heights = c(8, 1.5)
  )
  
  par(
    mar = c(4, 16, 5, 3),
    las = 1
  )
  
  plot(
    data$Gene_Ratio,
    y,
    type = "n",
    xlim = c(0, 1.06),
    ylim = c(0.4, nrow(data) + 0.6),
    yaxt = "n",
    xlab = "Gene ratio",
    ylab = "",
    main = paste("EZH2:", title),
    bty = "l"
  )
  
  abline(
    v = seq(0, 1, 0.2),
    col = "grey88",
    lty = 2
  )
  
  axis(
    2,
    at = y,
    labels = labels,
    tick = FALSE,
    cex.axis = 0.85
  )
  
  points(
    data$Gene_Ratio,
    y,
    pch = 21,
    bg = palette[colour_index],
    col = "grey35",
    cex = 1.1 * sqrt(data$number_of_genes)
  )
  
  mtext(
    paste0(
      "STRING | ",
      n_proteins,
      " input proteins | FDR < 0.05"
    ),
    side = 3,
    line = 0.4,
    cex = 0.85
  )
  
  # Dedicated legend panel
  
  par(mar = c(0, 1, 0, 1))
  
  plot.new()
  
  plot.window(
    xlim = c(0, 1),
    ylim = c(0, 1)
  )
  
  legend(
    x = 0.04,
    y = 0.9,
    legend = c("2", "6", "11"),
    title = "Protein count",
    pch = 21,
    pt.bg = "grey70",
    pt.cex = 1.1 * sqrt(c(2, 6, 11)),
    horiz = TRUE,
    bty = "n",
    cex = 0.9
  )
  
  legend(
    x = 0.55,
    y = 0.9,
    legend = format(
      seq(
        colour_limits[1],
        colour_limits[2],
        length.out = 3
      ),
      digits = 3
    ),
    title = "-log10(FDR)",
    fill = palette[c(1, 50, 100)],
    horiz = TRUE,
    bty = "n",
    cex = 0.9
  )
  
  layout(1)
}

# 10. Generate results and figures

top_terms <- list()

for (i in seq_along(categories)) {
  
  selected <- subset(
    enrichment,
    category == categories[i] &
      Significant
  )
  
  selected <- selected[
    order(selected$fdr, selected$term),
  ]
  
  write.csv(
    selected,
    file.path(
      results_dir,
      paste0(file_stems[i], ".csv")
    ),
    row.names = FALSE
  )
  
  top_terms[[i]] <- head(selected, 10)
  
  if (nrow(selected) == 0) next
  
  # High-resolution PNG
  
  png(
    file.path(
      figure_dir,
      paste0(figure_stems[i], ".png")
    ),
    width = 3300,
    height = 2700,
    res = 300
  )
  
  draw_dotplot(selected, titles[i])
  
  dev.off()
  
  # Vector SVG
  
  svg(
    file.path(
      figure_dir,
      paste0(figure_stems[i], ".svg")
    ),
    width = 11,
    height = 9
  )
  
  draw_dotplot(selected, titles[i])
  
  dev.off()
  
  cat(
    titles[i], ":",
    nrow(selected),
    "significant terms;",
    min(10, nrow(selected)),
    "plotted\n"
  )
}

# 11. Save plotted terms

write.csv(
  do.call(rbind, top_terms),
  file.path(
    results_dir,
    "08_EZH2_Top_Enrichment_Terms.csv"
  ),
  row.names = FALSE
)

# 12. Final verification

expected_figures <- file.path(
  figure_dir,
  c(
    paste0(figure_stems, ".png"),
    paste0(figure_stems, ".svg")
  )
)

print(data.frame(
  File = basename(expected_figures),
  Exists = file.exists(expected_figures),
  Size_bytes = file.info(expected_figures)$size
))

cat("\nTotal enrichment records:",
    nrow(enrichment), "\n")

cat("Significant records:",
    sum(enrichment$Significant), "\n")

cat("Primary significant records:",
    nrow(primary), "\n")

cat("All ten figures saved:",
    all(file.exists(expected_figures) &
          file.info(expected_figures)$size > 0),
    "\n")

cat("Functional enrichment analysis completed.\n")
