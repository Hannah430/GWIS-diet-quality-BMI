#!/bin/bash
###############################################################################
# Sparse genetic relationship matrix (GRM) for fastGWA in the discovery sample
# Software: GCTA 1.94.1
#
#   Step 1: GRM per chromosome (run for chromosomes 1-22)
#   Step 2: merge the 22 GRMs
#   Step 3: sparse GRM with cutoff 0.05
#
# Each step was submitted as a separate SLURM job; run them in order.
###############################################################################

#SBATCH --account=<your-allocation>
#SBATCH --time=0-15:00:00
#SBATCH --nodes=1
#SBATCH --mem-per-cpu=9000M
#SBATCH --cpus-per-task=32
#SBATCH --array=1-22

# ---- paths: set before running -------------------------------------------
GENO_TRAIN=/path/to/genomic/step3_split/train     # processed_train_chr<chr>.bed/.bim/.fam
GRM_DIR=/path/to/genomic/GRM_train
mkdir -p $GRM_DIR

CHR=${SLURM_ARRAY_TASK_ID}

# ---- step 1: GRM by chromosome -------------------------------------------
gcta64 --bfile $GENO_TRAIN/processed_train_chr${CHR} \
       --chr ${CHR} \
       --maf 0.001 \
       --geno 0.05 \
       --make-grm \
       --out $GRM_DIR/train_chr${CHR} \
       --thread-num 20

# ---- step 2: merge GRMs (run once, after all chromosomes finish) -----------
# train_grm_chrs.txt lists $GRM_DIR/train_chr1 ... $GRM_DIR/train_chr22, one per line
# gcta64 --mgrm $GRM_DIR/train_grm_chrs.txt \
#        --make-grm \
#        --thread-num 50 \
#        --out $GRM_DIR/train_grm_all_chr

# ---- step 3: sparse GRM (run once) ----------------------------------------
# gcta64 --grm $GRM_DIR/train_grm_all_chr \
#        --make-bK-sparse 0.05 \
#        --out $GRM_DIR/train_grm_all_chr_sp
