# Packages used by the analyses. Run once.

cran <- c("here", "rmarkdown", "tidyverse", "ggrepel", "patchwork", "cowplot",
          "pheatmap", "RColorBrewer", "Matrix", "Seurat", "rstatix",
          "remotes", "BiocManager")
install.packages(setdiff(cran, rownames(installed.packages())))

bioc <- c("DESeq2", "SingleCellExperiment", "Biobase", "TOAST", "clusterProfiler",
          "enrichplot", "ReactomePA", "org.Mm.eg.db", "AnnotationDbi",
          "EnhancedVolcano", "rrvgo")
BiocManager::install(setdiff(bioc, rownames(installed.packages())), update = FALSE)

if (!requireNamespace("CellChat", quietly = TRUE)) remotes::install_github("jinworks/CellChat")
if (!requireNamespace("MuSiC", quietly = TRUE)) remotes::install_github("xuranw/MuSiC")
