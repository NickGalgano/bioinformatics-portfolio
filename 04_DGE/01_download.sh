#!/bin/bash
#SBATCH -J geo_dl
#SBATCH -N 1
#SBATCH -n 4
#SBATCH -o output_%j.txt
#SBATCH -e error_%j.txt
#SBATCH -t 24:00:00

# Requires accessions.txt in the same directory: one SRR accession per line.

# load sratoolkit
module load sratoolkit/12Dec2024

# Step 1: prefetch every record in the accession list (creates the sra_files directory)
prefetch --option-file accessions.txt

# Step 2: convert each record to paired fastq files (_1 and _2) in fastq_files
while read -r acc; do
    fasterq-dump --split-files --outdir fastq_files "$acc"
done < accessions.txt
