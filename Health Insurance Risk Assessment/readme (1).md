# 📘 Health Insurance Risk Assessment (R)

This project develops an end-to-end statistical risk assessment and claim severity pricing analysis in **Base R**. Using a benchmark portfolio of **1,338 individual health insurance policyholders** (denominated in USD), it isolates primary cost drivers via formal hypothesis testing, contrasts additive OLS against an interaction-adjusted regression and benchmarks a multiplicative **Gamma GLM (log link)** for right-skewed medical claims.

---

## 🔍 Problem Statement

Individual health claim costs are strictly positive, heavily right-skewed and driven by compounding risk factors. Standard additive linear regressions assume constant variance and independent risk loads, leading to severe mispricing in high-cost cohorts. Actuarial health pricing requires **interaction testing, distributional modelling and diagnostic validation** to ensure accurate risk segmentation and rate adequacy.

This project focused on:

- Cleaning and profiling 1,338 policyholder records across 7 variables (age, sex, BMI, children, smoking status, region and charges in USD) while screening right-tail IQR outliers
- Testing cost and risk differentials across smoking status (Welch *t*-test), geographic regions (One-Way ANOVA & Tukey HSD) and smoking–sex dependence (Chi-Square test)
- Quantifying linear associations via Pearson correlations and fitting a 6-predictor baseline OLS benchmark
- Dropping statistically insignificant predictors (`sex`) and introducing a `bmi × smoker` interaction term to capture compounding high-BMI smoker severity
- Fitting an actuarial Gamma GLM with log link to derive multiplicative rating relativities and comparing AIC, RMSE, MAE and residual diagnostics against OLS

---

## 📝 Key Features

- **Data Hygiene & Outlier Profiling:** Standardises categorical factors (`smoker`, `sex`, `region`) prior to plotting and isolates **139 right-tail IQR outliers** (\$34,618–\$63,770; mean \$42,104 vs. overall mean \$13,270 and median \$9,382).
- **Cohesive Exploratory Visualisations:** Produces six Base R charts—overall charges boxplot, age/BMI/charges histograms, smoker cost boxplot and mean charges barplot—using a uniform neutral slate and muted rust palette.
- **Three-Test Hypothesis Suite:** Executes Welch's two-sample *t*-test (smoking status), One-Way ANOVA with Tukey HSD post-hoc comparisons (regions) and Pearson's Chi-Square test with Yates' correction (smoking vs. sex).
- **OLS to Gamma GLM Progression:** Advances from a 6-variable Baseline OLS (Adj. R² = 0.7494) to a parsimonious `bmi × smoker` Interaction OLS (Adj. R² = 0.8395) and a log-link Gamma GLM generating multiplicative rating factors (e&lt;sup&gt;β&lt;/sup&gt;).
- **Model Benchmarking & Diagnostic Suite:** Evaluates all three specifications side-by-side on AIC, USD-scale RMSE and MAE (via `type = "response"`), paired with labelled 2×2 residual diagnostic grids contrasting OLS against the Gamma GLM.

---

## &lt;img src=&quot;sigma-icon.png&quot; width=&quot;20&quot; align=&quot;center&quot; alt=&quot;Σ&quot; /&gt; Key Actuarial & Statistical Formulae

- **Welch's Two-Sample *t*-Statistic (Unequal Variances):** $t = \frac{\bar{x}_1 - \bar{x}_2}{\sqrt{\frac{s_1^2}{n_1} + \frac{s_2^2}{n_2}}}$

- **Interaction OLS Regression (Dropping `sex`):**
  $$Y_i = \beta_0 + \beta_1 \text{Age} + \beta_2 \text{BMI} + \beta_3 \text{Smoker} + \beta_4 (\text{BMI} \times \text{Smoker}) + \beta_5 \text{Children} + \gamma_r \text{Region} + \varepsilon_i$$

