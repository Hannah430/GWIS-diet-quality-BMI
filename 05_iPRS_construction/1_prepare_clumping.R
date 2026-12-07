###############################################################################
# Prepare GWIS summary statistics for LD clumping (iPRS variant selection)
#
# Step 1: split GWIS (AHEIdaily) summary statistics by chromosome, keeping the
#         interaction p-value (P_G_by_E, renamed P for PLINK --clump)
# Step 2: list variant IDs that are unique within each chromosome; variants
#         with duplicated IDs are removed because PLINK clumping does not
#         handle them
#
# Next: 2_clumping_plink.sh, then 3_match_clumped_snps.R
###############################################################################

library(dplyr)
library(tidyverse)

root <- "/path/to/UKB_project"

# ---- step 1: split summary statistics by chromosome ------------------------
train_mlm_ahei <- read.delim(file.path(root, "results/GWIS/train_mlm_ahei.fastGWA"))

train_mlm_ahei_out <- train_mlm_ahei %>%
  select("CHR", "SNP", "POS", "A1", "P_G_by_E") %>%
  rename(P = P_G_by_E)

train_mlm_ahei_chr <- train_mlm_ahei_out %>% group_split(CHR)

output_dir <- file.path(root, "clumping/train_AHEI_by_chr")
dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)
for (i in seq_along(train_mlm_ahei_chr)) {
  write.table(train_mlm_ahei_chr[[i]],
              file = paste0(output_dir, "/train_mlm_ahei_ss_chr", i, ".txt"),
              row.names = FALSE, col.names = TRUE, quote = FALSE)
}

# ---- step 2: unique variant IDs per chromosome (from discovery .bim files) --
file_paths <- list.files(file.path(root, "genomic/step3_split/train"),
                         pattern = "\\.bim$", full.names = TRUE)
ordered_files <- file_paths[order(as.numeric(gsub("\\D", "", file_paths)))]

process_file <- function(f) {
  data <- read.delim(f, header = FALSE)
  unique <- data[!(duplicated(data$V2) | duplicated(data$V2, fromLast = TRUE)), ]
  unique %>% select(V2)
}
processed_data <- lapply(ordered_files, process_file)

output_dir <- file.path(root, "clumping/train_mlm_unique_snp_list")
dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)
for (i in seq_along(processed_data)) {
  write.table(processed_data[[i]],
              file = paste0(output_dir, "/train_unique_snp_chr", i, ".txt"),
              row.names = FALSE, col.names = FALSE, quote = FALSE)
}
