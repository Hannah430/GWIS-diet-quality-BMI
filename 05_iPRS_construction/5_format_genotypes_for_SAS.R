###############################################################################
# Format PLINK allele-count files (.raw) for import into SAS
#   - replace ":" in variant names with "_"
#   - add "X" before names that start with a digit (non-rs IDs)
#   - write missing genotypes as blank
#   - truncate names to SAS's limits
#
# A: discovery (train) sample   -> simple slope analysis (6_ to 9_ .sas)
# B: round 2 SNPs (train)       -> 9_simple_slope_round2_missing_snps.sas
# C: validation (test) sample   -> iPRS construction (10_iPRS_construction.R)
###############################################################################

library(writexl)

root <- "/path/to/UKB_project"
snp_dir <- file.path(root, "PRS/iPRS_snp_extraction")

# ---- A. discovery (train) sample ------------------------------------------
train_ahei_sugg_SNP <- read.delim(file.path(snp_dir, "train/train_indep_1e3_ahei_all_chr_ra.raw"),
                                  header = TRUE, check.names = FALSE)

colnames(train_ahei_sugg_SNP) <- gsub("\\:", "_", colnames(train_ahei_sugg_SNP))
names(train_ahei_sugg_SNP) <- gsub("^(\\d)", "X\\1", names(train_ahei_sugg_SNP))

train_ahei_sugg_SNP_no_NA <- replace(train_ahei_sugg_SNP, is.na(train_ahei_sugg_SNP), "")
# truncate column names to 32 characters for SAS
colnames(train_ahei_sugg_SNP_no_NA) <- substr(colnames(train_ahei_sugg_SNP_no_NA), 1, 32)

col_names <- data.frame(Column_Names = colnames(train_ahei_sugg_SNP_no_NA))
write.table(col_names, file.path(snp_dir, "train/train_1e3_colnames.txt"),
            sep = "\t", row.names = TRUE, quote = FALSE)
write.table(train_ahei_sugg_SNP_no_NA, file.path(snp_dir, "train/train_ahei_indep_SNP_1e3_no_NA.txt"),
            sep = "\t", row.names = FALSE, quote = FALSE)
write.csv(train_ahei_sugg_SNP_no_NA, file.path(snp_dir, "train/train_ahei_indep_SNP_1e3_no_NA.csv"),
          row.names = FALSE, quote = FALSE)

# ---- B. round 2 SNPs (train) -----------------------------------------------
train_indep_1e3_ahei_round2_ra <- read.delim(file.path(snp_dir, "train/train_indep_1e3_ahei_round2_ra.raw"),
                                             header = TRUE, check.names = FALSE)
colnames(train_indep_1e3_ahei_round2_ra) <- gsub("\\:", "_", colnames(train_indep_1e3_ahei_round2_ra))
names(train_indep_1e3_ahei_round2_ra) <- gsub("^(\\d)", "X\\1", names(train_indep_1e3_ahei_round2_ra))
train_indep_1e3_ahei_round2_ra_noNA <- replace(train_indep_1e3_ahei_round2_ra,
                                               is.na(train_indep_1e3_ahei_round2_ra), "")
write.table(train_indep_1e3_ahei_round2_ra_noNA,
            file.path(snp_dir, "train/train_indep_1e3_ahei_round2_ra_noNA.txt"),
            sep = "\t", row.names = FALSE, quote = FALSE)

# ---- C. validation (test) sample --------------------------------------------
test_ahei_sugg_SNP <- read.delim(file.path(snp_dir, "test/test_indep_1e3_ahei_all_chr_ra.raw"),
                                 header = TRUE, check.names = FALSE)
colnames(test_ahei_sugg_SNP) <- gsub("\\:", "_", colnames(test_ahei_sugg_SNP))
names(test_ahei_sugg_SNP) <- gsub("^(\\d)", "X\\1", names(test_ahei_sugg_SNP))

original_colname <- colnames(test_ahei_sugg_SNP)
# truncate column names to 20 characters to match the SAS simple slope output
colnames(test_ahei_sugg_SNP) <- substr(colnames(test_ahei_sugg_SNP), 1, 20)

colname_comparison <- data.frame(plink_column = original_colname,
                                 truncted_column = colnames(test_ahei_sugg_SNP))
write_xlsx(colname_comparison, path = file.path(snp_dir, "test/colname_comparison.xlsx"))

saveRDS(test_ahei_sugg_SNP, file.path(snp_dir, "test/UKB_TEST_snps.rds"))   # used in 10_iPRS_construction.R
