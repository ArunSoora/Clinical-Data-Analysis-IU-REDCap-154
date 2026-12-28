-- Clinical Data Analysis (IU REDCap): SQL queries
-- Table: clinical_participants_visits (load data/clinical_participants_visits.csv to try these).
-- SAMPLE DATA ONLY: synthetic rows labeled SAMPLE_SYNTHETIC; no PHI or private data.
-- Resume-scale result: analysis and data-quality validation across 154+ clinical records.

-- 1) Participant visit count and completeness
SELECT COUNT(*) AS participant_visits,
       SUM(CASE WHEN visit_completion_status='Complete' THEN 1 ELSE 0 END) AS complete_visits,
       ROUND(100.0*SUM(CASE WHEN visit_completion_status='Complete' THEN 1 ELSE 0 END)/COUNT(*),2) AS pct_complete
FROM clinical_participants_visits;

-- 2) Missing-value audit by field
SELECT SUM(CASE WHEN bmi IS NULL THEN 1 ELSE 0 END) AS missing_bmi,
       SUM(CASE WHEN lab_value IS NULL THEN 1 ELSE 0 END) AS missing_lab,
       SUM(CASE WHEN clinical_outcome IS NULL OR clinical_outcome='' THEN 1 ELSE 0 END) AS missing_outcome
FROM clinical_participants_visits;

-- 3) Duplicate participant check
SELECT synthetic_participant_id, COUNT(*) AS n FROM clinical_participants_visits
GROUP BY synthetic_participant_id HAVING COUNT(*) > 1;

-- 4) Range / plausibility validation (flags for review, not clinical decisions)
SELECT * FROM clinical_participants_visits
WHERE systolic_bp NOT BETWEEN 70 AND 220 OR diastolic_bp NOT BETWEEN 40 AND 130
   OR bmi NOT BETWEEN 12 AND 70;

-- 5) Clinical outcomes by study arm
SELECT study_arm, clinical_outcome, COUNT(*) AS participant_visits FROM clinical_participants_visits
WHERE clinical_outcome IS NOT NULL AND clinical_outcome<>'' GROUP BY study_arm, clinical_outcome ORDER BY study_arm, participant_visits DESC;

-- 6) Average vitals/labs by participant age group and visit
SELECT participant_age_group, participant_visit_name, COUNT(*) AS participant_visits, ROUND(AVG(systolic_bp),1) AS avg_systolic, ROUND(AVG(bmi),1) AS avg_bmi, ROUND(AVG(lab_value),1) AS avg_lab_value
FROM clinical_participants_visits GROUP BY participant_age_group, participant_visit_name ORDER BY participant_age_group, participant_visit_name;
