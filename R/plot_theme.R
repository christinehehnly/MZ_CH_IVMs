# Colours and plotting helpers shared across the analyses.

library(ggplot2)

state_levels <- c("Cd163", "Spic", "Gpnmb+Spp1+Cd9", "Nusap+Ki67")

state_cols <- c(
  "Cd163"          = "#d7301f",
  "Spic"           = "#a1dab4",
  "Gpnmb+Spp1+Cd9" = "#62e1e1",
  "Nusap+Ki67"     = "#8c96c6"
)

support_cols <- c(
  "epithelial cell"  = "#fdae61",
  "mesenchymal cell" = "#f781bf",
  "endothelial cell" = "#1c9099"
)

# Bulk RNA-seq groups: fluid-facing / control in cyan, tissue / RBC in red
condition_cols  <- c(Saline = "#62e1e1", RBC = "#d7301f")
population_cols <- c(Epiplexus = "#62e1e1", Stromal = "#d7301f")

# Cell types in the deconvolution reference
celltype_cols <- c(
  "B"                      = "#F8766D",
  "Basophil"               = "#D89000",
  "DC"                     = "#A3A500",
  "endothelial cell"       = "#39B600",
  "epithelial cell"        = "#00BA38",
  "Lymphocyte"             = "#00BF7D",
  "Macrophage"             = "#00BFC4",
  "Mast"                   = "#00B0F6",
  "mesenchymal cell"       = "#619CFF",
  "Monocyte"               = "#C77CFF",
  "neuron associated cell" = "#F564E3",
  "Neutrophil"             = "#FF61A6"
)

# Row z-score heatmaps (capped at +/- 2)
heat_cols   <- colorRampPalette(c("#0571b0", "#ffffcc", "#ca0020"))(101)
heat_breaks <- seq(-2, 2, length.out = 102)

# Enrichment dot plots (p.adjust, log scale)
padj_cols <- c("#b85c5c", "#8f6b8f", "#4f5fa8")

# Save a ggplot as both PDF and PNG
save_panel <- function(plot, folder, name, width = 6, height = 5, dpi = 600) {
  ggsave(file.path(folder, paste0(name, ".pdf")), plot,
         width = width, height = height, units = "in", useDingbats = FALSE, bg = "white")
  ggsave(file.path(folder, paste0(name, ".png")), plot,
         width = width, height = height, units = "in", dpi = dpi, bg = "white")
  invisible(plot)
}

# Save a pheatmap (or any grob) as PDF and PNG
save_grob <- function(grob, folder, name, width, height, dpi = 600) {
  pdf(file.path(folder, paste0(name, ".pdf")), width = width, height = height)
  grid::grid.newpage(); grid::grid.draw(grob)
  dev.off()
  png(file.path(folder, paste0(name, ".png")), width = width, height = height, units = "in", res = dpi)
  grid::grid.newpage(); grid::grid.draw(grob)
  dev.off()
  invisible(grob)
}

# Row z-score, capped at +/- 2 for display
row_z <- function(mat, cap = 2) {
  z <- t(scale(t(mat)))
  z[is.na(z)] <- 0
  pmin(pmax(z, -cap), cap)
}
