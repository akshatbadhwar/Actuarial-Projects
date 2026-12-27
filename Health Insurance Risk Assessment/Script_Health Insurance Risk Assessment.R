# =========================
# 1. Data Import & Cleaning
# =========================
insurance <- read.csv("insurance.csv", stringsAsFactors = FALSE)
insurance$smoker <- factor(trimws(tolower(insurance$smoker)), levels = c("no", "yes"))
insurance$sex <- factor(trimws(tolower(insurance$sex)))
insurance$region <- factor(trimws(tolower(insurance$region)))
# All charges are in USD

# ================================================
# 2. Exploratory Data Analysis & Outlier Detection
# ================================================
str(insurance) # Structure of dataset (Data types and Columns)
summary(insurance) # Summary statistics of all variables

outliers <- boxplot.stats(insurance$charges)$out # Identifies outliers in 'Charges'
summary(outliers)
length(outliers) # Count of the number of outliers

boxplot(insurance$charges, 
        main = "Distribution of Insurance Charges (USD)", xlab = "Charges (USD)", 
        col = "slategray3", horizontal = TRUE) # Visualizes outliers

# ==============================
# 3. Distribution Visualizations
# ==============================
hist(insurance$age, main = "Distribution of Ages", xlab = "Age", col = "slategray3")

hist(insurance$bmi, main = "Distribution of BMI", xlab = "BMI", col = "slategray3", breaks = 20)

hist(insurance$charges, main = "Distribution of Insurance Charges", xlab = "Charges (USD)", col = "slategray3", breaks = 30)

boxplot(charges ~ smoker, data = insurance, main = "Insurance Charges by Smoking Status",
        xlab = "Smoker", ylab = "Charges (USD)", col = c("slategray4", "sienna3"))

# ====================================
# 4. Average Charges by Smoking Status
# ====================================
avg_charges <- tapply(insurance$charges, insurance$smoker, mean, na.rm = TRUE)
names(avg_charges) <- c("Non-Smokers", "Smokers")

barplot(avg_charges, main = "Avg. Charges: Smokers vs. Non-Smokers",
        xlab = "Smoking Status", ylab = "Average Charges (USD)",
        ylim = c(0, max(avg_charges) * 1.18),
        col = c("slategray4", "sienna3"))

# =====================================================
# 5. Hypothesis Test 1: Welch's t-test (Smoking Status)
# =====================================================
# H₀: Average charges for Smokers = Non-Smokers
# H₁: Average charges for Smokers ≠ Non-Smokers

t.test(charges ~ smoker, data = insurance)

# p-value < 0.05 (H₀ is rejected)
# Average charges for Smokers is not equal to that of Non-Smokers

# ========================================================
# 6. Hypothesis Test 2: One-Way ANOVA & Tukey HSD (Region)
# ========================================================
# H₀: Mean Charges are equal across regions
# H₁: Mean of at least one region is different

anova_result <- aov(charges ~ region, data = insurance)
summary(anova_result)
TukeyHSD(anova_result) # Identifies mean of which regions are significantly different

# p-value < 0.05 (H₀ is rejected)
# Mean of at least one region is different 

# =======================================================
# 7. Hypothesis Test 3: Chi-Square Test (Smoking vs. Sex) 
# =======================================================
# H₀: Smoking and Sex are independent (no relationship)
# H₁: Smoking and Sex are dependent (there exists a relationship)

smoke_sex <- table(insurance$smoker, insurance$sex)
chi_result <- chisq.test(smoke_sex)
print(chi_result)

# p-value < 0.05 (H₀ is rejected)
# Smoking and Sex are inter-related/dependent

# =======================
# 8. Correlation Analysis
# =======================
round(cor(insurance[c("age","bmi","children","charges")]), 2) # Shows how strongly numeric variables are related

# =========================================
# 9. Regression Modeling: OLS vs. Gamma GLM
# =========================================
model <- lm(charges ~ age + bmi + children + smoker + sex + region, data = insurance)
summary(model) # Baseline OLS

ols_inter <- lm(charges ~ age + bmi * smoker + children + region, data = insurance)
summary(ols_inter) # Drops sex and adds interaction effect

glm_gamma <- glm(charges ~ age + bmi * smoker + children + region,
                 family = Gamma(link = "log"), data = insurance)
summary(glm_gamma) # GLM with interaction effect
round(exp(coef(glm_gamma)), 4) # Multiplicative relativities

calc_rmse <- function(actual, pred) sqrt(mean((actual - pred)^2))
calc_mae  <- function(actual, pred) mean(abs(actual - pred))

pred_base  <- predict(model)
pred_inter <- predict(ols_inter)
pred_glm   <- predict(glm_gamma, type = "response") # USD scale, not log-USD

comparison <- data.frame(
  Model    = c("OLS Baseline", "OLS + bmi*smoker", "Gamma GLM (log)"),
  AIC      = round(c(AIC(model), AIC(ols_inter), AIC(glm_gamma)), 1),
  RMSE_USD = round(c(calc_rmse(insurance$charges, pred_base),
                     calc_rmse(insurance$charges, pred_inter),
                     calc_rmse(insurance$charges, pred_glm)), 2),
  MAE_USD  = round(c(calc_mae(insurance$charges, pred_base),
                     calc_mae(insurance$charges, pred_inter),
                     calc_mae(insurance$charges, pred_glm)), 2))
print(comparison, row.names = FALSE)

# ==============================================
# 10. Model Diagnostic Plots (OLS vs. Gamma GLM)
# ==============================================
op <- par(mfrow = c(2, 2), mar = c(4, 4, 2.5, 1), oma = c(0, 0, 2, 0))
plot(model, sub.caption = "Baseline OLS Diagnostics")
plot(glm_gamma, sub.caption = "Gamma GLM (Log Link) Diagnostics")
par(op) # Restores default plot layout