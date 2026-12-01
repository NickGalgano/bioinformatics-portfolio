#!/bin/bash
#SBATCH -J fastqc
#SBATCH -N 1
#SBATCH -n 4
#SBATCH -o logs/fastqc_%j.out
#SBATCH -e logs/fastqc_%j.err
#SBATCH -t 04:00:00

# ---- edit these ----
FASTQ_DIR="fastq_files"
OUT_DIR="fastqc"
# --------------------

mkdir -p logs "$OUT_DIR"
module load fastqc   

# Run fastqc on each file
fastqc -t 4 -o "$OUT_DIR" "$FASTQ_DIR"/*.fastq
