# Data

## Raw inputs (`data/raw/`, not tracked)

```
data/raw/
  SCP1366/
    sc_rna_data.mtx
    sc_rna_counts_genes.tsv
    sc_rna_counts_barcodes.tsv
    scEmbryo_cell_metadata.csv
  ivh_e15_rbc_saline_featurecounts.txt
  sorted_macrophages_featurecounts.txt
```

**SCP1366** files are the embryonic ChP scRNA-seq from Dani et al. 2021. Download them from the Broad Single Cell Portal (study SCP1366). `scEmbryo_cell_metadata.csv` is the portal's cell metadata file saved as CSV.

**`ivh_e15_rbc_saline_featurecounts.txt`** is the featureCounts output for the 7 RBC vs. saline libraries (RBC1–3, Saline1–4). The reads were UMI-deduplicated before counting. The columns follow the featureCounts layout: `Geneid, Chr, Start, End, Strand, Length`, then one column per BAM.

**`sorted_macrophages_featurecounts.txt`** is the featureCounts output for the sorted epiplexus and stromal macrophage libraries (MLS0036–MLS0049, Lexogen 3' mRNA-seq, STAR alignment). Only the P7 samples are used, and MLS0043 is excluded.

## Tracked files

- `metadata/ivh_e15_samples.csv`: sample sheet for the RBC vs. saline bulk RNA-seq.
- `metadata/sorted_macrophages_samples.csv`: sample sheet for the sorted macrophage libraries.
- `enrichr/Enrichr-KG_*.csv`: Enrichr-KG results for the Cd163, Spic, Gpnmb+Spp1+Cd9 and Nusap+Ki67 marker genes (GO Biological Process 2021, MGI Mammalian Phenotype Level 4 2021, KEGG 2021 Human).

## Processed (`data/processed/`, not tracked)

These files are written by the Rmds and read by later steps:

| File | Written by | Used by |
|---|---|---|
| `scp1366_chp_filtered.rds` | 01 | 03 |
| `macrophages_states.rds`, `macrophage_states.csv` | 01 | none |
| `cellchat_support_macrophages.rds` | 01 | none |
| `ivh_counts_filtered.rds`, `ivh_dds.rds` | 02 | 03 |
| `sorted_P7_dds.rds` | 04 | none |
