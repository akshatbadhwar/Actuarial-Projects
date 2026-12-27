library(dplyr)

## 1. Load the processed 30-year dataset ##
clean_30yr <- read.csv("Processed_Dataset_Sub_Division_IMD_2017.csv", stringsAsFactors = FALSE)

## 2. Define contract parameters ##
sum_insured <- 25000      # INR per hectare
exposure_ha <- 1000       # 1,000 hectares insured per region
risk_load <- 0.15         # 15% volatility/risk loading
expense_margin <- 0.15    # 15% expense & profit margin

## 3. Compute regional baselines and apply parametric deficit triggers ##
backtest_df <- clean_30yr %>%
  group_by(Subdivision) %>%
  mutate(
    Baseline_30Yr_mm = mean(JJAS_Calc),
    Pct_of_Normal = JJAS_Calc / Baseline_30Yr_mm,
    Trigger_Tier = case_when(
      Pct_of_Normal < 0.50 ~ "Tier 3: Extreme (<50%)",
      Pct_of_Normal < 0.65 ~ "Tier 2: Severe (50%-65%)",
      Pct_of_Normal < 0.80 ~ "Tier 1: Moderate (65%-80%)",
      TRUE ~ "No Trigger (>=80%)"
    ),
    Payout_Per_Ha = case_when(
      Pct_of_Normal < 0.50 ~ 1.00 * sum_insured,
      Pct_of_Normal < 0.65 ~ 0.64 * sum_insured,
      Pct_of_Normal < 0.80 ~ 0.32 * sum_insured,
      TRUE ~ 0
    )
  ) %>%
  ungroup()

## 4. Regional burning cost pricing and commercial gross premium ##
pricing_summary <- backtest_df %>%
  group_by(Subdivision) %>%
  summarise(
    Years = n(),
    Baseline_JJAS_mm = mean(JJAS_Calc),
    Trigger_Years = sum(Payout_Per_Ha > 0),
    Trigger_Freq_Pct = mean(Payout_Per_Ha > 0) * 100,
    Burning_Cost_INR = mean(Payout_Per_Ha),
    Risk_Loaded_Cost_INR = Burning_Cost_INR * (1 + risk_load),
    Gross_Premium_INR = Risk_Loaded_Cost_INR / (1 - expense_margin),
    Rate_on_Line_Pct = (Gross_Premium_INR / sum_insured) * 100,
    .groups = "drop"
  )

print(
  pricing_summary %>%
    mutate(across(where(is.numeric) & !c(Years, Trigger_Years), ~ round(.x, 2)))
)

## 5. Annual loss ratios and regional portfolio cash flows ##
backtest_df <- backtest_df %>%
  left_join(pricing_summary %>% select(Subdivision, Gross_Premium_INR), by = "Subdivision") %>%
  mutate(
    Annual_Loss_Ratio_Pct = (Payout_Per_Ha / Gross_Premium_INR) * 100,
    Total_Region_Payout = Payout_Per_Ha * exposure_ha,
    Total_Region_Premium = Gross_Premium_INR * exposure_ha
  )

## 6. Geographic diversification: Standalone vs. 3-region pooled portfolio ##
standalone_vol <- backtest_df %>%
  group_by(Subdivision) %>%
  summarise(
    Avg_LR_Pct = round(mean(Annual_Loss_Ratio_Pct), 1),
    Standalone_LR_SD_Pct = round(sd(Annual_Loss_Ratio_Pct), 1),
    Max_Single_Yr_LR_Pct = round(max(Annual_Loss_Ratio_Pct), 1),
    .groups = "drop"
  )

pooled_annual <- backtest_df %>%
  group_by(Year) %>%
  summarise(
    Pooled_Payout = sum(Total_Region_Payout),
    Pooled_Premium = sum(Total_Region_Premium),
    Pooled_Loss_Ratio_Pct = (Pooled_Payout / Pooled_Premium) * 100,
    .groups = "drop"
  )

peak_year <- pooled_annual %>% slice_max(Pooled_Loss_Ratio_Pct, n = 1)

cat("\n--- Standalone Regional Loss Ratio Volatility ---\n")
print(standalone_vol)

cat("\n--- 3-Region Pooled Portfolio (3,000 Ha) ---\n")
cat("Average Pooled Loss Ratio (%):", round(mean(pooled_annual$Pooled_Loss_Ratio_Pct), 1), "\n")
cat("Pooled Loss Ratio SD (%):", round(sd(pooled_annual$Pooled_Loss_Ratio_Pct), 1), "\n")
cat(
  "Peak Pooled Loss Ratio (%):", round(peak_year$Pooled_Loss_Ratio_Pct, 1),
  "in Year", peak_year$Year,
  "(Payout INR", format(round(peak_year$Pooled_Payout), big.mark = ","), ")\n"
)
