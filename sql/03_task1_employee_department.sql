-- Action 2 (project statement): list of employees and their department
USE employee;
SELECT EMP_ID, FIRST_NAME, LAST_NAME, GENDER, DEPT AS DEPARTMENT
FROM emp_record_table
ORDER BY EMP_ID;
