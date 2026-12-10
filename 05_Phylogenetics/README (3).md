# 05_Phylogenetics

This module covers building phylogenetic trees from protein sequences. Part 1 is a web- and HPC-based workflow (BLAST → Clustal Omega → PhyML → FigTree) on cytochrome c. Part 2 is an R-based workflow (ape / phangorn / ggtree) that compares distance-based and character-based trees for a set of fish sequences.

## Directory contents

| File | Description |
|------|-------------|
| `seqdump.txt` | Raw FASTA cytochrome c sequences downloaded from BLASTp (RefSeq accession headers) |
| `seqdump_common_names.txt` | Copy of `seqdump.txt` with headers renamed to short common names (≤10 letters) |
| `clustalo-...-p1m.aln-phylip` | Clustal Omega multiple sequence alignment in PHYLIP format (PhyML input) |
| `clustalo-...-p1m.aln-phylip_phyml_tree.txt` | PhyML maximum-likelihood tree with bootstrap support (Newick format) |
| `clustalo-...-p1m.aln-phylip_phyml_stats.txt` | PhyML run statistics (model parameters, log-likelihood) |
| `clustalo-...-p1m.aln-phylip_phyml_boot_trees.txt` | The 100 bootstrap replicate trees |
| `clustalo-...-p1m.aln-phylip_phyml_boot_stats.txt` | Statistics for each bootstrap replicate |
| `cyto_c_alignment.png` | Screenshot of the coloured Clustal Omega alignment |
| `FigTree_phyml_tree.png` | ML tree rendered in FigTree (linear layout, scale bar, bootstrap node labels) |
| `Cyto_c_QA.txt` | Written answers to the Part 1 assignment questions |
| `fish_align.fasta` | Pre-aligned amino acid sequences from fish species (Part 2 input) |
| `RV_seqs_in_fish.Rmd` | R Markdown workflow for NJ and ML tree building, model selection and bootstrapping |
| `fish_tree.png` | Final ggtree plot of the ML fish tree with bootstrap support and scale bar |

## Software

- NCBI BLASTp (RefSeq Proteins database)
- Clustal Omega (web, PHYLIP output)
- PhyML (shared conda environment on the Explorer HPC)
- FigTree v1.4.4
- R version 4.5.2 (2025-10-31) with `ape`, `phangorn`, `seqinr`, `ggtree`, `ggplot2`

---

## Part 1: Cytochrome c (homologs → MSA → ML tree)

### Workflow

1. **Homolog search:** Ran BLASTp with human cytochrome c (`NP_061820.1`) as the query against RefSeq Proteins. Human was excluded and the search was restricted to 14 species: rhesus macaque, dog, horse, donkey, pig, rabbit, kangaroo, pigeon, duck, chicken, penguin, turtle, snake and yeast. The kangaroo sequence was supplied directly. One hit per species was downloaded as FASTA.
2. **Renaming:** Replaced the accession headers with short common names so the alignment and tree are readable.
3. **Alignment:** Aligned all 15 sequences with Clustal Omega (protein, PHYLIP output). The alignment is 110 positions long.
4. **ML tree:** Ran PhyML on the HPC:
   ```bash
   phyml -i <alignment.aln-phylip> -d aa -m LG -b 100
   ```
   `-d aa` = amino acid data, `-m LG` = LG substitution model, `-b 100` = 100 bootstrap replicates.
5. **Visualization:** Opened `*_phyml_tree.txt` in FigTree and exported the tree with a linear layout, scale bar, bootstrap node labels and common-name tip labels.

### What I did

- **Data:** Cytochrome c protein sequences from 15 species spanning mammals, birds, reptiles and yeast. Cytochrome c is a small, highly conserved protein in the mitochondrial electron transport chain and one of the first proteins used to infer evolutionary relationships (1960s).
- **Analyses:** I retrieved homologs with BLASTp, built a multiple sequence alignment with Clustal Omega, and inferred a maximum-likelihood tree (a character-based method) under the LG model with 100 bootstraps in PhyML. I then visualized and interpreted the tree in FigTree.
- **Outcome:** Substitutions were concentrated at the N- and C-termini and a few scattered sites, while the central heme-binding regions were nearly identical across all species. The closest pairs (human/rhesus, horse/donkey, chicken/penguin) differed at about one position, and yeast was the most divergent. The tree recovered the broad mammal and bird + turtle groupings. However, yeast, which should be the outgroup, was placed on a long branch inside the bird/turtle clade, snake grouped with the primates, and bootstrap support was moderate to weak throughout (about 0.65–0.74).
- **Significance:** The strong conservation of the protein core reflects purifying selection on cytochrome c's essential function. That same conservation leaves few informative sites, so a single short protein can recover broad groupings but not reliably resolve deep or fine-scale relationships. It also shows why rooting on an outgroup and checking bootstrap support matter when interpreting a tree.

---

## Part 2: Fish sequences (NJ vs. ML in R)

### Workflow (`RV_seqs_in_fish.Rmd`)

1. **Read and explore:** Loaded `fish_align.fasta` as amino acid data with `ape::read.FASTA()`, checked the number of sequences, names and lengths, and converted the alignment to `phyDat` format.
2. **Distance-based tree:** Computed an ML distance matrix with `dist.ml()` and built a neighbor-joining tree with `NJ()`. I checked whether the tree was rooted and plotted it unrooted and then midpoint-rooted.
3. **ML tree and model selection:** Starting from the NJ tree, I optimized ML trees with `optim.pml()` under the JTT, WAG and LG models and compared them by AIC. JTT gave the best fit and was used going forward.
4. **Comparison:** Plotted the midpoint-rooted NJ and ML (JTT) trees side by side.
5. **Bootstrapping:** Ran 100 bootstrap replicates with `bootstrap.pml()`, plotted support values with `plotBS()`, and counted the nodes with support ≥ 0.70 and < 0.70.
6. **Final figure:** Rendered the bootstrapped ML tree with `ggtree` (tip labels, node support labels, scale bar) and saved it as `fish_tree.png`.

### What I did

- **Data:** A pre-aligned set of amino acid sequences from 20 fish species, including killifish/livebearers (e.g., *Xiphophorus*, *Poecilia*, *Nothobranchius*), pufferfish (*Takifugu*, *Tetraodon*), stickleback, wrasses and pipefish/seahorse relatives.
- **Analyses:** I built a distance-based neighbor-joining tree and a character-based maximum-likelihood tree, used AIC to choose among three amino acid substitution models (JTT, WAG, LG), assessed node support with 100 bootstrap replicates, and produced a publication-style tree with ggtree.
- **Outcome:** JTT was the best-fitting model. The NJ and ML trees recovered the same clades and differed only in how they were drawn (rotation and root placement) and in their branch lengths. Bootstrap support identified which groupings are well supported (≥ 0.70) and which are uncertain.
- **Significance:** Getting the same topology from two different methods (distance vs. character-based) increases confidence in the inferred relationships. Formal model selection and bootstrapping make the tree defensible rather than a single unsupported estimate. Building the whole analysis in R makes it fully reproducible.

### Note on installing `ggtree` on the HPC

The system R library on Explorer is read-only, so packages were installed to a personal library (`~/R/library`, set via `R_LIBS_USER` in `~/.Renviron`). I used `BiocManager::install(..., update = FALSE)` to avoid updating system packages, and installed newer copies of outdated dependencies (e.g., `rlang`, `S7`) into the personal library.
