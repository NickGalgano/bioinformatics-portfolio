# Bioinformatics Portfolio

**Name:** Nicolas Galgano  
**Course:** BIOL 2406 — Computational Tools for Genome Analysis  
**Semester:** Fall 2026  

## About This Portfolio
This section of my bioinformatics portfolio contains the sequence files, alignments, tree files, figures, and R Markdown file for the Phylogenetics assignment.

The assignment builds phylogenetic trees from protein sequences and has two parts:
1. **Cytochrome c (web tools + HPC):** collect cytochrome c homologs with BLASTp, align them with Clustal Omega, build a maximum-likelihood tree with PhyML on Explorer, and visualize the tree in FigTree.
2. **Fish sequences (R Markdown / RStudio):** build distance-based (neighbor-joining) and character-based (maximum-likelihood) trees from a fish protein alignment, compare substitution models, run bootstraps, and plot the final tree with ggtree.

This README provides an overview of the submitted files, describes their purposes and locations, documents the order in which they were used, and summarizes what was done in each part.

## Repository Organization
- seqdump.txt — Cytochrome c sequences downloaded from BLASTp
- seqdump_common_names.txt — Same sequences with headers renamed to common names
- clustalo-I20261203-181612-0745-32452844-p1m.aln-phylip — Clustal Omega alignment (PHYLIP)
- clustalo-...aln-phylip_phyml_* — PhyML output files (tree, stats, bootstrap trees, bootstrap stats)
- Cyto_c_QA.txt — Answers to the Part 1 questions
- cyto_c_alignment.png, FigTree_phyml_tree.png — Part 1 figures
- fish_align.fasta — Fish protein alignment (Part 2 input)
- RV_seqs_in_fish.Rmd — Part 2 tree-building analysis
- fish_tree.png — Part 2 figure

## Part 1: Cytochrome c

### Species
| Group | Species |
|-------|---------|
| Mammals | human (query), rhesus macaque, dog, horse, donkey, pig, rabbit, kangaroo |
| Birds | pigeon, duck, chicken, penguin |
| Reptiles | turtle, snake |
| Fungus | yeast (*Saccharomyces cerevisiae*) |

### What I Did
- **Data:** Cytochrome c protein sequences from 15 species spanning mammals, birds, reptiles, and yeast. The sequences were collected by a BLASTp search of the RefSeq Proteins database using human cytochrome c (NP_061820.1) as the query. Cytochrome c is a small, highly conserved mitochondrial electron-transport protein, and was one of the first proteins used to infer evolutionary relationships.
- **Analyses:** Built a multiple sequence alignment with Clustal Omega (15 sequences, 110 positions) and inferred a maximum-likelihood tree (a character-based method) in PhyML under the LG amino acid model with 100 bootstrap replicates. The tree was rendered in FigTree with a scale bar and bootstrap support labels.
- **Outcome:** Substitutions were concentrated at the ends of the protein and at a few scattered sites, while the central regions were nearly identical in every species. The most similar pairs (human/rhesus, horse/donkey, chicken/penguin) differed at about one position, and yeast was the most divergent. The tree recovered the broad mammal and bird + turtle groupings, but yeast (the expected outgroup) was placed on a long branch inside the bird/turtle clade, snake grouped with the primates, and bootstrap support was moderate to weak (about 0.65–0.74).
- **Significance:** The conserved core reflects strong functional constraint on cytochrome c. Because so few sites vary, a single short protein can recover broad groupings but cannot reliably resolve every relationship. This shows why outgroup rooting and bootstrap support need to be checked before a tree is interpreted.

## Part 2: Fish Sequences (RV_seqs_in_fish.Rmd)

### What I Did
- **Data:** A pre-aligned set of amino acid sequences from 20 fish species (fish_align.fasta), including killifish and livebearers, pufferfish, stickleback, wrasses, and pipefish/seahorse relatives.
- **Analyses:** Computed an ML distance matrix and built a neighbor-joining tree (distance-based), then midpoint-rooted it. Starting from the NJ tree, I optimized maximum-likelihood trees (character-based) under the JTT, WAG, and LG models and compared them by AIC. Using the best-fitting model, I ran 100 bootstrap replicates, counted nodes with support ≥ 0.70, and plotted the final tree with ggtree.
- **Outcome:** JTT was the best-fitting model. The NJ and ML trees recovered the same clades and differed only in how they were drawn and in branch lengths. Bootstrap values separated the well-supported groupings from the uncertain ones.
- **Significance:** Agreement between a distance-based and a character-based method increases confidence in the inferred relationships. Formal model selection and bootstrapping make the tree defensible, and doing the analysis in R makes it reproducible.

