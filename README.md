# Clinical Data Analysis — IU REDCap (154+ Records)

By Arun Kumar Soora

## Overview
Clinical data analysis project based on Indiana University (IU) REDCap research data covering 154+ records. The project focuses on cleaning, validating, and analyzing clinical research data and presenting findings in clear, reproducible reports and dashboards.

## Tools
- Excel — data cleaning, validation checks, and summary tables
- SQL — querying, joining, and aggregating clinical datasets
- Power BI — interactive dashboards and visual reporting
- Python — data preparation and analysis (pandas)
- REDCap — clinical research data capture and export

## What the project does
- Exports and structures REDCap data (154+ records) for analysis
- Checks completeness, consistency, and data quality across study variables
- Summarizes participant/cohort characteristics and key clinical measures
- Builds visual summaries for research reporting and review

## Results
- A clean, analysis-ready dataset derived from REDCap exports
- Reproducible summaries and dashboards supporting clinical research reporting
- Documented data-quality checks to improve reliability of findings

## Data & privacy
No private, patient, or personally identifiable data is included in this repository. Only project descriptions and methods are shared, in line with research data privacy requirements.

## Quantified results (resume)
- **154+ clinical records** cleaned, validated, and analyzed from IU REDCap research data.
- Data-quality checks covered completeness, missing values, duplicates, and plausible-range validation across study variables before reporting.

## Sample data & SQL (try it yourself)
- [`data/clinical_participants_visits.csv`](data/clinical_participants_visits.csv) — **SAMPLE / SYNTHETIC data only** (every row labeled `SAMPLE_SYNTHETIC`, age bands instead of ages). No PHI, private, or real participant data is included.
- [`sql/queries.sql`](sql/queries.sql) — example SQL queries for clinical participants and visits analysis.

## Power BI visualization

Dashboard design, KPI cards, charts, DAX measure examples, and a screenshot placeholder (de-identified/sample data only): [powerbi/README.md](powerbi/README.md)

## Dashboard Preview (Sample Data)

![Clinical enrollment and outcomes dashboard - sample data](powerbi/screenshots/clinical-dashboard.svg)

*Power BI-style dashboard built from the sample data in `data/clinical_participants_visits.csv` (20 sample records): 85% complete records, Arm A 11 / Arm B 9, and 40% improved outcomes. Illustrative sample data only - no patient data.*
