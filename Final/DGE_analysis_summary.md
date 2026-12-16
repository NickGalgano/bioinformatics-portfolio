# Differential Gene Expression Analysis: Broad Institute RNA-seq Dataset

**Author:** Nicolas Galgano
**Analysis file:** `broad_DGE_final.Rmd`
**Data:** `/courses/BIOL2406.202710/Broad_Inst_dataset/` (`BI_gene_counts.tsv`, `BI_sample_info.csv`)

> Values in `[brackets]` come from the knitted output and should be filled in from your own results.

---

## 1. Dataset

| | |
|---|---|
| Samples | 7 (4 untreated, 3 treated) |
| Library types | 3 single-read, 4 paired-end |
| Sequencing depth | ~10.5M to ~35M reads per sample |
| Gene IDs | FlyBase (`FBgn...`), so the samples are *Drosophila melanogaster* |
| Genes in the raw count table | `[N]` |

The counts are raw integer read counts per gene, which is the input DESeq2 expects.

## 2. Approach

1. **Load and format the data.** I read the count table and the sample sheet, moved `gene_id` into the row names, and turned the counts into a numeric matrix.
2. **Filter genes with low counts.** I kept genes with more than 50 reads summed across all samples (`[N]` → `[N]` genes).
3. **Build the sample table.** I matched the sample names to the count columns and set the condition and library type as factors.
4. **Model the data with DESeq2** using the design `~ type + condition`. DESeq2 normalizes for library size, estimates how variable each gene is, and fits a negative binomial model for each gene.
5. **Explore the samples.** I applied a variance-stabilizing transformation (VST) and ran PCA, colouring samples by condition and library type.
6. **Test for differential expression.** I compared treated to untreated, using Wald tests with Benjamini–Hochberg correction, and called genes significant at adjusted p < 0.05.
7. **Annotate and visualize.** I mapped the FlyBase IDs to gene symbols and drew a Z-score heatmap of the 50 genes with the lowest adjusted p-values.

## 3. Key Findings

- **PCA:** PC1 explains `[X]%` of the variance and PC2 explains `[X]%`. Samples separate by `[condition / library type / both]` along `[PC1 / PC2]`. `[Briefly describe any outlier, or say there were none.]`
- **Differential expression:** `[N]` genes are significant at padj < 0.05. Of these, `[N]` are up-regulated and `[N]` are down-regulated in treated samples (see `summary(res)`).
- **Top genes:** the most significant genes include `[gene symbols]`. `[Note any gene with a very large fold change, e.g. a strongly down-regulated gene that could be the treatment target.]`
- **Heatmap:** the top 50 genes cluster the samples by `[condition]`, with a consistent expression pattern within each group.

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
| **Installed packages to a personal library** | The cluster's system library isn't writable and some of its packages were outdated, so I installed current versions to `~/R/library`. |

## 5. Limitations

- **Small sample size.** With 3 treated vs. 4 untreated samples, the analysis has limited power to detect modest fold changes.
- **Library type is only partly balanced.** The covariate adjusts for it, but it uses up degrees of freedom in an already small design.
- **No functional interpretation.** I did not run pathway or GO enrichment, so the biological meaning of the gene list is not assessed here.
