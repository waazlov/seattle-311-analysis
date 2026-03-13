library(tidyverse)
library(scales)
library(lubridate)
library(janitor)

csr <- read_csv("data_clean/customer_service_requests_clean.csv", show_col_types = FALSE)

# ----------------------------
# Basic checks
# ----------------------------
names(csr)

# Make sure date field is datetime
csr <- csr %>%
  mutate(
    created_date = parse_date_time(
      created_date,
      orders = c("ymd HMS", "ymd HM", "mdy HMS", "mdy HM", "mdy IMS p", "ymd"),
      tz = "America/Los_Angeles"
    ),
    status = str_to_title(status)
  )

category_col <- "service_request_type"

# ----------------------------
# Summary stats for later use
# ----------------------------
summary_stats <- tibble(
  metric = c(
    "Total Requests",
    "Unique Request Types",
    "ZIP Codes Represented",
    "Council Districts Represented"
  ),
  value = c(
    nrow(csr),
    n_distinct(csr$service_request_type, na.rm = TRUE),
    n_distinct(csr$zip_code, na.rm = TRUE),
    n_distinct(csr$council_district, na.rm = TRUE)
  )
)

write_csv(summary_stats, "outputs/summary_stats.csv")

# ----------------------------
# Top request categories
# ----------------------------
top_categories <- csr %>%
  count(service_request_type, sort = TRUE) %>%
  slice_head(n = 10)

write_csv(top_categories, "outputs/top_categories.csv")

# ----------------------------
# Monthly request trend
# ----------------------------
monthly_requests <- csr %>%
  filter(!is.na(created_date)) %>%
  mutate(month_start = floor_date(created_date, unit = "month")) %>%
  count(month_start, name = "request_count") %>%
  arrange(month_start)

write_csv(monthly_requests, "outputs/monthly_requests.csv")

# print(head(monthly_requests, 10))
# print(nrow(monthly_requests))


# ----------------------------
# Weekday request trend
# ----------------------------
weekday_requests <- csr %>%
  filter(!is.na(weekday)) %>%
  count(weekday, sort = FALSE)

write_csv(weekday_requests, "outputs/weekday_requests.csv")

# ----------------------------
# Hourly request trend
# ----------------------------
hourly_requests <- csr %>%
  filter(!is.na(hour)) %>%
  count(hour, name = "request_count") %>%
  arrange(hour)

write_csv(hourly_requests, "outputs/hourly_requests.csv")

# ----------------------------
# Status summary
# ----------------------------
status_summary <- csr %>%
  count(status, sort = TRUE)

write_csv(status_summary, "outputs/status_summary.csv")

# ----------------------------
# ZIP code summary
# ----------------------------
zip_summary <- csr %>%
  filter(!is.na(zip_code)) %>%
  count(zip_code, sort = TRUE)

write_csv(zip_summary, "outputs/zip_summary.csv")

# ----------------------------
# Council district summary
# ----------------------------
district_summary <- csr %>%
  filter(!is.na(council_district)) %>%
  count(council_district, sort = TRUE)

write_csv(district_summary, "outputs/district_summary.csv")

# ----------------------------
# Department summary
# ----------------------------
department_summary <- csr %>%
  filter(!is.na(city_department)) %>%
  count(city_department, sort = TRUE)

write_csv(department_summary, "outputs/department_summary.csv")

# ----------------------------
# Request type by status
# ----------------------------
request_type_status <- csr %>%
  count(service_request_type, status, sort = TRUE)

write_csv(request_type_status, "outputs/request_type_status.csv")

# ----------------------------
# Top 10 ZIP codes
# ----------------------------
top_zip_codes <- zip_summary %>%
  slice_head(n = 10)

write_csv(top_zip_codes, "outputs/top_zip_codes.csv")

# ----------------------------
# Top 10 council districts
# ----------------------------
top_districts <- district_summary %>%
  slice_head(n = 10)

write_csv(top_districts, "outputs/top_districts.csv")

# ----------------------------
# Static chart 1: Top categories
# ----------------------------
top_categories_plot <- top_categories %>%
  ggplot(aes(x = reorder(service_request_type, n), y = n)) +
  geom_col() +
  coord_flip() +
  scale_y_continuous(labels = comma) +
  labs(
    title = "Top 10 Seattle Service Request Types",
    x = "Service Request Type",
    y = "Number of Requests"
  )

ggsave("images/top_categories.png", top_categories_plot, width = 10, height = 6)

# ----------------------------
# Static chart 2: Monthly trend
# ----------------------------
monthly_plot <- monthly_requests %>%
  ggplot(aes(x = month_start, y = request_count)) +
  geom_line() +
  scale_y_continuous(labels = comma) +
  labs(
    title = "Monthly Volume of Seattle Service Requests",
    x = "Month",
    y = "Number of Requests"
  )

ggsave("images/monthly_requests.png", monthly_plot, width = 10, height = 6)

# ----------------------------
# Static chart 3: Top ZIP codes
# ----------------------------
top_zip_plot <- top_zip_codes %>%
  ggplot(aes(x = reorder(as.character(zip_code), n), y = n)) +
  geom_col() +
  coord_flip() +
  scale_y_continuous(labels = comma) +
  labs(
    title = "Top 10 ZIP Codes by Service Request Volume",
    x = "ZIP Code",
    y = "Number of Requests"
  )

ggsave("images/top_zip_codes.png", top_zip_plot, width = 10, height = 6)

# ----------------------------
# Static chart 4: Status summary
# ----------------------------
status_plot <- status_summary %>%
  ggplot(aes(x = reorder(status, n), y = n)) +
  geom_col() +
  coord_flip() +
  scale_y_continuous(labels = comma) +
  labs(
    title = "Seattle Service Requests by Status",
    x = "Status",
    y = "Number of Requests"
  )

ggsave("images/status_summary.png", status_plot, width = 10, height = 6)

head(monthly_requests, 10)

top_categories

top_zip_codes

status_summary
