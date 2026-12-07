#!/bin/bash
###############################################################################
# Genotype quality control and train/test split (PLINK 2.0)
#
# Run on a SLURM cluster as array jobs over chromosomes 1-22.
#   Step 1: convert UKB imputed .bgen to PLINK binary files with variant QC
#           (MAF > 0.001, variant missingness < 5%, HWE p > 1e-6)
#   Step 2: remove variants with INFO <= 0.3 (from 6_INFO_filter.R) and keep
#           the analytical sample (sample_keep.txt from 4_Covariate_characteristic.sas)
#   Step 3: split genotypes into discovery (train, n=135,500) and validation
#           (test, n=10,000) samples (ID lists from 5_Train_test_splitting.sas)
#
# Each step was submitted as a separate array job; run them in order.
###############################################################################

#SBATCH --account=<your-allocation>
#SBATCH --time=0-02:00:00
#SBATCH --nodes=1
#SBATCH --mem-per-cpu=30000M
#SBATCH --cpus-per-task=8
#SBATCH --array=1-22

module load StdEnv/2020
module load plink/2.00a3.6

CHR=${SLURM_ARRAY_TASK_ID}

# ---- paths: set before running -------------------------------------------
UKB_BGEN_DIR=/path/to/ukb/imputed/22828        # ukb22828_c<chr>_b0_v3.bgen/.sample
WORKDIR=/path/to/UKB_project/genomic
INFO_EXCLUDE=$WORKDIR/INFO_filter/exclude_chr${CHR}.txt
SAMPLE_KEEP=$WORKDIR/sample_keep.txt
SAMPLE_KEEP_TRAIN=$WORKDIR/sample_keep_train.txt
SAMPLE_KEEP_TEST=$WORKDIR/sample_keep_test.txt
mkdir -p $WORKDIR/step1_snpQC $WORKDIR/step2_sampleQC $WORKDIR/step3_split/train $WORKDIR/step3_split/test

# ---- step 1: bgen -> bed with variant QC ---------------------------------
plink2 --bgen $UKB_BGEN_DIR/ukb22828_c${CHR}_b0_v3.bgen ref-first \
       --sample $UKB_BGEN_DIR/ukb22828_c${CHR}_b0_v3.sample \
       --maf 0.001 \
       --geno 0.05 \
       --hwe 1e-6 \
       --make-bed \
       --out $WORKDIR/step1_snpQC/chr${CHR}

# ---- step 2: INFO filter and analytical sample ----------------------------
# remove quotation marks written by R so PLINK can read the exclusion list
sed 's/"//g' $INFO_EXCLUDE > $WORKDIR/INFO_filter/formatted_exclude_chr${CHR}.txt

plink2 --bfile $WORKDIR/step1_snpQC/chr${CHR} \
       --exclude $WORKDIR/INFO_filter/formatted_exclude_chr${CHR}.txt \
       --keep-fam $SAMPLE_KEEP \
       --make-bed \
       --out $WORKDIR/step2_sampleQC/processed_chr${CHR}

# ---- step 3: split into discovery (train) and validation (test) -----------
plink2 --bfile $WORKDIR/step2_sampleQC/processed_chr${CHR} \
       --keep-fam $SAMPLE_KEEP_TRAIN \
       --make-bed \
       --out $WORKDIR/step3_split/train/processed_train_chr${CHR}

plink2 --bfile $WORKDIR/step2_sampleQC/processed_chr${CHR} \
       --keep-fam $SAMPLE_KEEP_TEST \
       --make-bed \
       --out $WORKDIR/step3_split/test/processed_test_chr${CHR}
