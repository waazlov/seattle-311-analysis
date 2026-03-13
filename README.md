# Seattle 311 Service Request Analysis

## Overview

This project analyzes Seattle 311 customer service request data from the City of Seattle Open Data portal to identify patterns in reported issues across service request types, geographic areas, and time. The goal of the analysis is to demonstrate a full data workflow including data cleaning, exploratory analysis, visualization, and dashboard design using real municipal data.

The dataset contains over 2.3 million service requests submitted to the City of Seattle reporting system. By examining these records, this project explores how service requests are distributed across categories, how demand changes over time, and how reporting activity varies across neighborhoods.

The analysis was conducted using R for data preparation and analysis and Tableau for visualization and dashboard development.

## Dashboard Preview

![Seattle 311 Service Request Dashboard](images/Seattle_311_Service_Request_Dashboard.png)

## Interactive Dashboard

View the interactive Tableau dashboard here:

https://public.tableau.com/views/Seattle311ServiceRequestAnalysis/Seattle311ServiceRequestDashboard?:language=en-US&publish=yes&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link

## Key Questions

This analysis explores several questions about Seattle's service request system:

- Which service request categories are reported most frequently?
- How does the volume of service requests change over time?
- Which neighborhoods generate the highest number of reports?
- What proportion of service requests are ultimately resolved?

## Key Findings

- A relatively small number of service request categories account for a large share of reported issues. Illegal dumping, abandoned vehicles, and general city service inquiries appear among the most frequently reported request types.
- Service requests are geographically concentrated. ZIP code 98103 recorded the highest number of reports, followed by 98107 and 98144.
- The majority of requests in the dataset are ultimately resolved. More than 1.6 million requests are marked as closed.
- Monthly request volumes vary over time and show long-term growth in reporting activity across the dataset period.

## Dataset

**Source:**  
City of Seattle Open Data Portal

**Dataset:**  
Customer Service Requests

**Link:**  
https://data.seattle.gov/City-Administration/Customer-Service-Requests/5ngg-rpne

Each record represents a service request submitted to the City of Seattle reporting system and includes information such as:

- request category
- submission date and time
- reporting method
- request status
- location details including ZIP code and council district
- geographic coordinates

## Methods

The project follows a typical data analysis workflow.

### Data Preparation
The raw dataset was cleaned and standardized in R using the tidyverse ecosystem.

Steps included:
- standardizing column names using `janitor`
- trimming character fields
- converting date fields to datetime format
- generating derived variables including year, month, weekday, and hour
- checking for missing values
- removing duplicate rows

### Analysis
Exploratory analysis was conducted to identify patterns across:

- service request categories
- geographic distribution
- request status outcomes
- reporting activity over time

Summary tables were generated to support both static visualizations and Tableau dashboards.

### Visualization
Visualizations were created using two tools:

**R (ggplot2)**
- exploratory charts
- trend visualization

**Tableau**
- dashboard design
- geographic visualization
- interactive exploration of service request patterns

## Treatment of Incomplete Data

Data from March 2026 and onwards was excluded from the time-series visualization because the month is still in progress. Including an incomplete month would distort comparisons with prior months.

## Repository Structure

```text
seattle-311-analysis
│
├── data_raw
│   └── original downloaded dataset
│
├── data_clean
│   └── cleaned dataset used for analysis
│
├── scripts
│   ├── 01_data_cleaning.R
│   └── 02_analysis.R
│
├── outputs
│   └── summary tables generated during analysis
│
├── images
│   └── dashboard and chart images used in documentation
│
├── docs
│   ├── data_sources.txt
│   ├── data_audit_notes.md
│   ├── data_dictionary.md
│   ├── methodology.md
│   └── project_summary.md
│
└── README.md
``` 
## Tools Used

R

tidyverse

janitor

lubridate

ggplot2

Tableau

GitHub

## Limitations

This analysis is descriptive and exploratory. The dataset reflects reported service requests, which may not perfectly represent the actual frequency or severity of underlying issues. Reporting behavior, population density, and other contextual factors may influence the observed patterns. Due to GitHub file size limits, the full raw dataset and large intermediate files are not stored in this repository. The project includes code, documentation, and derived summary outputs needed to reproduce the analysis workflow.

## Author

Siwon Lee

BS in Data Visualization

University of Washington Bothell