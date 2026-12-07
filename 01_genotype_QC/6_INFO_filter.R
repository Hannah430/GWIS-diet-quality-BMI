###############################################################################
# Identify imputed variants with low imputation quality (INFO <= 0.3)
#
# Input : UK Biobank imputation MAF/INFO files (ukb22828_c<chr>_b0_v3.mfi.txt)
#         columns used: V2 = variant ID, V6 = MAF, V8 = INFO score
# Output: exclude_chr<chr>.txt, one variant ID per line, used with
#         plink2 --exclude in 7_variant_QC_plink.sh (step 2)
#
# Note: the original script repeated the same three lines for each of the
# 22 chromosomes; they are written here as a loop with identical filters.
# The export step is written out explicitly for all chromosomes.
###############################################################################

root    <- "/path/to/UKB_project"          # folder holding the .mfi.txt files
out_dir <- file.path(root, "INFO_filter")   # where exclusion lists are written
dir.create(out_dir, showWarnings = FALSE)

for (chr in 1:22) {
  mfi <- read.delim(file.path(root, "mfi", sprintf("ukb22828_c%d_b0_v3.mfi.txt", chr)),
                    header = FALSE)

  # keep variants with MAF > 0.001 (rarer variants are removed by plink --maf)
  maf_ok <- subset(mfi, V6 > 0.001)

  # variants with INFO <= 0.3 are excluded
  to_exclude <- subset(maf_ok, V8 <= 0.3)

  write.table(to_exclude$V2,
              file = file.path(out_dir, sprintf("exclude_chr%d.txt", chr)),
              col.names = FALSE, row.names = FALSE, quote = FALSE)
}
