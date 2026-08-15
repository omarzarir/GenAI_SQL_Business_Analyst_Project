-- Action 4: leadership positions (Manager, President, CEO)
USE employee;
SELECT EMP_ID, FIRST_NAME, ROLE, DEPT
FROM emp_record_table
WHERE UPPER(ROLE) IN ('MANAGER', 'PRESIDENT', 'CEO')
ORDER BY ROLE, EMP_ID;
