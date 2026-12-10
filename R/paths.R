# File locations used by all four analyses.
#
# Defaults assume the raw data sit under data/raw/ (see data/README.md).
# To point at copies elsewhere, create R/config_local.R (git-ignored) and
# override any of the variables below.

library(here)

scp1366_dir    <- here("data", "raw", "SCP1366")
scp1366_matrix <- file.path(scp1366_dir, "sc_rna_data.mtx")
scp1366_genes  <- file.path(scp1366_dir, "sc_rna_counts_genes.tsv")
scp1366_cells  <- file.path(scp1366_dir, "sc_rna_counts_barcodes.tsv")
scp1366_meta   <- file.path(scp1366_dir, "scEmbryo_cell_metadata.csv")

ivh_counts_file    <- here("data", "raw", "ivh_e15_rbc_saline_featurecounts.txt")
sorted_counts_file <- here("data", "raw", "sorted_macrophages_featurecounts.txt")

ivh_sample_file    <- here("data", "metadata", "ivh_e15_samples.csv")
sorted_sample_file <- here("data", "metadata", "sorted_macrophages_samples.csv")
enrichr_dir        <- here("data", "enrichr")

processed_dir <- here("data", "processed")
results_dir   <- here("results")

if (file.exists(here("R", "config_local.R"))) source(here("R", "config_local.R"))

dir.create(processed_dir, recursive = TRUE, showWarnings = FALSE)

make_out_dir <- function(...) {
  d <- file.path(results_dir, ...)
  dir.create(d, recursive = TRUE, showWarnings = FALSE)
  d
}
