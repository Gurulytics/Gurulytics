# Semantic model

## Tables

### Employees
Load `data/employees_synthetic.csv` as the employee fact/dimension table. EmployeeID is unique. Keep HireDate and TerminationDate as Date data types; blank TerminationDate means currently employed in the source.

### DimDate
Create a continuous date table covering at least the minimum HireDate through the maximum of today and all TerminationDate values. The supplied M script creates a calendar from 2018-01-01 through the end of the current year.

### Dimensions
Create DimDepartment and DimCountry using distinct, nonblank values from Employees. Keep one row per department/country.

## Relationships

- DimDepartment[Department] 1 → * Employees[Department]
- DimCountry[Country] 1 → * Employees[Country]

For historical reporting, use DimDate as a disconnected reporting-date table (no active relationship to Employees). This avoids accidentally filtering employees only by hire date when calculating as-of headcount. If you later add event-based measures, create separate role-playing date dimensions for Hire Date and Termination Date.

Set filter direction to single from dimensions to Employees.

## Employment interval convention

An employee is active on the selected as-of date when:

- HireDate is on or before the as-of date; and
- TerminationDate is blank or strictly after the as-of date.

The termination date is therefore the first inactive date in this sample. If your organization's HR system treats the termination date as the final employed day, change the comparison to `TerminationDate >= AsOfDate` and update all related measures consistently.

## Validation

- EmployeeID must be unique.
- HireDate must not be blank.
- TerminationDate must be blank or on/after HireDate.
- Department and Country should not be blank.
- Check that active headcount never includes employees hired after the as-of date.
