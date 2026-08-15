-- Action 8: view of employees across countries with SALARY > 6000
USE employee;
DROP VIEW IF EXISTS high_salary_by_country;
CREATE VIEW high_salary_by_country AS
SELECT EMP_ID, FIRST_NAME, LAST_NAME, ROLE, DEPT, COUNTRY, SALARY
FROM emp_record_table
WHERE SALARY > 6000;

SELECT * FROM high_salary_by_country ORDER BY COUNTRY, SALARY DESC;
