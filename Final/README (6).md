# Bioinformatics Portfolio

**Name:** Nicolas Galgano  
**Course:** BIOL 2406 — Computational Tools for Genome Analysis  
**Semester:** Fall 2026  

## About This Project
This folder contains the R Markdown file, input data, output files, written summary, interview transcript, and reflection for the final project's differential gene expression (DGE) analysis.

The dataset is a small RNA-seq experiment provided on the Explorer cluster at `/courses/BIOL2406.202710/Broad_Inst_dataset/`. It has seven *Drosophila melanogaster* samples (gene IDs are FlyBase `FBgn` IDs): four untreated and three treated. The libraries are a mix of single-read and paired-end sequencing. The analysis compares treated with untreated samples.

The workflow is a single R Markdown document. It reads the counts and sample tables, filters out genes with low counts, builds a DESeq2 object, makes a PCA plot, runs the DGE test, assigns gene symbols, and makes a heatmap of the top 50 genes.

This README gives an overview of the submitted files, describes what each one is for, and explains how to run the analysis.

## Repository Organization
- README.md — This file
- DGE_analysis_summary.md — Written summary of the approach, key findings, decisions, and limitations
- transcript.md — Complete transcript of the analysis interview, including the final assessment
- reflection.md — Answers to the post-interview reflection questions
- broad_DGE_final.Rmd — R Markdown file containing the full DGE analysis
- BI_gene_counts.tsv — Input: raw read counts per gene (rows) for each sample (columns)
- BI_sample_info.csv — Input: sample sheet (condition, library type, lanes, read totals)
- PCA_plot_final.png — Output: PCA of VST-transformed counts, colored by condition and library type
- BI_heatmap.png — Output: Z-score heatmap of the top 50 genes by adjusted p-value
- BI_sigs_df.csv — Output: all significant genes (padj < 0.05) with fold changes, p-values, and gene symbols

## Samples
| Sample | Condition | Library type |
|--------|-----------|--------------|
| untreated1 | untreated | single-read |
| untreated2 | untreated | single-read |
| untreated3 | untreated | paired-end |
| untreated4 | untreated | paired-end |
| treated1 | treated | single-read |
| treated2 | treated | paired-end |
| treated3 | treated | paired-end |

## Workflow and Order of Use
1. Put `BI_gene_counts.tsv` and `BI_sample_info.csv` in a folder named `Broad_Inst_dataset/` next to the Rmd file, or edit the read-in paths to point at the course directory.
2. Install the required packages once (see the install chunk in the Rmd file).
3. Knit `broad_DGE_final.Rmd` in RStudio. This writes `PCA_plot_final.png`, `BI_heatmap.png`, and `BI_sigs_df.csv`.

## Analysis Details
- Genes with 50 or fewer total reads across all samples were removed before analysis.
- Sample names in the sample sheet (e.g. `treated1fb`) were edited to match the count columns (e.g. `treated1`), and the rows were reordered to match the count table.
- DESeq2 design: `~ type + condition`, with "untreated" set as the reference level. This adjusts the treatment comparison for library type (single-read vs paired-end), and log2 fold changes are treated relative to untreated.
- The PCA used the variance-stabilizing transformation (`vst`, `blind = FALSE`).
- Genes were considered significant at an adjusted p-value (padj) below 0.05.
- FlyBase gene IDs were converted to gene symbols with org.Dm.eg.db. Genes without a symbol keep their FlyBase ID.
- The heatmap shows z-scores of the DESeq2 normalized counts for the top 50 genes ranked by adjusted p-value.

## Programs and Versions
- R: 4.5.2
- Bioconductor: 3.22
- DESeq2: [FILL IN]
- ComplexHeatmap: 2.26.1
- AnnotationDbi: [FILL IN]
- org.Dm.eg.db: [FILL IN]
- readr: [FILL IN]
- ggplot2: [FILL IN]

## Additional Notes
- Packages were installed to a personal library (`~/R/library`) on Explorer because the system library is not writable and some of its packages were outdated.
- A fuller explanation of results and analysis decisions is in `DGE_analysis_summary.md`.
- The interview about this analysis is in `transcript.md`, and my reflection on it is in `reflection.md`.
