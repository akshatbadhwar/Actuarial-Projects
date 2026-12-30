# 📘 Marine Liability Pricing Model (Excel)

This project develops an end-to-end, fully formula-driven commercial marine liability experience-rating and renewal pricing model in **Excel**. Using a historical portfolio of **100 marine liability claims** across **265.59M Gross Tonnage (GT)** of cumulative fleet exposure (2018–2023), it implements dynamic claims inflation trending, exposure-weighted burning cost pricing, large-loss loading, interactive claims diagnostics and 2-way rate sensitivity testing for the **2024 renewal (40.00M GT)**.

---

## 🔍 Problem Statement

Commercial marine liability portfolios face volatile claim severities, multi-year claims inflation and infrequent but high-impact catastrophe or pollution losses. Simple unweighted averages or unadjusted historical incurred figures distort renewal rates and obscure tail risk. Actuarial experience rating requires **inflation-adjusted loss trending, exposure-weighted burning cost analysis and transparent large-loss loading** to produce defensible renewal premiums.

This project focused on:

- Structuring a clean, auditable pricing architecture separating raw claims data, actuarial assumptions, technical rate calculations and executive reporting
- Trending 100 historical claims (`$57,810,235` raw incurred) to 2024 cost levels via cumulative annual inflation indices, netting policy deductibles and applying per-claim policy limits
- Segmenting claims at a `$1,000,000` threshold into 99 attritional claims (`$58,030,604`) and 1 large loss (`$5,253,947`) to isolate baseline burning cost from tail volatility
- Deriving an exposure-weighted burning cost (`$0.2185/GT`) vs. an unweighted 6-year average reference, and contrasting Markup Basis pricing against Standard Actuarial Gross-Up (60.0% Target Loss Ratio)
- Implementing a 2-way sensitivity matrix across Attritional Severity Shocks (`0%`–`+15%`) and Large Loss Return Periods (`1-in-10` to `1-in-30 yr`), paired with multi-dimensional loss diagnostics

---

## 📝 Key Features

- **End-to-End Loss Adjustment Pipeline:** Grosses up incurred claims by deductibles (`$2,861,596`), applies cumulative annual inflation indices (`1.2053` in 2018 to `1.0300` in 2023), nets retentions and caps claims at policy limits—capturing `$77,377` of post-inflation capping relief across `CLM-00018` and `CLM-00035`.
- **Exposure-Weighted Burning Cost Engine:** Weights historical attritional capped losses across 265.59M GT of cumulative exposure (`$0.2185/GT`) to project 2024 Attritional Pure Premium (`$8,739,878`), benchmarked directly against an unweighted simple-average reference (`$8,841,969`).
- **Large-Loss Separation & Dual Commercial Pricing:** Isolates `CLM-00100` (27 Dec 2022, `$5,253,947`) over a 1-in-20 year return period (`$262,697` load) and presents both Markup Basis (`$12,873,683`) and Standard Actuarial Gross-Up (`$15,004,292`) renewal premiums side by side.
- **Interactive Claims Diagnostics & Sensitivity Grid:** Combines filterable portfolio breakdowns across Claim Type, Loss Location, Cause of Loss and Claim Status with a live 12-cell 2-way sensitivity matrix testing severity inflation against tail return periods.
- **Executive Visual Suite:** Features five live-linked KPI cards, two clean single-series charts in a cohesive slate and muted teal palette—*Attritional Burning Cost ($/GT)* and *Total Capped Losses (By Claim Type)*—and concise actuarial takeaways.

---

## 📐 Key Actuarial Formulae

- **Gross & Capped Net Adjusted Claim:** $`G_i = I_i + D_i; \quad C_i^{\text{cap}} = \min(G_i \cdot f_{\text{inf}}(t_i) - D_i, L_i)`$
- **Exposure-Weighted Attritional Burning Cost (< \$1M, *n* = 99):**

  ```math
  \text{BC}_{\text{wtd}} = \frac{\sum_{t=2018}^{2023} C_{t,\text{attr}}^{\text{cap}}}{\sum_{t=2018}^{2023} E_t} = \frac{\$58{,}030{,}604}{265{,}590{,}000\text{ GT}} = \$0.2185/\text{GT}
  ```

