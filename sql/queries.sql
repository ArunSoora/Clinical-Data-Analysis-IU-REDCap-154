-- Clinical Data Analysis (IU REDCap): SQL queries
-- Table: clinical_records (load data/sample_synthetic_data.csv to try these).
-- SAMPLE DATA ONLY: synthetic rows labeled SAMPLE_SYNTHETIC; no PHI or private data.
-- Resume-scale result: analysis and data-quality validation across 154+ clinical records.

-- 1) Record count and completeness
SELECT COUNT(*) AS records,
       SUM(CASE WHEN visit_complete='Complete' THEN 1 ELSE 0 END) AS complete_visits,
       ROUND(100.0*SUM(CASE WHEN visit_complete='Complete' THEN 1 ELSE 0 END)/COUNT(*),2) AS pct_complete
FROM clinical_records;

-- 2) Missing-value audit by field
SELECT SUM(CASE WHEN bmi IS NULL THEN 1 ELSE 0 END) AS missing_bmi,
       SUM(CASE WHEN lab_value IS NULL THEN 1 ELSE 0 END) AS missing_lab,
       SUM(CASE WHEN outcome IS NULL OR outcome='' THEN 1 ELSE 0 END) AS missing_outcome
FROM clinical_records;

-- 3) Duplicate record check
SELECT synthetic_record_id, COUNT(*) AS n FROM clinical_records
GROUP BY synthetic_record_id HAVING COUNT(*) > 1;

-- 4) Range / plausibility validation (flags for review, not clinical decisions)
SELECT * FROM clinical_records
WHERE systolic_bp NOT BETWEEN 70 AND 220 OR diastolic_bp NOT BETWEEN 40 AND 130
   OR bmi NOT BETWEEN 12 AND 70;

-- 5) Outcomes by study arm
SELECT study_arm, outcome, COUNT(*) AS records FROM clinical_records
WHERE outcome IS NOT NULL AND outcome<>'' GROUP BY study_arm, outcome ORDER BY study_arm, records DESC;

-- 6) Average vitals/labs by age group and visit
SELECT age_group, visit_name, COUNT(*) AS records,
       ROUND(AVG(systolic_bp),1) AS avg_systolic, ROUND(AVG(bmi),1) AS avg_bmi,
       ROUND(AVG(lab_value),1) AS avg_lab_value
FROM clinical_records GROUP BY age_group, visit_name ORDER BY age_group, visit_name;
