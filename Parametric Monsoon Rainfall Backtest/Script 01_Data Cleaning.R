library(dplyr)

## 1. Load raw IMD subdivision rainfall dataset ##
raw_df <- read.csv("Sub_Division_IMD_2017.csv", stringsAsFactors = FALSE)

## 2. Standardize column names to uppercase and inspect subdivisions ##
names(raw_df) <- toupper(names(raw_df))
print(names(raw_df))
print(unique(raw_df$SUBDIVISION))

## 3. Filter for the 3 target subdivisions ##
target_regions <- c("Saurashtra & Kutch", "Gujarat Region", "Madhya Maharashtra")

clean_df <- raw_df %>%
  mutate(Subdivision = tools::toTitleCase(tolower(trimws(SUBDIVISION)))) %>%
  filter(Subdivision %in% target_regions)

## 4. Extract the most recent 30 complete years and recompute JJAS rainfall ##
max_year <- max(clean_df$YEAR, na.rm = TRUE)
start_year <- max_year - 29

clean_30yr <- clean_df %>%
  filter(YEAR >= start_year & YEAR <= max_year) %>%
  mutate(JJAS_Calc = JUN + JUL + AUG + SEP) %>%
  select(Subdivision, Year = YEAR, Jun = JUN, Jul = JUL, Aug = AUG, Sep = SEP, JJAS_Calc) %>%
  arrange(Subdivision, Year)

## 5. Audit row counts, missing values and regional rainfall ranges ##
cat("Row count check (expected 3 regions x 30 years = 90):", nrow(clean_30yr), "\n")
cat("Total NA values in dataset:", sum(is.na(clean_30yr)), "\n")

audit_summary <- clean_30yr %>%
  group_by(Subdivision) %>%
  summarise(
    Start_Yr = min(Year),
    End_Yr = max(Year),
    Years = n(),
    Mean_JJAS_mm = round(mean(JJAS_Calc, na.rm = TRUE), 1),
    Min_JJAS_mm = round(min(JJAS_Calc, na.rm = TRUE), 1),
    Max_JJAS_mm = round(max(JJAS_Calc, na.rm = TRUE), 1),
    .groups = "drop"
  )

print(audit_summary)

## 6. Export clean 30-year dataset for backtesting and Excel modelling ##
write.csv(clean_30yr, "Processed_Dataset_Sub_Division_IMD_2017.csv", row.names = FALSE)
