# Initial HR Dataset Findings

Figures below were calculated from the uploaded CSV before applying report filters.

## Dataset scale

- 1,480 employee records
- 238 attrition cases
- 1,242 non-attrition records
- Overall attrition rate: 16.08%
- Average age: 36.92
- Average monthly income: 6,504.99

## Department attrition

| Department | Employees | Attrition | Attrition rate |
|---|---:|---:|---:|
| Human Resources | 63 | 12 | 19.05% |
| Research & Development | 967 | 133 | 13.75% |
| Sales | 450 | 93 | 20.67% |

Sales has the highest attrition rate among the three departments in this sample. Human Resources has a smaller employee base, so its rate should be interpreted alongside its denominator.

## Overtime comparison

| Overtime status | Attrition rate |
|---|---:|
| No | 10.36% |
| Yes | 30.62% |

The sample shows a higher attrition rate among employees marked as working overtime. This is an association, not proof that overtime causes attrition.

## Age group comparison

| Age group | Attrition rate |
|---|---:|
| 18–25 | 35.77% |
| 26–35 | 18.99% |
| 36–45 | 9.13% |
| 46–55 | 11.84% |
| 55+ | 17.02% |

The youngest age band has the highest observed attrition rate in this sample. Check employee counts in each band before drawing conclusions.

## Validation and interpretation notes

- Use distinct employee count, not minimum/maximum of EmpID.
- Use averages for average age, income and tenure.
- Calculate attrition rate as attrition cases divided by employee count in the current filter context.
- Show both attrition count and rate to avoid misleading comparisons between differently sized groups.
- This is cross-sectional sample data; it does not provide a complete employee-event history or prove causality.
- Confirm currency and salary units before displaying income as a financial KPI.
