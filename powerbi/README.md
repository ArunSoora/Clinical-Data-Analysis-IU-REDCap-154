# Power BI Visualization — Clinical Data Analysis (IU REDCap, 154+ Records)

> De-identified / sample data only. No PHI, no patient identifiers, no real REDCap exports. Field names are examples — rename them to match the sample CSV in `../data/` (`clinical_sample.csv`). Aggregate small groups (for example, suppress or combine categories with very small counts) before sharing.

## Purpose

Summarize enrollment, completeness, demographics, and key clinical measures for a 154+ record REDCap-style dataset so a research team can monitor data quality and cohort composition without opening record-level data.

## Data model (sample data)

| Table | Grain | Example fields |
|---|---|---|
| `FactClinical` | one row per record / visit | `record_id` (de-identified), `enrollment_date`, `visit_date`, `age_group`, `sex`, `site`, `form_status`, `primary_measure`, `outcome_flag`, `missing_fields` |
| `DimDate` | one row per date | `date`, `month`, `quarter`, `year` |

Steps: Get Data → Text/CSV → Power Query (set types, standardize category labels, flag missing values instead of deleting rows) → relate `enrollment_date` to `DimDate[date]` → mark `DimDate` as date table. Remove any direct identifiers in Power Query before loading.

## Dashboard design

Canvas 16:9 (1280 × 720). Title bar, slicers in a left rail (Enrollment date, Site, Age group, Sex, Form status), KPI cards across the top, cohort and data-quality visuals below. Muted clinical palette, one accent color, red only for completeness below target. All visuals cross-filter.

```text
+------------------------------------------------------------------+
| Title: Clinical Cohort & Data Quality   [Date] [Site] [Status]   |
+----------+----------+----------+----------+----------+-----------+
| Records  | Complete | Missing  | Avg age /| Outcome  |  Slicers  |
| Enrolled | Forms %  | Fields % | measure  | Rate %   |  Age group|
+----------+----------+----------+----------+----------+  Sex      |
| Enrollment by month (column + cumulative line)| Records by age   |
|                                              | group (bar)      |
+----------------------------------------------+-------------------+
| Completeness by form/field (bar, vs target)  | Outcome by site  |
|                                              | (bar)            |
+----------------------------------------------+-------------------+
| Aggregate table: site x age group, n, complete %, outcome %      |
+------------------------------------------------------------------+
```

Pages: **1) Cohort overview** (above), **2) Data quality** (missingness by field, form status funnel/stacked bar, records needing follow-up as aggregate counts), **3) Measures** (distribution histogram of the primary measure, trend by month, subgroup comparison). No record-level drill-through to identifiable rows; drill only to aggregate pages.

## KPI cards

| Card | Measure | Format | Conditional formatting |
|---|---|---|---|
| Records Enrolled | `[Record Count]` | #,##0 | — |
| Complete Forms | `[Complete %]` | 0.0% | red if < 90% (example target) |
| Missing Fields | `[Missing %]` | 0.0% | red if > 5% |
| Average Primary Measure | `[Avg Primary Measure]` | 0.0 | — |
| Outcome Rate | `[Outcome Rate %]` | 0.0% | — (interpret with sample size) |

Show the denominator under each percentage card (for example, "n = 154") so small-sample rates are not over-read.

## Charts

- **Column + line (combo)** — Enrollments by month (columns) with cumulative enrollment (line).
- **Sorted bar** — Records by age group; completeness % by form/field against a 90% target line.
- **Stacked bar** — Form status (complete / unverified / incomplete) by site.
- **Histogram** — Distribution of the primary clinical measure (binned in Power Query or with a bin column).
- **Box-and-whisker or bar with error bars** — Primary measure by subgroup, if sample sizes allow.
- **Matrix with conditional formatting** — Site × age group counts / completeness heatmap; hide or combine very small cells.

Accessibility: title each visual with its question, label units, show n, never encode meaning by color alone.

## DAX measures (examples)

```dax
Record Count =
DISTINCTCOUNT ( FactClinical[record_id] )

Complete Records =
CALCULATE (
    [Record Count],
    FactClinical[form_status] = "Complete"
)

Complete % =
DIVIDE ( [Complete Records], [Record Count] )

Missing % =
DIVIDE (
    SUM ( FactClinical[missing_fields] ),
    [Record Count] * 20  -- example: 20 expected fields per record
)

Avg Primary Measure =
AVERAGE ( FactClinical[primary_measure] )

Outcome Rate % =
DIVIDE (
    CALCULATE ( [Record Count], FactClinical[outcome_flag] = 1 ),
    [Record Count]
)

Cumulative Enrollments =
CALCULATE (
    [Record Count],
    FILTER (
        ALL ( DimDate[date] ),
        DimDate[date] <= MAX ( DimDate[date] )
    )
)

Completeness Flag =
IF ( [Complete %] >= 0.90, "Meets target", "Below target" )
```

Use `DIVIDE` to avoid divide-by-zero errors on empty slicer selections. Keep measures in a `_Measures` table; set format strings on the measure.

## Screenshot (placeholder)

> **Screenshot placeholder:** add `powerbi/screenshots/cohort-overview.png` here once the `.pbix` is built from the sample data in `../data/`.
>
> Suggested caption / alt text: "Clinical cohort overview (de-identified sample data, 154+ records): KPI cards for records enrolled, complete forms %, missing fields %, average primary measure, and outcome rate; monthly enrollment columns with cumulative line; records by age group; completeness by field against target; and an aggregate site-by-age-group table. Slicers for date, site, age group, sex, and form status."
>
> Never paste screenshots with record IDs, dates of birth, or any PHI.

## Build checklist

- [ ] Import sample CSV; remove identifiers and standardize labels in Power Query
- [ ] Build `DimDate`, relationships, and `_Measures` with formats
- [ ] Lay out overview, data-quality, and measures pages per wireframe
- [ ] Add slicers, target lines, denominators (n) on percentage cards
- [ ] Check small-cell suppression before exporting or sharing
- [ ] Export screenshot to `powerbi/screenshots/` and replace the placeholder
- [ ] Optionally save `powerbi/clinical-dashboard.pbix` (sample data only)
