library(tidyverse)
library(janitor)
library(lubridate)
library(scales)

# Load raw data
csr_raw <- read_csv("data_raw/Customer_Service_Requests_20260312.csv", show_col_types = FALSE)

# Inspect
glimpse(csr_raw)
names(csr_raw)

# Clean column names
csr <- csr_raw %>%
  clean_names()

# Trim character fields
csr <- csr %>%
  mutate(across(where(is.character), str_trim))

# Correct date parsing for format like: 1/1/2013 11:59:57 AM
if ("created_date" %in% names(csr)) {
  csr <- csr %>%
    mutate(created_date = mdy_hms(created_date))
}

if ("status" %in% names(csr)) {
  csr <- csr %>%
    mutate(status = str_to_title(status))
}

# Create derived time fields
if ("created_date" %in% names(csr)) {
  csr <- csr %>%
    mutate(
      year = year(created_date),
      month = month(created_date, label = TRUE, abbr = TRUE),
      month_num = month(created_date),
      weekday = wday(created_date, label = TRUE, abbr = FALSE),
      hour = hour(created_date)
    )
}

# Missing-value summary
missing_summary <- tibble(
  column = names(csr),
  missing_count = map_int(csr, ~ sum(is.na(.x))),
  missing_pct = map_dbl(csr, ~ mean(is.na(.x)) * 100)
)

write_csv(missing_summary, "outputs/missing_summary.csv")

# Remove duplicates
csr <- csr %>%
  distinct()

# Save cleaned master file
write_csv(csr, "data_clean/customer_service_requests_clean.csv")

# Save dashboard-ready copy
write_csv(csr, "dashboard_assets/customer_service_requests_dashboard.csv")
