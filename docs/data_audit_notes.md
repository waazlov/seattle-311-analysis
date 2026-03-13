# Data Audit Notes

## Dataset Overview
The dataset contains customer service request records submitted to the City of Seattle through its public reporting system. Each row represents an individual service request submitted by a resident or recorded by the city.

The dataset includes information describing the type of issue reported, the city department responsible, the request status, and the geographic location where the issue occurred.

## Initial Inspection

Key observations from the initial inspection of the raw dataset:

- The dataset contains over one million service request records.
- Each row corresponds to a single service request submitted to the city.
- Service requests span multiple years beginning in 2013.
- Several fields contain geographic information such as ZIP code, council district, and police precinct.
- The dataset also includes coordinate fields (latitude and longitude) which allow spatial analysis or mapping.

## Column Structure

Important columns observed in the dataset include:

- `service_request_number` — unique identifier for each request
- `service_request_type` — category describing the issue reported
- `city_department` — department responsible for addressing the request
- `created_date` — date and time when the request was submitted
- `method_received` — how the request was submitted (e.g., phone, web, etc.)
- `status` — current status of the request
- `zip_code` — ZIP code where the request occurred
- `council_district` — Seattle City Council district
- `police_precinct` — police precinct associated with the location
- `latitude` and `longitude` — geographic coordinates

## Data Quality Observations

During the audit, several issues were identified:

- The `created_date` field is stored as text in the format `MM/DD/YYYY HH:MM:SS AM/PM` and required conversion to a datetime format.
- Some geographic fields contain missing values.
- The dataset includes several duplicate request records that needed to be removed.
- Some service request types appear similar or overlapping, which may represent different reporting categories rather than unique issue types.

## Data Cleaning Steps Performed

The following data preparation steps were applied:

1. Column names were standardized using the `janitor` package.
2. Character fields were trimmed to remove leading and trailing whitespace.
3. The `created_date` column was converted to a datetime format using `lubridate`.
4. Derived time variables were created including:
   - year
   - month
   - weekday
   - hour
5. Duplicate rows were removed.
6. Missing-value summaries were generated for documentation purposes.

## Result

After cleaning, the dataset was saved as a structured and analysis-ready dataset. The cleaned dataset was used to generate summary statistics, charts, and dashboard-ready tables for further analysis.