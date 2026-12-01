# Bioinformatics Portfolio

**Name:** Nicolas Galgano  
**Course:** BIOL 2406 — Computational Tools for Genome Analysis  
**Semester:** Fall 2026  

## About This Portfolio
This section of my bioinformatics portfolio contains the scripts, R Markdown files, and output files for the Differential Gene Expression (DGE) assignment.

The assignment used the "airway" RNA-seq dataset from the GEO database (GSE52778), in which airway smooth muscle cells from four cell lines were left untreated or treated with dexamethasone or albuterol. The workflow starts with downloading the sequencing reads and ends with lists of differentially expressed genes. Two analyses were run:
- **Dexamethasone:** untreated control vs dexamethasone-treated cells, one pair from each of the four cell lines
- **Albuterol:** untreated control vs albuterol-treated cells, one pair from each of the four cell lines

The workflow has two parts:
1. **HPC (Explorer) batch scripts:** download the reads, assess read quality, index the human genome, align the reads, and generate a counts table. The scripts were run once for all twelve samples (four controls, four dexamethasone, four albuterol).
2. **R Markdown (RStudio):** build a DESeq2 object, make a PCA plot, run the DGE analysis, adjust p-values, assign gene symbols, and make a heatmap of the top 50 hits. The same document was run twice, once for each analysis.

This README provides an overview of the submitted files, describes their purposes and locations, and documents the order in which they were run.

## Repository Organization
- 01_download.sh — Downloads the reads from GEO (prefetch, then fasterq-dump)
- 02_fastqc.sh — Quality control reports on the fastq files
- 03_index.sh — Builds the STAR index of the human genome
- 04_align.sh — Aligns the paired reads to the genome with STAR
- 05_featurecounts.sh — Generates the counts table from the BAM files
- counts_Dex.Rmd — DGE analysis: untreated vs dexamethasone
- counts_Alb.Rmd — DGE analysis: untreated vs albuterol

## Samples
| Cell line | Untreated | Dexamethasone | Albuterol |
|-----------|-----------|---------------|-----------|
| N61311    | SRR1039508 | SRR1039509 | SRR1039510 |
| N052611   | SRR1039512 | SRR1039513 | SRR1039514 |
| N080611   | SRR1039516 | SRR1039517 | SRR1039518 |
| N061011   | SRR1039520 | SRR1039521 | SRR1039522 |

## Submitted files and Locations
Scripts and R Markdown files
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/04_DGE/README.md — Describes the purpose, contents, program versions, and notes for this submission.
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/04_DGE/01_download.sh — Reads the accession list, prefetches each record, and converts each to paired fastq files.
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/04_DGE/02_fastqc.sh — Runs FastQC on the fastq files.
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/04_DGE/03_index.sh — Indexes the GRCh38 genome with the Ensembl release 115 annotation.
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/04_DGE/04_align.sh — Aligns each read pair and writes sorted BAM files.
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/04_DGE/05_featurecounts.sh — Counts read pairs per gene across all BAM files.
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/04_DGE/counts_Dex.Rmd — DESeq2 analysis for the dexamethasone experiment.
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/04_DGE/counts_Alb.Rmd — DESeq2 analysis for the albuterol experiment.

Input files
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/04_DGE/accessions.txt — List of the twelve SRR accession numbers, one per line.
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/04_DGE/Homo_sapiens.GRCh38.dna_sm.primary_assembly.fa — Human genome sequence (FASTA).
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/04_DGE/Homo_sapiens.GRCh38.115.gtf — Human genome annotation (GTF).

Output files
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/04_DGE/fastqc/ — FastQC reports.
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/04_DGE/GenomeDir/ — STAR genome index.
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/04_DGE/aligned_output/ — Sorted BAM files and STAR logs for each sample.
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/04_DGE/counts.txt — featureCounts table for all twelve samples.
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/04_DGE/counts.txt.summary — featureCounts assignment summary.
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/04_DGE/PCA_Dexamethasone.png — PCA plot, dexamethasone analysis.
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/04_DGE/PCA_Albutrol.png — PCA plot, albuterol analysis.
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/04_DGE/heatmap_top50_Dexamethasone.png — Heatmap of the top 50 genes (gene symbols), dexamethasone analysis.
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/04_DGE/heatmap_top50_Albutrol.png — Heatmap of the top 50 genes (gene symbols), albuterol analysis.

Job logs and intermediate files
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/04_DGE/output_*.txt and error_*.txt — SLURM output and error logs from the download, indexing, and alignment jobs.
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/04_DGE/featureCounts_12298575.log and .err — SLURM output and error logs from the featureCounts job.
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/04_DGE/logs/ — Additional job logs.
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/04_DGE/fastq_files/ — Paired fastq files for each sample.
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/04_DGE/SRR10395xx/ — SRA records created by prefetch (one directory per accession).

## Workflow and Order of Use
1. `sbatch 01_download.sh` — download the reads (requires accessions.txt)
2. `sbatch 02_fastqc.sh` — check read quality
3. `sbatch 03_index.sh` — index the genome (requires the unzipped FASTA and GTF files)
4. `sbatch 04_align.sh` — align the reads (requires the index in GenomeDir)
5. `sbatch 05_featurecounts.sh` — generate counts.txt
6. Knit `counts_Dex.Rmd` and `counts_Alb.Rmd` in RStudio (requires counts.txt in the same folder)

## Analysis Details
- Reads were paired-end and were counted as read pairs (`featureCounts -p --countReadPairs`).
- In each R Markdown file, the columns of counts.txt for the other drug are removed, leaving the four untreated samples and the four samples for that drug.
- DESeq2 design: `~ cell + dex`, with "untrt" set as the reference level, so log2 fold changes are treated relative to untreated and the comparison is paired within each cell line.
- Genes were considered significant at an adjusted p-value (padj) below 0.05.
- Ensembl gene IDs were converted to gene symbols with org.Hs.eg.db, and the heatmaps show gene symbols.
- The heatmaps display z-scores of the DESeq2 normalized counts for the top 50 genes ranked by adjusted p-value.

## Programs and Versions
- Local MacBook Bash: GNU bash 3.2.57(1)
- Explorer HPC Bash: GNU bash 5.1.8(1)
- FastQC: 0.12.1
- STAR: 2.7.11b
- SRA Toolkit (fasterq-dump): 3.2.0
- featureCounts (Subread): [FILL IN]
- R: 4.5.2
- Bioconductor: 3.22
- DESeq2: [FILL IN]
- ComplexHeatmap: 2.26.1
- Git: 2.47.3

## Additional Notes
- The two R Markdown files are identical except for the lines that select and rename the columns of counts.txt for each experiment and the analysis name used in the output file names.
- Sequence files (reads, genome FASTA, GTF, STAR index, SRA records, and BAM files) are present in the Explorer directory but are not pushed to GitHub.
- Albuterol is spelled "Albutrol" in the PCA and heatmap file names.
