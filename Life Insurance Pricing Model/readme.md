# 📘 Life Insurance Pricing Model (Excel)

This project develops an end-to-end actuarial life pricing, reserving and profit-testing model in **Excel**. Using official **UN World Population Prospects (WPP) 2024** Indian single-age mortality tables (1950–2023), it prices a **25-year ₹1 Crore Level Term Assurance**, contrasts theoretical Equivalence pricing against commercial profit-tested rates and quantifies the **mortality–longevity natural hedge** under pandemic and interest shocks.

## 🔍 Problem Statement

Equivalence Principle ratemaking balances expected premiums and benefits at a valuation interest rate, but overlooks shareholder capital costs (Risk Discount Rate), renewal expense inflation and early-year **New Business Strain**. Commercial life pricing requires deterministic cash-flow profit testing and stress analysis to ensure **actuarial soundness, target profitability and solvency resilience**.

This project focused on:

* Constructing a dynamic single-age Indian life table (ages 0–100) across four benchmark years (1950, 1990, 2021 COVID and 2023) for Male and Female lives

* Calculating Net, Gross Equivalence and UDD monthly instalment premiums for a 30-year-old policyholder

* Projecting 25-year prospective net premium reserves ($`{}_tV`$) and annual cash flows under a 10% Risk Discount Rate and 4.5% expense inflation

* Calibrating a commercial annual rate for a 10% Profit Margin while measuring Year-1 strain, IRR and Payback Period

* Testing yield, longevity and 2021 pandemic shocks across both protection and an Age-60 Immediate Annuity ($`a_{60}`$) check

## 📝 Key Features

* **Dynamic Life Table Engine:** Computes full life-table functions ($`q_x`$, $`p_x`$, $`l_x`$, $`d_x`$, $`\mu_{x+0.5}`$, $`e_x`$) driven by live Sex and Year selectors via `INDEX/MATCH`, alongside an integrated $`a_{60}`$ annuity benchmark.

* **Equivalence & Commercial Ratemaking:** Prices the base cover at 6.5% valuation interest with front-loaded acquisition (45% + ₹2,500) and renewal (4% + ₹500) expenses, contrasting break-even Equivalence (₹34,770/yr) against Goal-Seeked commercial pricing (₹39,904/yr).

* **Reserving & Profit-Testing Ledger:** Feeds prospective reserves (peaking at ₹2,18,801 at $`t = 15`$) into a 25-year cash-flow schedule computing Profit Vector, Profit Signature, NPV, Profit Margin, IRR (with 0.00 audit check) and Payback metrics.

* **Stress Testing & Natural Hedge Matrix:** Benchmarks five fixed-premium scenarios (Base, Interest ±100 bps, Longevity −20% $`q_x`$ and empirical 2021 mortality) plus a Male vs. Female comparison to capture opposing term and annuity exposures.

* **Executive Dashboard:** Centralises live assumption controls, five summary KPIs and four embedded charts (*Male Mortality Shift (1950–2023)*, *Prospective Reserve Trajectories*, *Emerging Profit Signature* and *Stress-Test Sensitivity*).

## 📐 Key Actuarial & Pricing Formulae

* **Equivalence Gross Annual Premium (G):**

```math
G = \frac{(S + E_{\text{clm}}) A^{1}_{30:25} + E_{\text{init}} + E_{\text{ren}}(\ddot{a}_{30:25} - 1)}{(1 - e_{\text{ren}})\ddot{a}_{30:25} - (e_{\text{init}} - e_{\text{ren}})}
```

* **Monthly Annuity-Due (UDD Approximation):** $`\ddot{a}^{(12)}_{x:n} \approx \ddot{a}_{x:n} - \frac{11}{24}\left(1 - v^n \, {}_np_x\right)`$

* **Prospective Net Premium Reserve ($`{}_tV`$):** $`{}_tV = S \cdot A^{1}_{x+t:n-t} - P \cdot \ddot{a}_{x+t:n-t}`$

* **Profit Signature & Profit Margin:** $`\text{PS}_t = {}_{t-1}p_x \cdot \text{Pr}_t`$;

```math
\text{Profit Margin} = \frac{\sum_{t=1}^{25} \text{PS}_t (1 + \text{RDR})^{-t}}{\text{EPV(Gross Premiums at RDR)}}
```

* **Complete Life Expectancy & Age-60 Annuity:** $`\mathring{e}_0 = \sum_{t=1}^{100} \frac{l_t}{l_0} + 0.5; \quad a_{60} = \sum_{t=1}^{40} v^t \frac{l_{60+t}}{l_{60}}`$

## 📊 Tools & Techniques

* **Excel:** Multi-tab macro-free modelling, `INDEX/MATCH`, `SUMPRODUCT`, `IRR`, `IFERROR`, `Goal Seek`, `Data Validation` and dynamic charts

* **Actuarial Modelling (CM1):** Single-age life tables, UDD fractional-annuity adjustment, Equivalence ratemaking, prospective reserving and deterministic profit testing

* **Profitability & Capital Metrics:** NPV, Profit Margin, IRR (verified via NPV-at-IRR = 0.00), Payback Period, Discounted Payback and New Business Strain

* **Risk & Scenario Analysis:** Historical mortality shifts (1950–2023), gender rate differentiation, interest-rate sensitivity (±100 bps) and pandemic stress testing

## 📈 Key Insights

* **Equivalence vs. Commercial Gap:** Break-even pricing (₹34,770/yr) yields a **−1.66% Profit Margin** (−₹5,654 NPV) once a 10% RDR and 4.5% expense inflation apply; achieving ~10% margin requires a **+14.8% uplift to ₹39,904/yr** (₹39,054 NPV; 50.26% IRR).

* **New Business Strain & Reserve Curve:** Front-loaded acquisition costs generate Year-1 strain of **−₹12,938**, turning cash-flow positive in Year 3 (Year 4 discounted) while the net premium reserve peaks at **₹2,18,801** at duration 15.

* **2021 Pandemic Stress Impact:** Substituting 2021 Indian mortality cuts Term Margin from +9.99% to **−25.59%** (−₹99,217 NPV) and raises break-even rates +45.5% (to ₹50,582), while reducing $`a_{60}`$ annuity liability by **−10.6%** (10.32 to 9.23).

* **Natural Hedge vs. Yield Risk:** A −20% longevity improvement lifts Term Margin to **+25.16%** (₹98,729 NPV) while raising $`a_{60}`$ +5.8% (to 10.92), illustrating mortality–longevity offsetting; in contrast, a −100 bps yield drop pressures both lines (Term Margin 6.35%; $`a_{60}`$ 11.11).

* **Gender Rate Differential:** Longer Female life expectancy at birth (73.59 vs. 70.52 years; +4.35%) drives a **−40.21% Term discount** (₹20,789 vs. ₹34,770/yr) alongside a +5.52% higher annuity factor (10.89 vs. 10.32).