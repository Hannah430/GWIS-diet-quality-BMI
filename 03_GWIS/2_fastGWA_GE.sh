#!/bin/bash
###############################################################################
# Genome-wide interaction study (GWIS): variant x AHEI-2010 on BMI
# Software: GCTA 1.94.1, fastGWA mixed linear model with gene-environment
#           interaction (--fastGWA-mlm --envir; fastGWA-GE)
# Sample  : discovery (train) sample, n = 135,500
#
# Inputs (prepared in SAS):
#   pheno  : BMI                                   (5_Train_test_splitting.sas)
#   envir  : AHEI-2010 total score                 (5_Train_test_splitting.sas)
#   qcovar : age, average energy intake, PC1-PC10  (5_Train_test_splitting.sas)
#   covar  : sex, genotyping array, physical activity level
#
# Main analysis   : AHEI from averaged 24-h recalls (AHEIdaily)
# Sensitivity     : AHEI from NCI usual intake (AHEIusual; inputs from
#                   0_NCI_GCTA_prep.sas)
###############################################################################

#SBATCH --account=<your-allocation>
#SBATCH --time=0-2:00:00
#SBATCH --nodes=1
#SBATCH --mem-per-cpu=9000M
#SBATCH --cpus-per-task=16

# ---- paths: set before running -------------------------------------------
GENO_LIST=/path/to/genomic/train_geno_chrs.txt     # lists processed_train_chr1 ... chr22
SP_GRM=/path/to/genomic/GRM_train/train_grm_all_chr_sp
INPUT=/path/to/GCTA_input                           # pheno/covar/envir files
OUT=/path/to/results/GWIS
mkdir -p $OUT

# ---- main GWIS: AHEIdaily ------------------------------------------------
gcta64 --mbfile $GENO_LIST \
       --maf 0.001 \
       --geno 0.05 \
       --grm-sparse $SP_GRM \
       --fastGWA-mlm \
       --envir  $INPUT/train/gcta_train_non_nci_ahei.txt \
       --pheno  $INPUT/train/gcta_pheno_train.txt \
       --qcovar $INPUT/train/gcta_qcovar_train.txt \
       --covar  $INPUT/train/gcta_covar_cat_train.txt \
       --thread-num 30 \
       --out $OUT/train_mlm_ahei

# ---- sensitivity GWIS: AHEIusual (NCI) -------------------------------------
gcta64 --mbfile $GENO_LIST \
       --maf 0.001 \
       --geno 0.05 \
       --grm-sparse $SP_GRM \
       --fastGWA-mlm \
       --envir  $INPUT/train_NCI/gcta_train_nci_AHEI0.txt \
       --pheno  $INPUT/train_NCI/gcta_pheno_nci_train.txt \
       --qcovar $INPUT/train_NCI/gcta_qcovar_nci_train.txt \
       --covar  $INPUT/train_NCI/gcta_covar_cat_nci_train.txt \
       --thread-num 30 \
       --out $OUT/train_mlm_nci_ahei
