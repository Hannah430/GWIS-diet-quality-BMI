#!/bin/bash
###############################################################################
# LD clumping of GWIS interaction results (PLINK 1.9)
#   p-value threshold for iPRS variant selection: p < 1x10-3 (interaction p)
#   r2 = 0.6, window = 250 kb, LD reference = discovery sample genotypes
#   Result: 5,001 independent variants
###############################################################################

#SBATCH --account=<your-allocation>
#SBATCH --time=0-01:30:00
#SBATCH --nodes=1
#SBATCH --mem-per-cpu=8G
#SBATCH --cpus-per-task=16
#SBATCH --array=1-22

module load StdEnv/2020
module load plink/1.9b_6.21-x86_64

CHR=${SLURM_ARRAY_TASK_ID}

# ---- paths: set before running -------------------------------------------
GENO_TRAIN=/path/to/genomic/step3_split/train
CLUMP_DIR=/path/to/UKB_project/clumping
mkdir -p $CLUMP_DIR/post_gweis_clump/train_independent_snp_list

plink --bfile $GENO_TRAIN/processed_train_chr${CHR} \
      --extract $CLUMP_DIR/train_mlm_unique_snp_list/train_unique_snp_chr${CHR}.txt \
      --maf 0.001 \
      --clump $CLUMP_DIR/train_AHEI_by_chr/train_mlm_ahei_ss_chr${CHR}.txt \
      --clump-p1 0.001 \
      --clump-p2 0.001 \
      --clump-r2 0.6 \
      --clump-kb 250 \
      --clump-field "P" \
      --clump-snp-field "SNP" \
      --out $CLUMP_DIR/post_gweis_clump/clump_train_mlm_ahei_chr${CHR}

# ---- after all chromosomes finish: list index variants and stack them -------
# cd $CLUMP_DIR/post_gweis_clump
# for i in {1..22}; do
#   awk 'NR!=1{print $3}' clump_train_mlm_ahei_chr${i}.clumped > ./train_independent_snp_list/train_3_independent_snps_chr${i}.txt
# done
# cat ./train_independent_snp_list/*.txt > train_3_independent_snps_all_chr.txt