## Submitted files and Locations
Part 1 input and sequence files
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/05_Phylogenetics/README.md — Describes the purpose, contents, program versions, and notes for this submission.
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/05_Phylogenetics/seqdump.txt — FASTA sequences downloaded from BLASTp, with RefSeq accession headers.
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/05_Phylogenetics/seqdump_common_names.txt — Copy of seqdump.txt with headers replaced by short common names (≤10 letters).
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/05_Phylogenetics/clustalo-I20261203-181612-0745-32452844-p1m.aln-phylip — Clustal Omega alignment in PHYLIP format (PhyML input).

Part 1 output files
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/05_Phylogenetics/clustalo-I20261203-181612-0745-32452844-p1m.aln-phylip_phyml_tree.txt — ML tree with bootstrap support (Newick format).
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/05_Phylogenetics/clustalo-I20261203-181612-0745-32452844-p1m.aln-phylip_phyml_stats.txt — PhyML run statistics (model parameters, log-likelihood).
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/05_Phylogenetics/clustalo-I20261203-181612-0745-32452844-p1m.aln-phylip_phyml_boot_trees.txt — The 100 bootstrap replicate trees.
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/05_Phylogenetics/clustalo-I20261203-181612-0745-32452844-p1m.aln-phylip_phyml_boot_stats.txt — Statistics for each bootstrap replicate.
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/05_Phylogenetics/cyto_c_alignment.png — Screenshot of the coloured Clustal Omega alignment.
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/05_Phylogenetics/FigTree_phyml_tree.png — ML tree rendered in FigTree (linear layout, scale bar, bootstrap labels, common names).
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/05_Phylogenetics/Cyto_c_QA.txt — Written answers to the Part 1 questions.

Part 2 files
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/05_Phylogenetics/fish_align.fasta — Aligned amino acid sequences from 20 fish species.
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/05_Phylogenetics/RV_seqs_in_fish.Rmd — NJ and ML tree building, model comparison, bootstrapping, and ggtree plot.
- /courses/BIOL2406.202710/students/galgano.n/bioinformatics-portfolio/05_Phylogenetics/fish_tree.png — Final ML tree with bootstrap support and scale bar.

## Workflow and Order of Use
Part 1
1. BLASTp (RefSeq Proteins) with NP_061820.1 as the query, human excluded, one hit per species → `seqdump.txt`
2. Rename headers to common names → `seqdump_common_names.txt`
3. Align in Clustal Omega (protein, PHYLIP output) → `clustalo-...aln-phylip`
4. On Explorer, activate the shared PhyML conda environment and run  
   `phyml -i clustalo-I20261203-181612-0745-32452844-p1m.aln-phylip -d aa -m LG -b 100` → PhyML output files
5. Download `*_phyml_tree.txt` and open in FigTree → `FigTree_phyml_tree.png`

Part 2
1. Knit `RV_seqs_in_fish.Rmd` in RStudio (requires `fish_align.fasta` in the same folder) → `fish_tree.png`

## Analysis Details
- PhyML options: `-d aa` (amino acid data), `-m LG` (LG substitution model), `-b 100` (100 bootstrap replicates). aLRT is the preferred support measure, but bootstraps were used for this assignment to demonstrate bootstrap values.
- In the R Markdown file, distances were computed with `dist.ml()`, the NJ tree was built with `NJ()`, and trees were midpoint-rooted with `midpoint()` for plotting.
- ML trees were optimized with `optim.pml()` under JTT, WAG, and LG. The model with the lowest AIC (JTT) was used for bootstrapping (`bootstrap.pml(bs = 100)`).
- Nodes with bootstrap support ≥ 0.70 were considered well supported.

## Programs and Versions
- Explorer HPC Bash: GNU bash 5.1.8(1)
- NCBI BLASTp (web, RefSeq Proteins)
- Clustal Omega (web): [FILL IN]
- PhyML: [FILL IN]
- FigTree: 1.4.4
- R: 4.5.2
- Bioconductor: 3.22
- ape: [FILL IN]
- phangorn: [FILL IN]
- seqinr: [FILL IN]
- ggtree: [FILL IN]
- Git: 2.47.3

## Additional Notes
- Sequence headers were renamed to common names before alignment so the alignment and tree are readable.
- The system R library on Explorer is read-only, so ggtree and its dependencies were installed to a personal library (`~/R/library`, set with `R_LIBS_USER` in `~/.Renviron`) using `BiocManager::install(..., update = FALSE)`.
