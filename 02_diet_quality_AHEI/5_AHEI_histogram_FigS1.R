###############################################################################
# Supplementary Figure S1: distribution of AHEI-2010 (AHEIdaily) in the
# discovery sample (n = 135,500), with a normal curve
#
# Input: GCTA environment file from 5_Train_test_splitting.sas
#        (columns: FID, IID, AHEI; AHEI is V3)
###############################################################################

library(ggplot2)

root    <- "/path/to/UKB_project"
out_dir <- file.path(root, "results/descriptives")
dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)

data <- read.table(file.path(root, "Covar/gcta_train_non_nci_ahei.txt"),
                   quote = "\"", comment.char = "")
variable <- "V3"

data_mean <- mean(data[[variable]], na.rm = TRUE)
data_sd   <- sd(data[[variable]], na.rm = TRUE)

histogram <- ggplot(data, aes_string(x = variable)) +
  geom_histogram(aes(y = ..density..), binwidth = 2,
                 fill = "skyblue", color = "black", alpha = 0.7) +
  stat_function(fun = dnorm, args = list(mean = data_mean, sd = data_sd),
                color = "red", size = 1, alpha = 0.5) +
  labs(x = "AHEI", y = "Percentage") +
  theme_minimal(base_size = 14) +
  theme(plot.title = element_text(hjust = 0.5, face = "bold", size = 16),
        axis.title = element_text(size = 14),
        axis.text  = element_text(size = 12),
        panel.grid = element_blank())

ggsave(filename = file.path(out_dir, "histogram_AHEI.png"),
       plot = histogram, width = 8, height = 6, dpi = 300)