- **2024 Attritional Pure Premium & Large Loss Loading:**

  ```math
  \text{PP}_{\text{attr}} = \text{BC}_{\text{wtd}} \cdot E_{2024}; \qquad \text{LL}_{\text{load}} = \frac{C_{\text{large}}^{\text{cap}}}{T_{\text{return}}}; \qquad \text{RP} = \text{PP}_{\text{attr}} + \text{LL}_{\text{load}}
  ```

- **Final Renewal Premium — Markup vs. Standard Actuarial Gross-Up:**

  ```math
  P_{\text{markup}} = \text{RP}(1 + e)(1 + m); \qquad P_{\text{gross-up}} = \frac{\text{RP}}{1 - e - m - c}
  ```

- **2-Way Sensitivity Premium (Markup Basis, Severity Shock $`\Delta_s`$ & Return Period *T*):**

  ```math
  P(\Delta_s, T) = \left[\text{PP}_{\text{attr}}(1 + \Delta_s) + \frac{C_{\text{large}}^{\text{cap}}}{T}\right](1 + e)(1 + m)
  ```

---

## 📊 Tools & Techniques

- **Excel:** Fully formula-driven modelling using `INDEX/MATCH`, `SUMIFS`, `COUNTIFS`, `MIN`, `IF`, dynamic PivotTables, linked Slicers and structured cross-sheet linking with zero volatile functions.
- **Actuarial GI Experience Rating:** Historical loss trending to renewal cost levels, deductible and policy-limit application, attritional vs. large-loss separation, exposure-weighted burning cost and commercial loading structures.
- **Sensitivity & Tail Analysis:** 2-way rate sensitivity testing across attritional severity inflation (`0%`, `+6%`, `+10%`, `+15%`) and large-loss return-period assumptions (`1-in-10`, `1-in-20`, `1-in-30 yr`).
- **Model Governance & Reporting:** Strict separation of inputs, calculation engine, exploratory diagnostics and executive reporting, colour-coded assumption styling and full formula reconciliation (785 live formulas, zero errors).

---

## 📈 Key Insights

- **Renewal Rate Adequacy (40.00M GT):** Exposure-weighted burning cost (`$0.2185/GT`) yields **\$8,739,878** in Attritional Pure Premium plus **\$262,697** in Large Loss Loading (`$5,253,947 ÷ 20 yr`), giving a **2024 Total Risk Premium of \$9,002,575** (**\$12,873,683** Markup Basis vs. **\$15,004,292** Standard Gross-Up at a 60.0% Target Loss Ratio).
- **Exposure Weighting vs. Simple Average:** Weighting by fleet tonnage reduces the Risk Premium by **\$102,092** (`$9,002,575` vs. `$9,104,667` unweighted) and the Markup premium by **\$145,991** (`$12,873,683` vs. `$13,019,673`), correcting for higher burning costs in lower-exposure years (2020–2021).
- **Peril & Geographic Concentration:** Across **\$63,284,551** in total capped losses (*n* = 100), **Environmental Pollution** is the top claim type (**\$18,862,483**; 29.8%, 22 claims) and **Atlantic Ocean** is the highest-loss region (**\$19,512,145**; 30.8%, 23 claims), driven in part by `CLM-00100` (27 Dec 2022, `$5,253,947`, 8.3% of total losses).
- **Reserve & Litigation Caveat:** **35% of claims** (26 Open, 9 In Litigation) representing **\$25,383,744 (40.1% of capped losses)** remain unresolved; because no loss development triangles or IBNR loads are available, ultimate incurred losses may develop upward, particularly for 2022–2023.
- **Rate Sensitivity & Tail Risk:** A `+6%` attritional severity shock lifts the Markup renewal premium by **+5.8%** (`$12,873,683 → $13,623,564`), while a `+15%` shock combined with a 1-in-10 year large-loss assumption pushes it to **\$15,124,044 (+17.5%)**—highlighting sensitivity to severity inflation and thin single-event tail data.