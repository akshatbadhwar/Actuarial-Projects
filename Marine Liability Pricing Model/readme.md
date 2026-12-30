# 📘 Motor Insurance Pricing Model (Excel)

This project develops an end-to-end, fully formula-driven motor insurance pricing and portfolio stress-testing model in **Excel**. Using a portfolio of **200 individual motor insurance policies** totalling **₹5.59 Cr** in Insured Declared Value (IDV), it implements a transparent multiplicative frequency–severity rating engine, live scenario controls and automated portfolio reconciliation.

## 🔍 Problem Statement

General insurance motor portfolios require transparent, risk-sensitive pricing to balance competitive rate adequacy against underwriting solvency. Flat-rate pricing or incomplete rating structures underprice high-risk segments and expose underwriting margins when claim frequency or repair costs surge. Actuarial motor pricing requires **formula-driven multiplicative relativities, fixed-premium stress testing and automated reconciliation** to ensure defensible rate setting.

This project focused on:

* Structuring a clean, auditable Excel workbook separating raw policy inputs, actuarial assumptions, policy-level pricing calculations and executive reporting

* Building a policy-level multiplicative frequency–severity engine across 200 policies (₹5.59 Cr IDV) driven entirely by dynamic lookup tables

* Incorporating both geographic risk (Location) and prior loss experience (Claims History) relativities to derive risk-differentiated technical premiums at a 70.0% target Loss Ratio

* Implementing an interactive scenario selector alongside a 5-scenario stress matrix holding Base Technical Premium fixed to quantify underwriting margin resilience under claims shocks

* Delivering dynamic segment breakdowns across Geography, Claims History and Age Band, paired with an automated portfolio reconciliation check

## 📝 Key Features

* **Structured Workbook Architecture:** Cleanly separates `Dashboard`, `Assumptions & Scenarios`, `Pricing Model` and `Policy Data` with 2,800 live policy-level formulas, colour-coded inputs and zero formula errors.

* **Multiplicative Rating Engine:** Dynamically maps Location relativities (`Urban 1.20×`, `Rural 0.90×`) and Claims History relativities (`0: 1.00×`, `1: 1.25×`, `2: 1.50×`) onto a `5.0%` Base Frequency and `40.0%` IDV Severity.

* **Interactive Scenario & Stress Framework:** Combines a live scenario dropdown for real-time portfolio toggling with a side-by-side 5-scenario stress matrix testing Frequency, Severity, Combined and Severe shocks against fixed inception premiums.

* **Dynamic Segment Analytics & Audit Control:** Profiles Policies, IDV, Expected Claims, Technical Premium, Average Premium and Loss Ratio across Geography, Claims History and Age Band, verified by an automated portfolio reconciliation check.

* **Executive Visual Suite:** Features three data-labelled charts in a cohesive slate, teal and terracotta palette—Portfolio Cost & Profit Breakdown, Combined Ratio Across Stress Scenarios (highlighting breakeven breaches) and Average Technical Premium by Claims History.

## 📐 Key Actuarial Formulae

* **Combined Multiplicative Risk Relativity:** $`R_i = R_{\text{Location}(i)} \times R_{\text{Claims}(i)}`$

* **Base Expected Claims (Pure Risk Premium):** $`E[C_i] = f_0 \cdot R_i \cdot (s \cdot \text{IDV}_i)`$

* **Technical Premium & Expense Loading:**

  ```math
  P_i = \frac{E[C_i]}{\text{LR}_{\text{target}}}; \qquad E_i = P_i \cdot e; \qquad m_{\text{target}} = 1 - \text{LR}_{\text{target}} - e
  ```

* **Stressed Claims & Underwriting Profit (Fixed Inception Premium):**

  ```math
  C_i^{\text{stress}} = E[C_i](1 + \Delta_f)(1 + \Delta_s); \qquad \Pi_i = P_i - C_i^{\text{stress}} - E_i
  ```

* **Portfolio Loss Ratio & Combined Ratio:**

  ```math
  \text{LR} = \frac{\sum_{i=1}^{n} C_i}{\sum_{i=1}^{n} P_i}; \qquad \text{CR} = \frac{\sum_{i=1}^{n} C_i + \sum_{i=1}^{n} E_i}{\sum_{i=1}^{n} P_i}
  ```

## 📊 Tools & Techniques

* **Excel:** Fully formula-driven modelling using `INDEX`/`MATCH`, `SUMIF`, `COUNTIF`, `IFS`, `Data Validation` dropdowns and structured cross-sheet linking.

* **Actuarial GI Pricing:** Frequency–severity pure premium decomposition, multiplicative rating relativities, target loss-ratio gross-up and expense/profit margin structuring.

* **Scenario & Stress Testing:** Live interactive shock selection and fixed-premium stress testing across single-factor, combined and severe claims-inflation scenarios.

* **Model Governance & Reporting:** Strict separation of inputs, calculation engine and outputs, automated portfolio reconciliation checks, colour-coded assumption styling and executive charts.

## 📈 Key Insights

* **Base Case Portfolio Adequacy:** Across 200 policies (₹5,59,30,792 total IDV), the model generates **₹20,70,838** (₹20.71L) Technical Premium against **₹14,49,587** (₹14.50L) Expected Claims (**70.0%** LR) and **₹4,14,168** (₹4.14L) Expenses (**20.0%**), yielding **₹2,07,084** (₹2.07L) Underwriting Profit (**90.0%** CR).

* **Geographic Risk Differentiation:** Urban policies (*n* = 98; ₹2.69 Cr IDV) generate **₹11,42,075** in Technical Premium at an average of **₹11,654** per policy vs. **₹9,106** for Rural (*n* = 102; ₹2.90 Cr IDV)—a **+28.0%** average premium differential reflecting higher urban loss frequency.

* **Monotonic Claims-History Pricing:** Average Technical Premium rises steadily from **₹8,457** (0 claims, *n* = 73) to **₹10,324** (1 claim, *n* = 60) and **₹12,448** (2 claims, *n* = 67; **+47.2%** vs. claim-free), while every segment maintains an actuarially balanced **70.0%** Loss Ratio with full portfolio reconciliation.

* **Unrated Age Band Exposure:** Average Technical Premium remains nearly flat across Age Bands (**₹10,413** for `18-29`, **₹10,470** for `30-49`, **₹10,240** for `50-70`), confirming driver age is unrated and represents a natural next-phase GLM rating candidate once actual claims experience is collected.

* **Underwriting Margin Sensitivity:** Standalone `+10%` Frequency or Severity shocks raise Combined Ratio to **97.0%**, cutting profit **70.0%** (₹2,07,084 → **₹62,125**). Combined (`+10%/+10%`) breaches breakeven (**104.7%** CR; **−₹97,329**), and Severe (`+20%/+15%`) hits **116.6%** CR (**−₹3,43,759**)—highlighting thin 10% buffers against joint claims inflation.