###############################################################################
# Validation sample (n = 10,000): iPRS x AHEI-2010 interactions on BMI
#
#   1. Correlations between the iPRSs and the BMI PRS
#   2. Main effect of AHEI on BMI
#   3. Global iPRS-GxE x AHEI interaction
#   4. Probed iPRS x AHEI interactions (5th, 10th, 15th, 85th, 90th, 95th
#      AHEI percentiles), with semi-partial R2 of each interaction term
#   5. Probing of the iPRS-95 x AHEI interaction (simple slopes and plot)
#
# All genetic scores and AHEI are standardized (z-scores). BMI is in kg/m2.
#
# Input: validation-sample dataset with BMI, covariates, standardized AHEI,
#        standardized iPRSs (from 10_iPRS_construction.R), standardized
#        global scores (PRS_Gnew, PRS_GEInew) and standardized Locke BMI PRS
###############################################################################

library(data.table)
library(dplyr)
library(corrplot)
library(interactions)
library(ggplot2)

SSAfinal <- fread("validation_data.csv")

# rename standardized variables
SSAfinal <- SSAfinal %>%
  rename(
    AHEI    = ZAHEI2010_TOTAL_SCORE,
    iPRS_5  = ZSco01,
    iPRS_10 = ZSco02,
    iPRS_15 = ZSco03,
    iPRS_85 = ZSco04,
    iPRS_90 = ZSco05,
    iPRS_95 = ZSco06,
    iPRS_G  = ZPRS_Gnew,
    iPRS_GE = ZPRS_GEInew,
    PRS_BMI = Zprs_bmi
  )

SSAfinal$sex_x            <- as.factor(SSAfinal$sex_x)
SSAfinal$IPAQ_full2       <- as.factor(SSAfinal$IPAQ_full2)
SSAfinal$genotyping_batch <- as.factor(SSAfinal$genotyping_batch)

# ---- 1. correlations between genetic scores ---------------------------------
selected_vars <- SSAfinal[, c("iPRS_5", "iPRS_10", "iPRS_15", "iPRS_85", "iPRS_90",
                              "iPRS_95", "iPRS_GE", "PRS_BMI")]
cor_matrix <- cor(selected_vars, use = "complete.obs")
print(cor_matrix)

medium_palette <- colorRampPalette(c("#C0392B", "white", "#2980B9"))(11)
png("correlation_matrix.png", width = 8, height = 8, units = "in", res = 300)
corrplot(cor_matrix,
         method = "color",
         col = medium_palette,
         type = "upper",
         addCoef.col = "black",
         tl.col = "black",
         diag = FALSE,
         cl.length = 5)
dev.off()

# ---- 2. main effect of AHEI on BMI --------------------------------------------
model_AHEI <- lm(BMI ~ AHEI + age + sex_x + avg_AHEI_KCAL + IPAQ_full2,
                 data = SSAfinal)
print(summary(model_AHEI))

# semi-partial R2 of a model term: t^2 * (1 - R2) / residual df
semi_partial_r2 <- function(model, term) {
  t  <- summary(model)$coefficients[term, "t value"]
  r2 <- summary(model)$r.squared
  t^2 * (1 - r2) / model$df.residual
}

covariates <- "age + sex_x + PC1 + PC2 + PC3 + PC4 + PC5 + PC6 + PC7 + PC8 + PC9 + PC10 +
               avg_AHEI_KCAL + IPAQ_full2 + PRS_BMI + genotyping_batch"

# ---- 3. global iPRS-GxE x AHEI (adjusted for the global main-effect score) ----
model_GE <- lm(as.formula(paste("BMI ~ AHEI * iPRS_GE + iPRS_G +", covariates)),
               data = SSAfinal)
print(summary(model_GE))

# ---- 4. probed iPRS x AHEI interactions ---------------------------------------
iprs_list <- c("iPRS_5", "iPRS_10", "iPRS_15", "iPRS_85", "iPRS_90", "iPRS_95")

models <- lapply(iprs_list, function(s)
  lm(as.formula(paste0("BMI ~ AHEI * ", s, " + ", covariates)), data = SSAfinal))
names(models) <- iprs_list

results <- bind_rows(lapply(c("iPRS_GE", iprs_list), function(s) {
  m    <- if (s == "iPRS_GE") model_GE else models[[s]]
  cf   <- summary(m)$coefficients
  term <- paste0("AHEI:", s)
  data.frame(
    score     = s,
    beta_iPRS = cf[s, "Estimate"],      se_iPRS = cf[s, "Std. Error"],      p_iPRS = cf[s, "Pr(>|t|)"],
    beta_AHEI = cf["AHEI", "Estimate"], se_AHEI = cf["AHEI", "Std. Error"], p_AHEI = cf["AHEI", "Pr(>|t|)"],
    beta_int  = cf[term, "Estimate"],   se_int  = cf[term, "Std. Error"],   p_int  = cf[term, "Pr(>|t|)"],
    semi_partial_r2_pct = 100 * semi_partial_r2(m, term)
  )
}))
print(results, digits = 3)
write.csv(results, "iPRS_AHEI_interaction_results.csv", row.names = FALSE)

# ---- 5. probing the iPRS-95 x AHEI interaction --------------------------------
# same model as in step 4, written out in full so the interactions package
# can refit it when probing
model_95 <- lm(BMI ~ AHEI * iPRS_95 + age + sex_x +
                 PC1 + PC2 + PC3 + PC4 + PC5 + PC6 + PC7 + PC8 + PC9 + PC10 + avg_AHEI_KCAL +
                 IPAQ_full2 + PRS_BMI + genotyping_batch, data = SSAfinal)

# simple slopes at the mean and +/- 1 SD of AHEI
results_95 <- probe_interaction(model = model_95, pred = iPRS_95, modx = AHEI)
print(results_95$simslopes)

# simple slopes at the 5th, 50th and 95th AHEI percentiles, with 95% CI bands
p5     <- quantile(SSAfinal$AHEI, 0.05)
median <- quantile(SSAfinal$AHEI, 0.50)
p95    <- quantile(SSAfinal$AHEI, 0.95)

results_95b <- probe_interaction(model = model_95,
                                 pred = iPRS_95,
                                 modx = AHEI,
                                 modx.values = c(p5, median, p95),
                                 interval = TRUE)
print(results_95b$simslopes)

# y-axis set to a wide BMI range so the size of the effect is not exaggerated
interaction_plot <- results_95b$interactplot +
  scale_y_continuous(limits = c(19, 35))
print(interaction_plot)
ggsave("iPRS95_AHEI_interaction_plot.png", plot = interaction_plot,
       width = 7, height = 6, dpi = 300)
