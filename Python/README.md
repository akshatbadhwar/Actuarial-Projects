**📘 IBNR Reserving Model (Excel + Python)**

  This project involves developing an automated **IBNR (Incurred But Not Reported) Reserving Model** using **Excel and Python**. It analyses cumulative claims data across multiple accident years to estimate ultimate claims, calculate IBNR reserves and automate actuarial reserving using the **Chain Ladder Method**.

---
  
**🔍 Problem Statement**
  
  Insurance companies must estimate liabilities for claims that have occurred but have not yet been fully reported or settled. Accurate reserving is essential to maintain financial stability, ensure regulatory compliance and support informed business decision-making.

  This project focused on:
  
* Analysing cumulative claims development data
* Applying the Chain Ladder reserving methodology
* Automating reserve calculations using Python
* Estimating ultimate claims and IBNR reserves
* Developing an interactive Excel dashboard for reserving analysis

---
  
**🧪 Key Features**
  
* **Claims Triangle Analysis:** Analysed cumulative claims data across multiple accident years and development periods using a structured claims development triangle.
* **Chain Ladder Reserving:** Calculated link ratios, selected development factors and cumulative development factors to project ultimate claims using the Chain Ladder Method.
* **IBNR Estimation:** Estimated ultimate claims and IBNR reserves by combining reported claims with cumulative development factors across accident years.
* **Python Automation:** Automated data processing, reserving calculations, CDF generation and Excel output using **Pandas** and **OpenPyXL**.
* **Dashboard Reporting:** Developed a Dashboard summarising reported claims, ultimate claims, IBNR reserves, development factors and portfolio-level KPIs using dynamic charts.

---
  
**📊 Tools & Techniques**
  
* **Excel:** Claims triangle development, dashboard design, KPI cards and conditional formatting
* **Python:** Pandas, NumPy and OpenPyXL for data processing, calculations and automation
* **Statistical Methods:** Chain ladder development factor and cumulative development analysis
* **Actuarial Framework:** Claims reserving, IBNR estimation, ultimate claims projection and development factor modelling

---
   
**📈 Key Insights**

* **Claims Development Patterns:** Development factors declined with increasing maturity, reflecting the progressive stabilisation of cumulative claims over successive periods.
* **Reserve Adequacy Assessment:** Recent accident years generated significantly higher IBNR reserves than mature years, illustrating the uncertainty associated with undeveloped claims.
* **Development Factor Impact:** Small changes in selected development factors materially influenced projected ultimate claims, demonstrating the sensitivity of reserving assumptions.
* **Automation Efficiency:** Python eliminated repetitive manual reserving calculations by automating development factor estimation, reserve calculations and Excel reporting.
* **Portfolio Liability Assessment:** The integrated dashboard enabled efficient monitoring of reported claims, projected ultimate liabilities and IBNR reserves, supporting transparent reserving and financial reporting.