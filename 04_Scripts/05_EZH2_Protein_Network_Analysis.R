# ==========================================================
# Project: EZH2 in Breast Cancer
# Analysis: Protein Association Network
# Source: STRING
# Organism: Homo sapiens
# Data access date: 2026-12-15
# Minimum confidence threshold: 0.700
# ==========================================================

# 1. Define project directories
# Run from the project root directory.

raw_dir <- "02_Raw_Data/03_STRING"
results_dir <- "06_Results/05_Protein_Network"
figure_dir <- "05_Figures/05_Protein_Network"

dir.create(results_dir, recursive = TRUE,
           showWarnings = FALSE)

dir.create(figure_dir, recursive = TRUE,
           showWarnings = FALSE)

# 2. Import original STRING data

interactions <- read.delim(
  file.path(raw_dir,
            "01_EZH2_Network_Interactions.tsv"),
  check.names = FALSE,
  comment.char = "",
  stringsAsFactors = FALSE
)

string_degrees <- read.delim(
  file.path(raw_dir,
            "02_EZH2_Node_Degrees.tsv"),
  check.names = FALSE,
  comment.char = "",
  stringsAsFactors = FALSE
)

# 3. Quality control

stopifnot(
  all(c("#node1", "node2", "combined_score")
      %in% colnames(interactions)),
  all(c("#node", "node_degree")
      %in% colnames(string_degrees))
)

node1 <- interactions[["#node1"]]
node2 <- interactions[["node2"]]
scores <- interactions$combined_score

proteins <- sort(unique(c(node1, node2)))

edge_keys <- paste(
  pmin(node1, node2),
  pmax(node1, node2),
  sep = "|"
)

stopifnot(
  !anyNA(node1),
  !anyNA(node2),
  !anyNA(scores),
  !anyDuplicated(edge_keys),
  !any(node1 == node2),
  all(scores >= 0.700 & scores <= 1),
  "EZH2" %in% proteins
)

n_nodes <- length(proteins)
n_edges <- nrow(interactions)

stopifnot(n_nodes == 11, n_edges == 42)

# 4. Construct adjacency matrix

adj_matrix <- matrix(
  0,
  nrow = n_nodes,
  ncol = n_nodes,
  dimnames = list(proteins, proteins)
)

for (i in seq_len(n_edges)) {
  adj_matrix[node1[i], node2[i]] <- 1
  adj_matrix[node2[i], node1[i]] <- 1
}

# 5. Calculate degree centrality

degree <- rowSums(adj_matrix)

stopifnot(
  isSymmetric(adj_matrix),
  all(diag(adj_matrix) == 0),
  sum(degree) == 2 * n_edges
)

degree_results <- data.frame(
  Protein = names(degree),
  Degree = as.numeric(degree)
)

degree_results$Degree_Centrality <-
  degree_results$Degree / (n_nodes - 1)

degree_results$Rank <- rank(
  -degree_results$Degree,
  ties.method = "min"
)

degree_results <- degree_results[
  order(degree_results$Rank,
        degree_results$Protein),
]

rownames(degree_results) <- NULL

# 6. Calculate local clustering coefficients

clustering <- sapply(proteins, function(protein) {
  
  neighbors <- names(
    which(adj_matrix[protein, ] == 1)
  )
  
  k <- length(neighbors)
  
  if (k < 2) {
    return(0)
  }
  
  neighbor_matrix <- adj_matrix[
    neighbors,
    neighbors,
    drop = FALSE
  ]
  
  observed_edges <- sum(neighbor_matrix) / 2
  possible_edges <- choose(k, 2)
  
  observed_edges / possible_edges
})

degree_results$Clustering_Coefficient <-
  clustering[degree_results$Protein]

# 7. Calculate network-level statistics

average_degree <- mean(degree)

network_density <-
  (2 * n_edges) / (n_nodes * (n_nodes - 1))

average_clustering <- mean(clustering)

