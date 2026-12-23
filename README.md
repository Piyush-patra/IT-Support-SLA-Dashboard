# IT Support Ticket SLA Dashboard

## Project Overview

An end-to-end data analytics portfolio project built using **Microsoft SQL Server, SQL Server Management Studio (SSMS), and Power BI Desktop**.

The project analyzes 2,000 synthetic IT support tickets to monitor ticket resolution, SLA compliance, support team performance, and monthly ticket trends.

**Dataset disclaimer:** All records are fictional and generated for educational purposes. No real employee, customer, or company ticket data was used.

## Business Problem

IT support managers need visibility into ticket volumes, resolution times, and Service Level Agreement (SLA) performance.

This dashboard helps answer five business questions:

1. How many support tickets were created and resolved?
2. What percentage of resolved tickets met their SLA?
3. Which support teams have the highest SLA breach rates?
4. How does average resolution time vary by ticket priority?
5. How does ticket volume change month by month?

## Tools and Technologies

- **Microsoft SQL Server 2022:** Database storage
- **SQL Server Management Studio:** Data generation and SQL analysis
- **SQL:** Aggregations, joins-independent analysis, CASE expressions, CTEs, and window functions
- **CSV:** Data transfer from SQL Server to Power BI
- **Power BI Desktop:** Data modeling, DAX measures, and interactive visualizations
- **GitHub:** Project documentation and version control

## Dataset

The dataset contains 2,000 synthetic support tickets.

Main fields:

- TicketID
- Priority
- Category
- AssignedTeam
- CreatedDate
- ResolvedDate
- SLAHours
- Status
- ResolutionHours
- SLAStatus

The fictional SLA targets are:

| Priority | SLA Target |
|---|---:|
| Critical | 4 hours |
| High | 8 hours |
| Medium | 24 hours |
| Low | 48 hours |

Resolution time is measured using elapsed clock time, not business hours.

For resolved tickets:

- **Met:** Resolution time is less than or equal to the SLA target.
- **Breached:** Resolution time exceeds the SLA target.

Open tickets are excluded from final resolution-based SLA compliance calculations.

## Dashboard Features

The one-page Power BI dashboard includes:

### KPI Cards
- Total Tickets
- Resolved Tickets
- SLA Met Tickets
- SLA Breached Tickets
- SLA Compliance %

### Visualizations
- SLA Breach Rate by Team
- Average Resolution Hours by Priority
- Monthly Support Ticket Volume

### Interactive Filtering
- Priority slicer

## Key Findings

The following results were verified using the synthetic dataset.

| Metric | Result |
|---|---:|
| Total Tickets | 2,000 |
| Resolved Tickets | 1,800 |
| Open Tickets | 200 |
| SLA Met Tickets | 1,140 |
| SLA Breached Tickets | 660 |
| SLA Compliance | 63.33% |
| SLA Breach Rate | 36.67% |

### Team Performance

Infrastructure had the highest SLA breach rate at **37.20%**, followed by Security at **36.80%**, Service Desk at **36.50%**, and Application Support at **36.00%**.

The difference between the highest and lowest team breach rates was 1.2 percentage points.

### Resolution Time by Priority

| Priority | Average Resolution Hours |
|---|---:|
| Critical | 3.48 |
| High | 6.47 |
| Medium | 18.50 |
| Low | 36.51 |

Critical tickets had the shortest average resolution time in the generated dataset.

### Monthly Ticket Volume

The dataset contains tickets created from January through June 2026.

January and March had the highest ticket volumes, with 345 tickets each. February had the lowest, with 312.

These findings describe the synthetic dataset only and should not be interpreted as actual operational performance.

## SQL Analysis

The project includes eight analytical queries covering:

1. Ticket count by priority
2. Ticket count by status
3. Average resolution time
4. SLA breach classification
5. Overall SLA compliance
6. Team-wise SLA breach rates
7. Monthly ticket trends using a CTE
8. Team ranking using `DENSE_RANK()`

## Project Files

- `data/support_tickets.csv`: Synthetic ticket dataset
- `sql/01_create_tables.sql`: Database table creation
- `sql/02_generate_tickets.sql`: Synthetic data generation
- `sql/03_sla_analysis.sql`: Analytical SQL queries
- `powerbi/IT_Support_SLA_Dashboard.pbix`: Power BI report
- `screenshots/dashboard.png`: Dashboard screenshot

## How to Reproduce

1. Open Microsoft SQL Server Management Studio and connect to a development SQL Server instance.
2. Create a database named `ITSupportSLA`.
3. Execute `01_create_tables.sql`.
4. Execute `02_generate_tickets.sql` to generate the synthetic dataset.
5. Run the queries in `03_sla_analysis.sql`.
6. Open the Power BI report or import `data/support_tickets.csv` into Power BI Desktop.
7. If necessary, update the CSV source path in Power Query.
8. Refresh the report and verify the KPI totals.

## Future Improvements

- Add category-wise ticket analysis.
- Add SLA status distribution.
- Introduce additional date and team filters.
- Improve dashboard styling and accessibility.
- Expand the synthetic dataset to simulate more complex support operations.

## Author

**Piyush Patra**

Electronics and Computer Science Graduate, KIIT

*Portfolio project created using entirely synthetic data.*