- **Gamma GLM (Log Link) & Variance Structure:** $\ln(\mu_i) = X_i^T \beta, \quad Y_i \sim \text{Gamma}(\mu_i, \varphi), \quad \text{Var}(Y_i) = \varphi \mu_i^2$

- **Multiplicative Rating Structure & Relativities:** $\mu_i = e^{\beta_0} \cdot \prod_j \left(e^{\beta_j}\right)^{x_{ij}} \quad \left(\text{Relativity}_j = e^{\beta_j}\right)$

- **Response-Scale Error Metrics & Information Criterion:**
  $$\text{RMSE} = \sqrt{\frac{1}{n}\sum_{i=1}^{n}(y_i - \hat{y}_i)^2}; \quad \text{MAE} = \frac{1}{n}\sum_{i=1}^{n}|y_i - \hat{y}_i|; \quad \text{AIC} = 2k - 2\ln(\hat{L})$$

---

## 📊 Tools & Techniques

- **R (Base R):** Zero-dependency reproducible workflow using `read.csv`, `factor`, `tapply`, `t.test`, `aov`, `TukeyHSD`, `chisq.test`, `lm`, `glm` and custom Base R plotting layouts
- **Statistical Inference:** Exploratory outlier detection (IQR rule), Welch two-sample *t*-test, One-Way ANOVA with Tukey HSD post-hoc testing, Chi-Square independence testing and Pearson correlation analysis
- **Actuarial Severity Modelling:** Multiple linear regression, interaction modelling (`bmi * smoker`), Gamma Generalized Linear Models (log link) and multiplicative rating-factor relativities
- **Model Evaluation & Diagnostics:** Akaike Information Criterion (AIC), response-scale RMSE and MAE benchmarking, deviance explained and 2×2 residual diagnostic grids (Residuals vs. Fitted, Q-Q, Scale-Location and Leverage)

---

## 📈 Key Insights

- **Dominant Smoking Multiplier:** Smokers (n = 274) average **\$32,050** vs. **\$8,434** for non-smokers (**3.80× higher**; +\$23,616; 95% CI: \$22,197–\$25,035; Welch *t* = −32.75, *p* < 2.2e-16), driving the bulk of the 139 right-tail outliers (\$34,618–\$63,770).
- **Regional & Demographic Signals:** Regional charges differ significantly (ANOVA *F* = 2.97, *p* = 0.0309), with Tukey HSD isolating **Southwest vs. Southeast** (−\$2,388, adj. *p* = 0.0477) as the sole significant pair; Chi-Square links smoking and sex (χ² = 7.39, *p* = 0.0065), yet `sex` adds no explanatory power in regression (*p* = 0.6933).
- **Compounding Smoker × BMI Effect:** Dropping `sex` and adding `bmi × smoker` (+\$1,438/BMI unit for smokers; *t* = 27.33, *p* < 2e-16) lifts OLS **Adjusted R² from 0.7494 to 0.8395** (+9.01 pts) while cutting RMSE **20.0%** (\$6,041.68 → \$4,834.68) and MAE **30.4%** (\$4,170.89 → \$2,901.42).
- **Gamma GLM Fit & Rating Relativities:** The log-link Gamma GLM explains **69.5% of deviance** (φ = 0.451) and delivers the lowest **AIC (26,312.0 vs. 26,519.1** Interaction OLS and **27,115.5** Baseline OLS), yielding clean multiplicative factors: **1.0294×** per year of age, **1.0886×** per dependent, **1.0473×** extra load per BMI unit for smokers and **~14.2%–14.3%** discounts for Southeast (0.8583×) and Southwest (0.8566×) vs. Northeast (\$2,140 base).
- **AIC vs. RMSE Pricing Trade-Off:** Interaction OLS achieves lower raw USD RMSE (\$4,834.68 vs. \$7,996.10) by directly minimizing squared dollar errors, whereas the Gamma GLM models positive, right-skewed variance (φμ²) far more accurately—reinforcing that underwriting schedules should rate combined smoker + elevated-BMI tiers explicitly.