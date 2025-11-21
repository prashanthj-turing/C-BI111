# --- Load required Bioconductor manager ---
if (!requireNamespace("BiocManager", quietly = TRUE)) {
  install.packages("BiocManager", quiet = TRUE)
}

solution <- function(input_file) {

  # --- Load and install required packages ---
  needed_pkgs <- c("clusterProfiler", "org.Sc.sgd.db", "dplyr")
  for (pkg in needed_pkgs) {
    if (!requireNamespace(pkg, quietly = TRUE)) {
      if (pkg %in% c("clusterProfiler", "org.Sc.sgd.db")) {
        BiocManager::install(pkg, ask = FALSE, update = FALSE)
      } else {
        install.packages(pkg, quiet = TRUE)
      }
    }
  }

  # --- Load libraries ---
  suppressPackageStartupMessages({
    library(clusterProfiler)
    library(org.Sc.sgd.db)
    library(dplyr)
  })

  # --- Check input file ---
  if (!file.exists(input_file)) return(paste("Error: File not found -", input_file))


  # --- Load gene list ---
  DE_data <- tryCatch({
    read.csv(input_file)
  }, error = function(e) return(NULL))
  if (is.null(DE_data) || !"ORF" %in% colnames(DE_data)) {
    return("Error: Could not load ORFs from the input file.")
  }

  DE_genes <- unique(DE_data$ORF)
  cat("Loaded ORFs:\n")
  print(DE_genes)

  # --- Check KEGG recognition ---
  recognized <- tryCatch({
    bitr_kegg(DE_genes, fromType = "kegg", toType = "Path", organism = "sce")
  }, error = function(e) return(NULL))
  if (is.null(recognized)) {
    return("Error: Failed to map KEGG IDs using `bitr_kegg`.")
  }

  cat("Genes recognized by KEGG (preview):\n")
  print(head(recognized))

  # --- Run KEGG enrichment ---
  kegg_results <- tryCatch({
    enrichKEGG(gene = DE_genes, organism = "sce", keyType = "kegg", pvalueCutoff = 0.1)
  }, error = function(e) {
    message("Error in enrichKEGG: ", e$message)
    return(NULL)
  })

  if (is.null(kegg_results) || nrow(as.data.frame(kegg_results)) == 0) {
    return("KEGG enrichment returned no results. No plots or tables generated.")
  }

  # --- Format and save results ---
  result_df <- as.data.frame(kegg_results)

  cat("Enrichment Results Preview:\n")
  print(head(result_df[, c("ID", "Description", "GeneRatio", "pvalue", "p.adjust")], 10))

  # --- Return summary ---
  return(list(
    Recognized_Genes = nrow(recognized),
    Enriched_Pathways = nrow(result_df)
  ))
}