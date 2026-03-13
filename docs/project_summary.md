# Project Summary

This project analyzes Seattle customer service request data obtained from the City of Seattle Open Data portal. The goal was to explore patterns in public service demand across request types, time, and location using real municipal data.

The dataset includes over one million service requests submitted through Seattle's reporting system. After downloading the dataset, I cleaned and standardized the data using R, including formatting date fields, generating time-based variables, and removing duplicate records. The cleaned dataset was then used to generate summary statistics, visualizations, and dashboard-ready tables.

The analysis revealed that a small number of request categories dominate overall service demand. Illegal dumping and abandoned vehicle complaints appear among the most frequent issues reported by residents. Geographic analysis also shows that service requests are concentrated in specific ZIP codes, with several neighborhoods accounting for a disproportionately large share of total reports.

Most service requests are eventually resolved, with the majority of records in the dataset marked as closed. Monthly trends also show fluctuations in request volumes across the year, suggesting that service demand may vary over time.

This project demonstrates a full analytical workflow using public-sector data, including data cleaning, exploratory analysis, visualization, and documentation. The results were communicated through both static charts produced in R and an interactive dashboard built in Tableau Public.