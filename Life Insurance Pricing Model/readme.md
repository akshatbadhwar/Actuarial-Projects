# 📘 IBNR Reserving Model (Excel)

This project develops an end-to-end, fully formula-driven commercial auto loss reserving and IBNR valuation model in **Excel**. Using historical NAIC Schedule P paid claims data from the Casualty Actuarial Society (CAS) Loss Reserving Database for **Employers Mutual Co. of Des Moines (GRCODE 620)** across **10 accident years (1988–1997)** and **\$553,119** (`$000`) in cumulative net earned premium, it implements dynamic paid development triangles, volume-weighted link ratios, Chain-Ladder and Bornhuetter-Ferguson reserving, and a priori Expected Loss Ratio (ELR) sensitivity testing as of **December 31, 1997**.

---

## 🔍 Problem Statement

Commercial auto liability portfolios experience multi-year claim settlement lags driven by bodily injury litigation, medical cost inflation and delayed claim reporting. Relying solely on cumulative paid-to-date losses understates true liabilities, while pure multiplicative projections can overreact to early-lag volatility in immature accident years. Actuarial reserving requires **structured loss development triangles, credibility-weighted development factors and blended reserving methodologies** to establish defensible IBNR provisions.

This project focused on:

- Structuring a clean, auditable reserving architecture separating raw Schedule P claims data, dynamic loss triangles, link-ratio calibration, reserving calculations and executive reporting
- Aggregating 55 observed cumulative paid loss records (`$298,630` total latest paid across 1988–1997, in `$000`) into a 10×10 accident-year by development-lag triangle
- Calibrating Age-to-Age Link Ratios across lags `12–24` to `108–120` months, contrasting Simple Average vs. Volume-Weighted LDFs and deriving Cumulative Development Factors (CDFs) and implied `% Paid` patterns
- Projecting ultimate claims and IBNR reserves side by side under the Chain-Ladder (CL), Expected Loss Ratio (ELR) and Bornhuetter-Ferguson (BF) methods using a dynamically derived `68.5%` a priori ELR
- Implementing a `±5%` a priori ELR sensitivity grid (`63.5%`, `68.5%`, `73.5%`) and live reconciliation tie-outs to quantify assumption risk and verify reserve integrity

---

## 📝 Key Features

- **Dynamic Paid Development Triangle:** Transforms 55 historical Schedule P records into a live 10×10 cumulative paid claims triangle (`12 Mo` to `120 Mo`) with automated diagonal extraction for latest valuation-date paid losses (`$298,630` in `$000`).
- **Link-Ratio & Development Pattern Engine:** Computes all 45 individual age-to-age link ratios, benchmarks Simple Average (`2.003` at `12–24`) against Volume-Weighted Selected LDFs (`1.991` at `12–24` down to `1.000` at `108–120`), incorporates an editable `1.000` tail factor and derives CDFs (`3.961` at `12 Mo`) and `% Paid` (`25.2%` to `100.0%`).
- **Multi-Method Reserving Comparison:** Evaluates Chain-Ladder (`$99,779` IBNR; `72.0%` Ultimate LR), Expected Loss Ratio (`$379,139` Ultimate) and Bornhuetter-Ferguson (`$87,515` IBNR; `69.8%` Ultimate LR) in parallel for every accident year, anchoring the a priori ELR (`68.5%`) to the volume-weighted CL loss ratio of the five mature accident years (1988–1992).
- **ELR Sensitivity & Governance Controls:** Tests BF reserve responsiveness across `-5%` (`63.5%`), Base (`68.5%`) and `+5%` (`73.5%`) a priori ELR scenarios, backed by automated reconciliation tie-out checks confirming Paid + IBNR equals Ultimate across both methods.
- **Executive Visual Suite:** Features five live-linked KPI cards and three clean charts in a cohesive navy and slate palette—*IBNR Reserve by Accident Year (CL vs. BF)*, *Ultimate Loss Ratio by Accident Year* and *Total BF IBNR Sensitivity*.

---

## 📐 Key Actuarial Formulae

- **Age-to-Age & Volume-Weighted LDF:**

  ```math
  f_{i,j} = \frac{C_{i,j+1}}{C_{i,j}}; \qquad \hat{f}_j^{\text{wtd}} = \frac{\sum_{i=1}^{n-j} C_{i,j+1}}{\sum_{i=1}^{n-j} C_{i,j}}
  ```

