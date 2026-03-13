# Methodology

## Data Source
The dataset used in this project comes from the City of Seattle Open Data portal and contains records of customer service requests submitted to the city.

## Data Preparation
The dataset was downloaded as a CSV file and processed using R. The following steps were performed:

- Standardized column names using the `janitor` package
- Trimmed whitespace in character fields
- Converted date fields into proper datetime format
- Generated derived variables including year, month, weekday, and hour
- Checked for missing values
- Removed duplicated rows

## Analysis
Exploratory analysis was performed to identify patterns in:

- service request categories
- request volume over time
- geographic distribution across ZIP codes
- request status outcomes

Summary tables and charts were generated using the tidyverse ecosystem.

## Visualization
Key results were visualized using both R and Tableau Public. Static charts were created using `ggplot2`, while interactive dashboards were created using Tableau to allow exploration of request patterns across categories and time.

## Limitations
This analysis is descriptive and exploratory. It does not attempt to establish causal explanations for geographic or temporal patterns in service requests. Additional contextual variables such as population density, neighborhood characteristics, or infrastructure data would be required for deeper analysis.