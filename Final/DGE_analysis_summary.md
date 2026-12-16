# Differential Gene Expression Analysis: Broad Institute RNA-seq Dataset

**Author:** Nicolas Galgano
**Analysis file:** `broad_DGE_final.Rmd`
**Data:** `/courses/BIOL2406.202710/Broad_Inst_dataset/` (`BI_gene_counts.tsv`, `BI_sample_info.csv`)

---

## 1. Dataset

| | |
|---|---|
| Samples | 7 (4 untreated, 3 treated) |
| Library types | 3 single-read, 4 paired-end |
| Sequencing depth | ~10.5M to ~35M reads per sample |
| Gene IDs | FlyBase (`FBgn...`), so the samples are *Drosophila melanogaster* |
| Genes in the raw count table | `14,599` |

The counts are raw integer read counts per gene, which is what DESeq2 expects.

## 2. Approach

1. **Load and format the data.** I read the count table and the sample sheet, moved `gene_id` into the row names, and turned the counts into a numeric matrix.
2. **Filter genes with low counts.** I kept genes with more than 50 reads summed across all samples (`14,599` → `8,320` genes).
3. **Build the sample table.** I matched the sample names to the count columns and set the condition and library type as factors.
4. **Model the data with DESeq2** using the design `~ type + condition`. DESeq2 normalizes for library size, estimates how variable each gene is, and fits a negative binomial model for each gene.
5. **Explore the samples.** I applied a variance-stabilizing transformation (VST) and ran PCA, colouring samples by condition and library type.
6. **Test for differential expression.** I compared treated to untreated, using Wald tests with Benjamini–Hochberg correction, and called genes significant at adjusted p < 0.05.
7. **Annotate and visualize.** I mapped the FlyBase IDs to gene symbols and drew a Z-score heatmap of the 50 genes with the lowest adjusted p-values.

## 3. Key Findings

- **PCA:** PC1 (58% of variance) cleanly separates treated from untreated samples, so treatment is the largest source of variation. PC2 (29%) separates single-read from paired-end libraries within each condition. That shows library type has a real, sizeable technical effect and supports including it in the design. There are no outliers: replicates sit close together, and the one single-read treated sample (treated1) is pulled apart from the paired-end treated samples only along PC2.
- **Differential expression:** 1,095 of 8,320 tested genes (about 13%) are significant at padj < 0.05. At DESeq2's default cutoff of padj < 0.1, 630 genes are up-regulated, and 727 are down-regulated in treated samples, so the response is slightly skewed toward down-regulation. Independent filtering excluded 162 low-count genes (mean count < 8).
- **Top genes:** the most significant genes are *sesB* (log2FC −3.13), *SPARC* (−2.48), *Kal1* (−4.62, the largest fold change among the top hits), *Ant2* (+2.85), *Hml* (−2.20) and *CG3770* (−2.58). All have padj < 1e-85.
- **Heatmap:** the top 50 genes split the samples into two clusters that match treated vs. untreated exactly. The genes form two blocks: a larger group that is high in untreated and low in treated, and a smaller group with the opposite pattern. That matches the bias toward down-regulation. Within-group patterns are consistent, although treated1 shows the strongest up-regulation for several genes, possibly reflecting its library type and greater sequencing depth.

**Output files:** `PCA_plot_final.png`, `BI_heatmap.png`, `BI_sigs_df.csv` (all significant genes with fold changes, adjusted p-values and symbols).

## 4. Decisions and Rationale

| Decision | Why |
|---|---|
| **Included library type in the design** (`~ type + condition`) | Single-read and paired-end libraries can give systematically different counts, and the two types are not evenly split across conditions (treated: 1 single / 2 paired; untreated: 2 single / 2 paired). Adding `type` as a covariate stops that technical difference from being mistaken for a treatment effect. |
| **Filtered to > 50 total reads** | Genes with very low counts carry little information and inflate the multiple-testing burden. A threshold of 50 across 7 samples (~7 reads per sample) removes noise while keeping most genes with meaningful expression. DESeq2's independent filtering also removes low-count genes, so this is a conservative first pass. |
| **Untreated as the reference level** | Log2 fold changes then read as treated relative to untreated, so a positive value means the gene goes up with treatment. |
| **Used raw counts, with no manual normalization** | DESeq2 normalizes internally with size factors. That matters here because sequencing depth varies about threefold between samples. |
| **VST with `blind = FALSE` for PCA** | The VST makes variance roughly constant across expression levels, so highly expressed genes don't dominate the PCA. `blind = FALSE` uses the design when estimating dispersion, which is the recommended setting once the design is known. |
| **Significance cutoff of padj < 0.05** | A standard false discovery rate threshold. I applied no fold-change cutoff, so the gene list reflects statistical evidence only. |
| **Matched sample names** | Sample-sheet names carried an `fb` suffix and were in a different order from the count columns. I stripped the suffix, reordered the sample table, and checked the match explicitly (`all(...) == TRUE`). A mismatch would silently mislabel samples. |
| **Simplified library-type labels** | I changed `single-read` / `paired-end` to `single` / `paired` because DESeq2 warns about non-alphanumeric factor levels. |
| **Z-scored normalized counts in the heatmap** | Scaling each gene to mean 0 and SD 1 shows the relative pattern across samples rather than absolute expression, which would otherwise be dominated by a few highly expressed genes. |
| **Fell back to FlyBase IDs for unannotated genes** | Some IDs have no symbol in `org.Dm.eg.db`. Using the ID keeps every heatmap row labelled instead of showing `NA`. |


## 5. Limitations

- **Small sample size.** With 3 treated vs. 4 untreated samples, the analysis has limited power to detect modest fold changes.
- **Library type is only partly balanced.** The covariate adjusts for it, but it uses up degrees of freedom in an already small design.
- **No functional interpretation.** The biological meaning of the gene list is not assessed here.
