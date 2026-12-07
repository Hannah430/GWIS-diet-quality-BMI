#!/bin/bash
###############################################################################
# Extract the 5,001 independent variants from the discovery (train) and
# validation (test) genotypes and code them as effect-allele counts (0-2)
# using the GWIS effect allele (PLINK 2.0 --export A --export-allele)
###############################################################################

#SBATCH --account=<your-allocation>
#SBATCH --time=0-00:30:00
#SBATCH --nodes=1
#SBATCH --mem-per-cpu=5000M
#SBATCH --cpus-per-task=4
#SBATCH --array=1-22

module load StdEnv/2020
module load plink/2.00a3.6

CHR=${SLURM_ARRAY_TASK_ID}

# ---- paths: set before running -------------------------------------------
GENO=/path/to/genomic/step3_split                    # train/ and test/ subfolders
CLUMP=/path/to/UKB_project/clumping
OUT=/path/to/UKB_project/PRS/iPRS_snp_extraction
SNPS=$CLUMP/train_mlm_ahei_10_3_clump_indep_snp.txt
ALLELE=$CLUMP/train_mlm_ahei_10_3_clump_indep_risk_allele.txt
mkdir -p $OUT/train $OUT/test

# ---- step 1: extract variants by chromosome (array job) --------------------
for SET in train test; do
  plink2 --bfile $GENO/$SET/processed_${SET}_chr${CHR} \
         --extract $SNPS \
         --make-bed \
         --out $OUT/$SET/${SET}_indep_1e3_ahei_chr${CHR}
done

# ---- step 2 (run once): merge chromosomes and export allele counts ----------
# <set>_indep_1e3_ahei_merge_list.txt lists the chr2 ... chr22 file prefixes
# for SET in train test; do
#   plink --bfile $OUT/$SET/${SET}_indep_1e3_ahei_chr1 \
#         --merge-list $OUT/$SET/${SET}_indep_1e3_ahei_merge_list.txt \
#         --make-bed \
#         --out $OUT/$SET/${SET}_indep_1e3_ahei_all_chr
#
#   plink2 --bfile $OUT/$SET/${SET}_indep_1e3_ahei_all_chr \
#          --export A \
#          --export-allele $ALLELE \
#          --out $OUT/$SET/${SET}_indep_1e3_ahei_all_chr_ra
# done

# ---- step 3 (run once, after 8_simple_slope_post_cleaning.sas) --------------
# Round 2: SNPs whose simple slopes were not estimated in round 1 (long variable
# names in SAS) are exported again with shorter names.
# plink2 --bfile $OUT/train/train_indep_1e3_ahei_all_chr \
#        --extract $OUT/train/round2/r2_snp_extraction.txt \
#        --export A \
#        --export-allele $OUT/train/round2/r2_snp_allele_flip.txt \
#        --out $OUT/train/train_indep_1e3_ahei_round2_ra
