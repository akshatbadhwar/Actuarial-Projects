**🚗 Motor Insurance Pricing Engine & Risk Assessment**
  
  This project involves developing an automated motor insurance pricing model using **Excel and VBA**. A dataset of **200 policies** was analysed to assess portfolio risk, calculate technical premiums and evaluate profitability using actuarial **frequency–severity modelling**.

---
  
**🔍 Problem Statement**
  
  Motor insurance pricing must reflect heterogeneous risks driven by age, location, claims history and insured value (IDV), while ensuring profitability and capital adequacy. This project focuses on:
  
* Analysing policy-level risk characteristics
* Applying frequency–severity pricing methods
* Automating premium calculations via VBA
* Evaluating portfolio profitability and loss ratios
* Incorporating VaR-based capital loading

---
  
**🧪 Key Features**
  
* **Dataset Analysis**: Reviewed 200 policies with attributes such as Age, Location, Claims and IDV.
* **Frequency–Severity Modelling**: Estimated expected loss using base frequency and severity linked to IDV with risk multipliers.
* **Risk Segmentation**: Applied multiplicative factors for age bands, geography and claims history.
* **Technical Pricing Logic**: Premium = Expected Loss × Risk Factors + Expense Loading + Capital Loading
* **VBA Automation**: Automated pricing engine, factor lookup and portfolio aggregation.
* **Dashboard Reporting**: Summarised premium, expected loss, loss ratio and capital impact.
* **Documentation**: Included structured assumptions sheet for pricing parameters.

---
  
**📊 Tools and Techniques**
  
* **Excel**: Pivot tables, structured formulas and dashboards
* **VBA**: Automated pricing engine and calculations
* **Statistical Methods**: Frequency–severity modelling and loss ratio analysis
* **Actuarial Framework**: Experience-based pricing with expense and capital loading

---
  
**🔎 Key Insights**
  
* **Risk Segmentation Impact**: Urban policies and customers with prior claims showed higher expected losses, validating risk-based pricing adjustments.
* **Loss Ratio Sensitivity**: Small changes in severity assumptions significantly impacted profitability.
* **Frequency vs Severity**: Frequency remained relatively stable, while severity (linked to IDV) drove volatility in expected loss.
* **Capital Sensitivity**: VaR-based loading increased premiums meaningfully, highlighting capital requirements in pricing.
* **Portfolio Adequacy**: Stress scenarios showed deterioration in pricing adequacy under adverse conditions, indicating exposure concentration risks.