###############################################################################
# Match clumped index variants to the GWIS output
#   - keeps the 5,001 independent variants (clumped at p < 1e-3)
#   - writes the variant list and effect (risk) allele used by PLINK to
#     extract and code genotypes in 4_extract_snps_plink.sh
###############################################################################

library(dplyr)

root <- "/path/to/UKB_project"

train_mlm_ahei <- read.delim(file.path(root, "results/GWIS/train_mlm_ahei.fastGWA"))

# clumped independent variants (from 2_clumping_plink.sh)
train_3_independent_snps_all_chr <- read.table(
  file.path(root, "clumping/post_gweis_clump/train_3_independent_snps_all_chr.txt"),
  quote = "\"", comment.char = "")

# extract the independent variants from the GWIS summary statistics
train_mlm_ahei_10_3_clump <- train_mlm_ahei[train_mlm_ahei$SNP %in% train_3_independent_snps_all_chr$V1, ]

# save GWIS output for the 5,001 independent variants
write.table(train_mlm_ahei_10_3_clump,
            file = file.path(root, "clumping/train_mlm_ahei_10_3_clump.txt"),
            row.names = FALSE, col.names = TRUE, quote = FALSE)

# variant list and effect allele for PLINK extraction
indep_snp   <- train_mlm_ahei_10_3_clump %>% select(SNP)
risk_allele <- train_mlm_ahei_10_3_clump %>% select(SNP, A1)
write.table(indep_snp,
            file = file.path(root, "clumping/train_mlm_ahei_10_3_clump_indep_snp.txt"),
            row.names = FALSE, col.names = FALSE, quote = FALSE)
write.table(risk_allele,
            file = file.path(root, "clumping/train_mlm_ahei_10_3_clump_indep_risk_allele.txt"),
            row.names = FALSE, col.names = FALSE, quote = FALSE)