- **Cumulative Development Factor (CDF) & Implied % Paid:**

  ```math
  \text{CDF}_j = \left[\prod_{k=j}^{n-1} \hat{f}_k\right] \cdot f_{\text{tail}}; \qquad p_j = \frac{1}{\text{CDF}_j} \qquad (\text{at 12 Mo: } \text{CDF} = 3.961,\; p_1 = 25.2\%)
  ```

- **Chain-Ladder (CL) Ultimate & IBNR Reserve:**

  ```math
  \hat{U}_i^{\text{CL}} = C_i^{\text{latest}} \cdot \text{CDF}_{d_i}; \qquad \text{IBNR}_i^{\text{CL}} = \hat{U}_i^{\text{CL}} - C_i^{\text{latest}} = C_i^{\text{latest}}\left(\text{CDF}_{d_i} - 1\right)
  ```

- **Expected Loss Ratio (ELR) & Bornhuetter-Ferguson (BF) Reserve:**

  ```math
  \hat{U}_i^{\text{ELR}} = \text{EP}_i \cdot \text{ELR}; \qquad \text{IBNR}_i^{\text{BF}} = \hat{U}_i^{\text{ELR}}\left(1 - \frac{1}{\text{CDF}_{d_i}}\right); \qquad \hat{U}_i^{\text{BF}} = C_i^{\text{latest}} + \text{IBNR}_i^{\text{BF}}
  ```

- **A Priori ELR Sensitivity (BF Portfolio IBNR under Shock ΔELR = ±5%):**

  ```math
  \text{IBNR}^{\text{BF}}(\text{ELR} + \Delta) = \sum_{i=1988}^{1997} \text{EP}_i\,(\text{ELR} + \Delta)\left(1 - \frac{1}{\text{CDF}_{d_i}}\right)
  ```

---

## 📊 Tools & Techniques

- **Excel:** Fully formula-driven modelling using `SUMIFS`, `INDEX/COUNT`, `AVERAGE`, `SUMPRODUCT`, `IF`, `ROUND` and structured cross-sheet linking with zero volatile functions or hardcoded outputs.
- **Actuarial GI Reserving:** Paid loss development triangulation, volume-weighted vs. simple-average link-ratio selection, tail-factor governance, Chain-Ladder projection, Expected Loss Ratio benchmarking and Bornhuetter-Ferguson credibility blending.
- **Sensitivity & Assumption Testing:** Live a priori ELR stress testing (`-5%`, Base, `+5%`) isolating reserve responsiveness to prior loss ratio assumptions across immature accident years.
- **Model Governance & Reporting:** Strict separation of raw Schedule P data, triangulation, factor calibration, reserving engine and executive reporting, colour-coded assumption cells, live tie-out checks and full formula reconciliation.

---

## 📈 Key Insights

- **Reserve Adequacy (All Figures in \$000):** Against **\$553,119** in net earned premium and **\$298,630** in paid claims (54.0% paid-to-date loss ratio), Chain-Ladder projects **\$99,779** in IBNR (**\$398,409** Ultimate; 72.0% LR), whereas Bornhuetter-Ferguson projects **\$87,515** in IBNR (**\$386,145** Ultimate; 69.8% LR).
- **Bornhuetter-Ferguson Stabilization:** Blending actual paid emergence with the **68.5%** mature-year a priori ELR reduces total IBNR by **\$12,264 (-12.3%)** vs. Chain-Ladder—preventing early paid fluctuations from being leveraged by high early-lag CDFs (`3.961` at 12 Mo).
- **Severe Recent-Year Reserve Concentration:** The three most recent accident years (1995–1997) account for **\$91,719 (91.9%)** of total CL IBNR and **\$79,320 (90.6%)** of total BF IBNR; on 1997 alone (`25.2%` paid), BF trims projected IBNR by **\$8,043** (`$48,450 → $40,407`) and moderates Ultimate LR from **82.2%** to **72.0%**.
- **Rapid Commercial Auto Settlement Pattern:** Paid claims reach **50.3%** of ultimate by 24 months, **87.9%** by 48 months and **98.0%** by 72 months, with development virtually complete by 108 months (`108–120` LDF = `1.000`), supporting a neutral `1.000` tail factor.
- **A Priori ELR Sensitivity:** Each **±5 percentage point** shift in the a priori ELR (`63.5%` to `73.5%`) moves total BF IBNR symmetrically by **±\$6,384 (±7.3%)**—ranging from **\$81,132** (Low) to **\$93,899** (High)—demonstrating that even under the +5% stress case, BF remains below the unadjusted Chain-Ladder estimate (`$99,779`).