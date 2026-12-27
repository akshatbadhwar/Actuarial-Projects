# 📘 Parametric Rainfall Insurance Backtest Model (R + Excel)

This project involves developing an actuarial weather-index backtest and pricing model using **R and Excel**. It processes **30 years** of India Meteorological Department (IMD) monsoon data across three Indian subdivisions to price a **tiered drought cover**, test trigger sensitivity and quantify **geographic portfolio pooling** benefits.

## 🔍 Problem Statement

Traditional indemnity-based crop insurance suffers from **delayed loss assessments** and high administrative costs during droughts. Index-based covers pay automatically when an **objective meteorological threshold** is breached, but require rigorous historical backtesting to ensure **actuarial soundness, fair pricing and capital adequacy**.

This project focused on:

* Extracting, filtering and aggregating 30 years of historical seasonal observations (1988–2017) using R

* Designing a 3-tier deficit payout schedule per hectare

* Backtesting 90 region-year records across Saurashtra & Kutch, Gujarat Region and Madhya Maharashtra

* Pricing regional covers via burning-cost ratemaking with volatility and expense loadings

* Quantifying diversification benefits and tail-risk exposure across a 3,000-hectare pooled portfolio

## 📝 Key Features

* **R Data Extraction & Preprocessing:** Ingested raw monthly precipitation records in R using base R and `dplyr` to filter the 1988–2017 window and target territories, sum June–September (JJAS) totals, validate deficit logic and export structured CSV tables for Excel.

* **Contract Term Sheet & Payout Structure:** Structured a ₹25,000/ha Sum Insured cover across 1,000 ha per region (₹7.50 crore total exposure) with three severity bands: Moderate (65%–80% of normal: 32% / ₹8,000), Severe (50%–65%: 64% / ₹16,000) and Extreme (<50%: 100% / ₹25,000).

* **Historical Backtesting Engine:** Built a dynamic 90-row Excel ledger computing 30-year baselines, percentage of normal precipitation, automated tier classification, annual claims and regional loss ratios.

* **Burning-Cost Pricing & Pooling Summary:** Priced individual and combined portfolios using a 15% volatility load and 15% expense/profit margin, visualised through two embedded charts (*Regional Burning Cost vs. Gross Premium* and *Pooled Annual Loss Ratio, 1988–2017*).

* **Trigger Sensitivity Analysis:** Evaluated premium elasticity across Tighter (75%/60%/45%), Base Case (80%/65%/50%) and Wider (85%/70%/55%) attachment schedules to compare affordability against protection depth.

## 📐 Key Actuarial & Pricing Formulae

* **Seasonal Rainfall Index:** $\text{JJAS}_{r,t} = \text{Jun} + \text{Jul} + \text{Aug} + \text{Sep};\quad \%\text{ of Normal}_{r,t} = \frac{\text{JJAS}_{r,t}}{\text{30-Yr Mean JJAS}_r}$

* **Pure Burning Cost:** $\text{Burning Cost}_r = \frac{1}{30}\sum_{t=1988..2017} \text{Payout}_{r,t}$

* **Gross Commercial Premium:** $\text{Risk-Loaded Cost}_r = \text{BC}_r \times (1 + 0.15);\quad \text{Gross Premium}_r = \frac{\text{Risk-Loaded Cost}_r}{1 - 0.15}$

* **Rate-on-Line (RoL):** $\text{RoL}_r = \frac{\text{Gross Premium}_r}{\text{Sum Insured per Ha (₹25,000)}}$

* **Pooled Annual Loss Ratio:** $\text{Pooled LR}_t = \frac{\sum_r (\text{Payout}_{r,t} \times 1{,}000\text{ ha})}{\sum_r (\text{Gross Premium}_r \times 1{,}000\text{ ha})}$

## 📊 Tools & Techniques

* **R:** `dplyr`, `read.csv()`, `write.csv()`, `filter()`, `mutate()`, `group_by()`, `summarise()` and `case_when()`

* **Excel:** Multi-tab workbook modelling, `AVERAGEIF`, `COUNTIFS`, `SUMIF`, `INDEX/MATCH`, nested `IF`, `STDEV.S`, `MAX` and embedded charts

* **Statistical Methods:** Empirical backtesting, frequency analysis, sample standard deviation and multi-region volatility pooling

* **Actuarial Framework:** Parametric insurance design, burning-cost ratemaking, volatility risk loading, Rate-on-Line pricing and sensitivity testing

## 📈 Key Insights

* **Regional Risk Differentiation:** Saurashtra & Kutch recorded the highest payout frequency (11/30 years; 36.7%) and gross rate (₹7,711.76/ha; 30.85% RoL), versus Gujarat Region (10/30 years; ₹4,329.41/ha; 17.32% RoL) and Madhya Maharashtra (5/30 years; ₹2,164.71/ha; 8.66% RoL).

* **Geographic Diversification Benefit:** Combining equal exposures across all three territories lowered annual loss ratio standard deviation to 94.9%—below every individual book: Saurashtra & Kutch (112.4%), Gujarat Region (114.8%) and Madhya Maharashtra (179.0%).

* **Tail Risk & Reinsurance Implications:** Correlated deficits—peaking in 1999 (₹4.10 crore; 288.6% pooled LR) and 2000 (₹4.00 crore; 281.6%) against ₹1.42 crore pooled premium—demonstrated the need for aggregate stop-loss reinsurance.

* **Attachment Sensitivity Trade-offs:** Tightening thresholds to 75%/60%/45% cut gross premiums by 25.0%–33.3%, whereas widening them to 85%/70%/55% raised premiums by 28.1%–50.0% across regions.

* **Low-Frequency Volatility Asymmetry:** Despite having the lowest burning cost (₹1,600/ha) and fewest claim years (5/30), Madhya Maharashtra exhibited the highest standalone volatility (179.0% SD) and steepest single-year spike (739.1% in 2015), showing how thin-premium covers face sharp relative shocks.