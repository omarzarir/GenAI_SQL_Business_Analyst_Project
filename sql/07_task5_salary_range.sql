-- Action 6: min/max salary grouped by role
USE employee;
SELECT ROLE, MIN(SALARY) AS MIN_SALARY, MAX(SALARY) AS MAX_SALARY
FROM emp_record_table
GROUP BY ROLE
ORDER BY MAX_SALARY DESC;
