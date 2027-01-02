# Healthcare and Genomics Data Analytics (SQL + Snowflake)

SQL analysis of a sample healthcare dataset that links patients, appointments, lab tests, prescriptions and genetic tests. The project applies my Human Genetics background to healthcare and gene-variant data.

## Key findings (sample data)

- COPD was the most common condition (4 of 15 patients)
- Cancer patients had the highest average age (about 42 years)
- March had the most appointments (4 of 8)
- The pulmonologist had the most appointments (3 of 8)
- 3 of 5 genetic tests detected a variant

## What the analysis covers

- Patient demographics and disease distribution
- Doctor and appointment activity, including date-based trends
- Lab testing and prescription information
- Genetic test results and detected variants (Galectin-3, BRCA1, TP53, EGFR and CFTR)
- Relationships between genes and diseases

## Data model

Database: `HEALTHCARE_ANALYTICS`, schema: `RAW_DATA`

| Table | Contents |
|---|---|
| `patients` | Patient demographic and disease information |
| `doctors` | Doctor and specialist information |
| `appointments` | Patient-doctor appointment records |
| `lab_tests` | Diagnostic lab test information |
| `medicines` | Medicine inventory and pricing |
| `prescriptions` | Medicines prescribed to patients |
| `gene_tests` | Gene testing and variant information |

## SQL skills used

- **Querying:** filtering, aggregations, joins, GROUP BY and HAVING
- **Advanced SQL:** subqueries, CTEs, recursive CTEs, window functions, CASE expressions
- **Data handling:** NULL, date and string functions
- **Snowflake:** views, CTAS, stored procedures and functions, streams and tasks, search optimization, micro-partitioning and clustering

## How to run

1. Run `01_database_setup.sql` in Snowflake to create the tables and load the data.
2. Then run any other script to see that topic's queries.

## Files

| Files | Focus |
|---|---|
| `21` and `22` | **Start here:** genomics analysis and end-to-end healthcare analysis |
| `01` | Database setup |
| `02` to `14` | SQL querying, from aggregations to window functions |
| `15` to `20` | Views and Snowflake features |