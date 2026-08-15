-- ============================================================
-- 02_data_quality.sql — validation checks on the imported data
-- (results of each check, run against the actual dataset, are
--  summarised in the Data Quality Assessment section of the report)
-- ============================================================
USE employee;

-- NULL / missing EMP_ID
SELECT * FROM emp_record_table WHERE EMP_ID IS NULL OR EMP_ID = '';

-- Duplicate EMP_ID
SELECT EMP_ID, COUNT(*) FROM emp_record_table GROUP BY EMP_ID HAVING COUNT(*) > 1;

-- NULL / invalid SALARY
SELECT * FROM emp_record_table WHERE SALARY IS NULL OR SALARY <= 0;

-- Invalid EMP_RATING (outside plausible 1-5 range)
SELECT * FROM emp_record_table WHERE EMP_RATING IS NULL OR EMP_RATING < 1 OR EMP_RATING > 5;

-- NULL DEPT / ROLE
SELECT * FROM emp_record_table WHERE DEPT IS NULL OR ROLE IS NULL;

-- NULL MANAGER_ID (legitimate: top-of-hierarchy employees have no manager)
SELECT EMP_ID, FIRST_NAME, ROLE FROM emp_record_table WHERE MANAGER_ID IS NULL;

-- NULL / non-standard PROJ_ID markers ('NULL' text, 'NA')
SELECT EMP_ID, FIRST_NAME, PROJ_ID FROM emp_record_table WHERE PROJ_ID IS NULL;

-- PROJ_ID values that do not exist in proj_table (referential check)
SELECT e.EMP_ID, e.PROJ_ID
FROM emp_record_table e
LEFT JOIN proj_table p ON e.PROJ_ID = p.PROJECT_ID
WHERE e.PROJ_ID IS NOT NULL AND p.PROJECT_ID IS NULL;
