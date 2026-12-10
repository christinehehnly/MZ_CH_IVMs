# Intraventricular and choroid plexus macrophages: sequencing analyses

Code for the sequencing analyses in Zawadski et al. It covers four datasets:

1. **Embryonic ChP scRNA-seq (re-analysis).** Macrophages from Dani et al. 2021 (Single Cell Portal SCP1366) are re-clustered into four states. Each state is compared with published brain and peritoneal macrophage signatures, and CellChat is used to look at signals from support cells to macrophages.
2. **Bulk RNA-seq of lateral ventricle ChP after intraventricular RBC injection.** RBC vs. saline, injected at E14.5 and collected 24 h later.
3. **Deconvolution of the bulk RNA-seq.** MuSiC estimates cell-type proportions in (2) using (1) as the reference, and the RBC-induced DEGs are projected onto the single-cell data.
4. **Bulk RNA-seq of sorted P7 ChP macrophages.** Epiplexus vs. stromal, sorted using intraventricular and intravascular dextran labels.

## Layout

```
analysis/
  01_scRNA_macrophage_states.Rmd          # dataset 1
  02_IVH_bulk_RNAseq.Rmd                  # dataset 2
  03_IVH_deconvolution.Rmd                # dataset 3 (needs outputs of 01 and 02)
  04_sorted_macrophages_bulk_RNAseq.Rmd   # dataset 4
R/
  paths.R        # input/output locations
  plot_theme.R   # shared colours and save helpers
  gene_sets.R    # reference gene sets
data/
  metadata/      # bulk RNA-seq sample sheets
  enrichr/       # Enrichr-KG results for the macrophage states (Fig. 2f)
  raw/           # raw inputs, not tracked (see data/README.md)
  processed/     # intermediate objects written by the Rmds, not tracked
results/         # figures and tables, one folder per Rmd
```

## Running

1. Install packages: `Rscript install.R`.
2. Put the raw inputs in `data/raw/` as described in `data/README.md`. If they live somewhere else, set their paths in `R/config_local.R`.
3. Knit the Rmds in order:

```r
for (f in c("01_scRNA_macrophage_states", "02_IVH_bulk_RNAseq",
            "03_IVH_deconvolution", "04_sorted_macrophages_bulk_RNAseq")) {
  rmarkdown::render(here::here("analysis", paste0(f, ".Rmd")))
}
```

Each figure panel is saved as PDF and PNG.

## Figure map

| Figure | Analysis | Output (in `results/`) |
|---|---|---|
| 2d | 04 | `04_sorted_bulk/Fig2/Heatmap_epiplexus_stromal_markers` |
| 2e | 01 | `01_scRNA/Fig2/UMAP_macrophage_states` |
| 2f | 01 | `01_scRNA/Fig2/Enrichr_terms_by_state` |
| 2j | 01 | `01_scRNA/Fig2/CellChat_support_to_macrophage_pathways` |
| 2k | 01 | `01_scRNA/Fig2/CellChat_signaling_role` |
| 3b | 02 | `02_IVH_bulk/Volcano_RBC_vs_Saline` |
| 3c | 03 | `03_IVH_deconvolution/PCA_RBC_up_genes` |
| 3d | 02 | `02_IVH_bulk/GO_GSEA_dotplot` |
| 3e | 02 | `02_IVH_bulk/Heatmap_genes_of_interest` |
| 3f | 03 | `03_IVH_deconvolution/Celltype_proportions` |
| 3g | 03 | `03_IVH_deconvolution/Immune_celltype_proportions` |
| 3h | 03 | `03_IVH_deconvolution/GO_RBC_up_macrophage_signature` |
| 5a | 04 | `04_sorted_bulk/Fig5/Module_scores_BAM_Microglia_YAM` |
| 5b | 01 | `01_scRNA/Fig5/UMAP_states_BAM_Microglia_YAM_ATM` |
| S2e–h | 01 | `01_scRNA/FigS2/` `ElbowPlot`, `JackStraw`, `Heatmap_top_cluster_markers`, `Macrophage_state_percentages` |
| S2 (Du / Van Hove) | 01, 04 | `01_scRNA/FigS2/Du_VanHove_dotplot`, `04_sorted_bulk/FigS2/Heatmap_Du_VanHove_genes` |
| S2 (sorted bulk) | 04 | `04_sorted_bulk/FigS2/` `PCA`, `Heatmap_top50_DEGs`, `Reactome_GSEA` |
| S3a–c | 02 | `02_IVH_bulk/` `QC_library_size`, `QC_size_factors`, `MA_plot` |
| S3d | 03 | `03_IVH_deconvolution/PCA_RBC_down_genes` |
| S5a | 01 | `01_scRNA/FigS5/` `UMAP_states`, `UMAP_Hammond_Silvin_modules` |
| S5b | 01 | `01_scRNA/FigS5/Module_score_boxplots` |
| S5c | 01 | `01_scRNA/FigS5/` `UMAP_LPM_SPM_Monocyte`, `LPM_SPM_Monocyte_boxplots` |
| S5d | 01 | `01_scRNA/FigS5/Signature_dotplot` |

Fig. 2f plots term tables exported from Enrichr-KG (https://maayanlab.cloud/enrichr-kg) after submitting each state's marker genes (`01_scRNA/FigS2/macrophage_cluster_markers.csv`). The exported tables are in `data/enrichr/`.

## Data availability

- scRNA-seq: Dani et al. 2021, *Cell*. Single Cell Portal accession SCP1366.
- Bulk RNA-seq (RBC vs. saline, and sorted P7 macrophages): GEO accession to be added.
