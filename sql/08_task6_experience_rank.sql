-- Action 7: rank employees by years of experience
USE employee;
SELECT EMP_ID, FIRST_NAME, LAST_NAME, ROLE, EXP,
    RANK() OVER (ORDER BY EXP DESC) AS EXPERIENCE_RANK
FROM emp_record_table
ORDER BY EXPERIENCE_RANK;

-- Note: RANK() leaves gaps after ties (e.g. three employees tied at rank 3
-- push the next employee to rank 6). DENSE_RANK() would instead continue
-- consecutively (rank 4) with no gap. RANK() is used here because it
-- reflects true competitive standing - useful when comparing an employee's
-- position against the whole workforce, not just distinct experience levels.
