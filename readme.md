# 📘 Actuarial Projects Portfolio

This repository showcases six end-to-end actuarial projects spanning **General Insurance Pricing**, **Life Insurance Pricing**, **Parametric Reinsurance**, **Health Risk Assessment**, **Commercial Marine Liability** and **Claims Reserving**. Each project applies core actuarial principles, statistical methods and auditable modelling workflows to real-world datasets to support underwriting, reserving and risk decisions.

---

## 📁 Projects

### 1️⃣ Motor Insurance Pricing Model (Excel)

* **Tools & Techniques:** Excel (`INDEX/MATCH`, `SUMIF`, `COUNTIF`, `IFS`, Data Validation dropdowns, executive charts), Frequency–Severity Decomposition, Multiplicative Relativities and Fixed-Premium Stress Testing.
* **Objective:** Develop a fully formula-driven motor insurance pricing and portfolio stress-testing model to derive technical premiums, segment portfolio risk and evaluate underwriting resilience.
* **Highlights:**
  * Priced a portfolio of **200 individual motor policies** using multiplicative Location and Claims History relativities with target loss-ratio gross-up and expense/profit loadings.
  * Built a live scenario selector paired with a 5-scenario fixed-premium stress matrix testing standalone, combined and severe claims-inflation shocks.
  * Delivered dynamic segment analytics across Geography, Claims History and Age Band, verified by an automated portfolio reconciliation check.

---

### 2️⃣ Life Insurance Pricing Model (Excel)

* **Tools & Techniques:** Excel (`INDEX/MATCH`, `SUMPRODUCT`, `IRR`, `IFERROR`, Goal Seek, Data Validation, dynamic charts), Life Tables, UDD Fractional Annuities, Equivalence Ratemaking, Prospective Reserving and Profit Testing.
* **Objective:** Build an actuarial life pricing, reserving and profit-testing model using official UN WPP 2024 Indian mortality tables to price term assurance and quantify the mortality–longevity natural hedge.
* **Highlights:**
  * Constructed a dynamic single-age Indian life table (ages 0–100) across four benchmark mortality years for Male and Female lives alongside an Age-60 Immediate Annuity check.
  * Priced a **25-year Level Term Assurance** contract, contrasting break-even Equivalence rates against Goal-Seeked commercial rates, prospective reserves, New Business Strain, NPV, IRR and Payback.
  * Benchmarked interest, longevity and empirical pandemic stress scenarios alongside gender rate differentials across opposing term and annuity exposures.

---

### 3️⃣ Parametric Monsoon Rainfall Backtest (R + Excel)

* **Tools & Techniques:** R (`dplyr`, `read.csv`, `filter`, `mutate`, `group_by`, `summarise`, `case_when`), Excel (`AVERAGEIF`, `COUNTIFS`, `SUMIF`, `INDEX/MATCH`, `STDEV.S`, charts), Burning-Cost Ratemaking and Rate-on-Line Pricing.
* **Objective:** Develop an actuarial weather-index backtest and pricing model to structure a tiered drought cover, test trigger sensitivity and quantify geographic portfolio pooling benefits.
* **Highlights:**
  * Processed **30 years** of IMD June–September monsoon data across **3 Indian subdivisions** to backtest a 3-tier per-hectare deficit payout schedule.
  * Priced regional covers via burning-cost ratemaking with volatility and expense loadings, comparing standalone subdivision volatility against a pooled multi-region portfolio.
  * Evaluated correlated drought tail risk and attachment-threshold sensitivity across tighter and wider payout schedules to assess aggregate stop-loss reinsurance needs.

---

### 4️⃣ Health Insurance Risk Assessment (R)

* **Tools & Techniques:** Base R (`read.csv`, `factor`, `tapply`, `t.test`, `aov`, `TukeyHSD`, `chisq.test`, `lm`, `glm`, custom visualisations), Statistical Inference, Interaction OLS and Gamma GLM (Log Link).
* **Objective:** Conduct a statistical risk assessment and claim severity pricing analysis to isolate primary cost drivers, test compounding interactions and benchmark a multiplicative Gamma GLM.
* **Highlights:**
  * Profiled **1,338 individual policyholder records** with IQR outlier screening and a three-test hypothesis suite (Welch t-test, One-Way ANOVA with Tukey HSD and Chi-Square).
  * Advanced from Baseline OLS to an Interaction OLS (`bmi * smoker`, dropping insignificant `sex`) and a log-link Gamma GLM generating multiplicative rating relativities.
  * Benchmarked all three specifications side by side on AIC, response-scale RMSE and MAE, paired with labelled residual diagnostic grids.

---

### 5️⃣ Marine Liability Pricing Model (Excel)

* **Tools & Techniques:** Excel (`INDEX/MATCH`, `SUMIFS`, `COUNTIFS`, `MIN`, `IF`, dynamic PivotTables, linked Slicers, charts), Experience Rating, Inflation Trending, Exposure-Weighted Burning Cost and Large-Loss Loading.
* **Objective:** Develop a commercial marine liability experience-rating and renewal pricing model incorporating dynamic inflation trending, exposure-weighted burning cost and two-way sensitivity testing.
* **Highlights:**
  * Trended **100 historical marine liability claims** across fleet Gross Tonnage exposure to renewal cost levels, netting deductibles and applying per-claim policy limits.
  * Separated attritional claims from catastrophic pollution losses to derive an exposure-weighted burning cost alongside an explicit return-period large-loss load.
  * Contrasted Markup Basis against Standard Actuarial Gross-Up renewal premiums, paired with interactive claims diagnostics and a two-way severity and return-period sensitivity matrix.

---

### 6️⃣ IBNR Reserving Model (Excel)

* **Tools & Techniques:** Excel (`SUMIFS`, `INDEX/COUNT`, `AVERAGE`, `SUMPRODUCT`, `IF`, `ROUND`, executive charts), Paid Loss Triangulation, Chain-Ladder, Expected Loss Ratio and Bornhuetter-Ferguson Reserving.
* **Objective:** Develop a fully formula-driven commercial auto loss reserving and IBNR valuation model using historical NAIC Schedule P paid claims data from the CAS Loss Reserving Database.
* **Highlights:**
  * Transformed **10 accident years** of historical Schedule P paid claims into a dynamic cumulative development triangle with automated diagonal extraction.
  * Calibrated age-to-age link ratios, benchmarked simple versus volume-weighted development factors and derived cumulative development factors and payout patterns.
  * Evaluated Chain-Ladder, Expected Loss Ratio and Bornhuetter-Ferguson reserves side by side alongside an a priori ELR sensitivity grid and live reconciliation tie-outs.
