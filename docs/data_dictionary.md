# Data Dictionary

This document describes the key variables used in the Seattle Service Request Analysis project.

## service_request_number
Unique identifier assigned to each customer service request submitted to the City of Seattle.

## service_request_type
The category describing the issue reported by the resident. Examples include illegal dumping, abandoned vehicles, graffiti, potholes, and general city service inquiries.

## city_department
The city department responsible for handling the reported service request.

## created_date
The date and time when the service request was submitted or recorded in the city's reporting system.

## method_received
The method through which the service request was submitted, such as phone, online form, or another reporting channel.

## status
The current status of the service request. Possible values include:

- Closed
- Open
- Reported
- Transferred To Other Dept
- Closed As Duplicate
- Duplicate (Closed)
- New
- Canceled

## location
Text description of the location associated with the service request.

## x_value
Projected X coordinate for the service request location.

## y_value
Projected Y coordinate for the service request location.

## latitude
Latitude coordinate representing the geographic location of the request.

## longitude
Longitude coordinate representing the geographic location of the request.

## latitude_longitude
Combined geographic coordinate field.

## zip_code
ZIP code corresponding to the location where the service request was reported.

## council_district
Seattle City Council district where the service request occurred.

## police_precinct
Seattle Police Department precinct associated with the request location.

## community_reporting_area
Local community reporting area identifier used by the Seattle Police Department.

## year
Derived variable created during data cleaning representing the year in which the request was submitted.

## month
Derived variable representing the month when the request was submitted.

## month_num
Numeric version of the month value.

## weekday
Derived variable indicating the day of the week when the request was submitted.

## hour
Derived variable indicating the hour of the day when the request was submitted.