network_statistics <- data.frame(
  
  Parameter = c(
    "Number of proteins",
    "Number of edges",
    "Average node degree",
    "Network density",
    "Average local clustering coefficient",
    "Minimum combined score",
    "Maximum combined score",
    "Mean combined score",
    "Expected edges reported by STRING",
    "PPI enrichment p-value reported by STRING"
  ),
  
  Value = c(
    n_nodes,
    n_edges,
    average_degree,
    network_density,
    average_clustering,
    min(scores),
    max(scores),
    mean(scores),
    12,
    7.9e-12
  ),
  
  Source = c(
    rep("Calculated in R from STRING export", 8),
    rep("STRING website", 2)
  )
)

# 8. Verify calculated protein degrees

reference_degrees <- data.frame(
  Protein = string_degrees[["#node"]],
  STRING_Degree = string_degrees$node_degree
)

calculated_degrees <- data.frame(
  Protein = degree_results$Protein,
  R_Degree = degree_results$Degree
)

stopifnot(
  !anyDuplicated(reference_degrees$Protein),
  !anyDuplicated(calculated_degrees$Protein)
)

validation <- merge(
  reference_degrees,
  calculated_degrees,
  by = "Protein",
  all = TRUE
)

validation$Difference <-
  validation$R_Degree -
  validation$STRING_Degree

validation$Match <-
  !is.na(validation$Difference) &
  validation$Difference == 0

validation <- validation[
  order(-validation$STRING_Degree,
        validation$Protein),
]

rownames(validation) <- NULL

stopifnot(
  nrow(validation) == n_nodes,
  all(validation$Match)
)

# 9. Export results

write.csv(
  degree_results,
  file.path(results_dir,
            "01_EZH2_Protein_Centrality.csv"),
  row.names = FALSE
)

write.csv(
  adj_matrix,
  file.path(results_dir,
            "02_EZH2_Adjacency_Matrix.csv")
)

write.csv(
  network_statistics,
  file.path(results_dir,
            "03_EZH2_Network_Statistics.csv"),
  row.names = FALSE
)

write.csv(
  validation,
  file.path(results_dir,
            "04_EZH2_Node_Degree_Validation.csv"),
  row.names = FALSE
)

# 10. Generate degree centrality figure

plot_data <- degree_results[
  order(degree_results$Degree,
        degree_results$Protein),
]

plot_colors <- ifelse(
  plot_data$Degree == max(plot_data$Degree),
  "#8064B5",
  "#719EB5"
)

draw_degree_plot <- function() {
  
  par(mar = c(5, 7, 5, 2), las = 1)
  
  positions <- barplot(
    plot_data$Degree,
    names.arg = plot_data$Protein,
    horiz = TRUE,
    col = plot_colors,
    border = NA,
    xlim = c(0, max(plot_data$Degree) + 1.5),
    xlab = "Number of connected proteins",
    main = "Protein Connectivity in the EZH2 Network",
    cex.names = 0.95
  )
  
  text(
    x = plot_data$Degree + 0.25,
    y = positions,
    labels = plot_data$Degree,
    cex = 0.9
  )
  
  mtext(
    paste0(
      "STRING network | ",
      n_nodes, " proteins | ",
      n_edges, " associations"
    ),
    side = 3,
    line = 0.5,
    cex = 0.8
  )
}

# Export high-resolution PNG

png(
  file.path(figure_dir,
            "14_EZH2_Protein_Degree_Centrality.png"),
  width = 2400,
  height = 1800,
  res = 300
)

draw_degree_plot()
dev.off()

# Export SVG vector graphic

svg(
  file.path(figure_dir,
            "14_EZH2_Protein_Degree_Centrality.svg"),
  width = 8,
  height = 6
)

draw_degree_plot()
dev.off()

# 11. Print final analysis summary

cat("\nEZH2 NETWORK ANALYSIS SUMMARY\n")
cat("--------------------------------\n")

cat("Proteins:", n_nodes, "\n")
cat("Associations:", n_edges, "\n")
cat("Average degree:", average_degree, "\n")
cat("Network density:", network_density, "\n")
cat("Average clustering:", average_clustering, "\n")
cat("Degree agreement:", mean(validation$Match) * 100,
    "%\n")

cat("Network analysis completed successfully.\n")