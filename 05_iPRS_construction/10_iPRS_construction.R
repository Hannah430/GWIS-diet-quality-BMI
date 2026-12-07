###############################################################################
# Construct the six probed iPRSs in the validation (test) sample, n = 10,000
#
#   iPRS_j = sum over variants of (effect-allele count x simple slope beta),
#   using only variants whose simple slope at AHEI percentile j had p < 0.05
#   (simple slopes estimated in the discovery sample, 7_simple_slopes.sas)
#
#   Also produces: Figure 1 (Venn diagrams of shared variants),
#                  Supplementary Table S2 (iPRS summary statistics),
#                  Supplementary Figure S6 (iPRS distributions)
#
# Note: the original script repeated the same block for each percentile; it
# is written here as one function with identical steps.
###############################################################################

library(dplyr)
library(readxl)
library(rlang)
library(VennDiagram)
library(ggplot2)
library(writexl)

root    <- "/path/to/UKB_project"
out_dir <- file.path(root, "results/iPRS")
dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)

# validation-sample genotypes formatted in 5_format_genotypes_for_SAS.R
UKB_TEST <- readRDS(file.path(root, "PRS/iPRS_snp_extraction/test/UKB_TEST_snps.rds"))

# ---- simple slope summary statistics (one sheet per percentile) ------------
file_path <- file.path(root, "results/simple_slope/1e3_summary_stat.xlsx")
sheets <- excel_sheets(file_path)
for (sheet in sheets) assign(sheet, read_excel(file_path, sheet = sheet))

pctl5  <- pctl5  %>% filter(Probt < 0.05)   # 4,824 variants
pctl10 <- pctl10 %>% filter(Probt < 0.05)   # 4,527
pctl15 <- pctl15 %>% filter(Probt < 0.05)   # 4,101
pctl85 <- pctl85 %>% filter(Probt < 0.05)   # 3,499
pctl90 <- pctl90 %>% filter(Probt < 0.05)   # 4,166
pctl95 <- pctl95 %>% filter(Probt < 0.05)   # 4,656

# ---- Figure 1: variants shared between opposing iPRSs ------------------------
venn_pair <- function(a, b, label_a, label_b) {
  venn.diagram(
    x = setNames(list(a$parameter, b$parameter), c(label_a, label_b)),
    filename = file.path(out_dir, paste0("venn_", label_a, "_", label_b, ".png")),
    output = TRUE,
    fill = c("white", "gray"), alpha = 0.6,
    cex = 2, fontfamily = "serif",
    cat.cex = 1.8, cat.fontfamily = "serif",
    cat.pos = c(-20, 20), cat.dist = c(0.05, 0.05),
    lwd = 2, resolution = 300
  )
}
venn_pair(pctl5,  pctl95, "iPRS-5",  "iPRS-95")   # 4,479 shared
venn_pair(pctl10, pctl90, "iPRS-10", "iPRS-90")   # 3,692 shared (Figure 1 legend says 3,691)
venn_pair(pctl15, pctl85, "iPRS-15", "iPRS-85")   # 2,600 shared

# ---- iPRS construction --------------------------------------------------------
# For each variant: es_<snp> = simple slope estimate; s_<snp> = <snp> * es_<snp>;
# iPRS = row sum of s_<snp> (missing genotypes ignored).
add_iprs <- function(data, ss, iprs_name) {
  ss <- ss %>%
    filter(Probt < 0.05) %>%
    mutate(
      combine  = paste0("es_", trimws(parameter), " = ", format(Estimate, scientific = FALSE)),
      multiply = paste0("s_",  trimws(parameter), " = ", trimws(parameter), " * es_", trimws(parameter))
    )
  c_list <- ss %>% pull(combine)  %>% paste(collapse = "; ")
  m_list <- ss %>% pull(multiply) %>% paste(collapse = "; ")

  data <- data %>% mutate(!!!rlang::parse_exprs(c_list))
  colnames(data) <- gsub(" =.*", "", colnames(data))
  data <- data %>% mutate(!!!rlang::parse_exprs(m_list))
  colnames(data) <- gsub(" =.*", "", colnames(data))

  data[[iprs_name]] <- rowSums(data[, grep("^s_", names(data))], na.rm = TRUE)
  data %>% select(-starts_with("es_"), -starts_with("s_"))
}

UKB_TEST <- add_iprs(UKB_TEST, pctl5,  "iprs_pctl5")
UKB_TEST <- add_iprs(UKB_TEST, pctl10, "iprs_pctl10")
UKB_TEST <- add_iprs(UKB_TEST, pctl15, "iprs_pctl15")
UKB_TEST <- add_iprs(UKB_TEST, pctl85, "iprs_pctl85")
UKB_TEST <- add_iprs(UKB_TEST, pctl90, "iprs_pctl90")
UKB_TEST <- add_iprs(UKB_TEST, pctl95, "iprs_pctl95")

# ---- Supplementary Table S2: iPRS summary statistics ------------------------
iprs_data <- UKB_TEST %>% select(starts_with("iprs_"))
summary_stats_df <- as.data.frame(t(sapply(iprs_data, function(x) c(
  Min = min(x, na.rm = TRUE), Q1 = quantile(x, 0.25, na.rm = TRUE),
  Median = median(x, na.rm = TRUE), Mean = mean(x, na.rm = TRUE),
  SD = sd(x, na.rm = TRUE), Q3 = quantile(x, 0.75, na.rm = TRUE),
  Max = max(x, na.rm = TRUE)))))
print(summary_stats_df)

# ---- Supplementary Figure S6: iPRS distributions ----------------------------
create_histogram <- function(var_name) {
  ggplot(UKB_TEST, aes_string(x = var_name)) +
    geom_histogram(binwidth = 1, fill = "skyblue", color = "black", alpha = 0.7) +
    labs(title = paste("Distribution of", var_name), x = var_name, y = "Frequency") +
    theme_minimal(base_size = 14) +
    theme(plot.title = element_text(hjust = 0.5, size = 16, face = "bold"),
          axis.title = element_text(size = 14), axis.text = element_text(size = 12),
          panel.grid.major = element_blank(), panel.grid.minor = element_blank(),
          plot.background = element_rect(fill = "white", color = NA))
}
for (var in names(iprs_data)) {
  ggsave(file.path(out_dir, paste0("histogram_", var, ".png")),
         plot = create_histogram(var), width = 8, height = 6, dpi = 300)
}

# ---- save iPRS values for the validation analyses ----------------------------
iprs_columns  <- grep("^iprs_", colnames(UKB_TEST), value = TRUE)
UKB_TEST_iprs <- UKB_TEST[, c(1:6, which(colnames(UKB_TEST) %in% iprs_columns))]
write_xlsx(UKB_TEST_iprs, path = file.path(out_dir, "UKB_TEST_iprs.xlsx"))
