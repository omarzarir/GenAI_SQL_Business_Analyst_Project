-- Action 10: check execution plan, then index FIRST_NAME to speed up
-- looking up the employee named 'Eric'
USE employee;

-- STEP 1: Execution plan BEFORE the index exists
EXPLAIN SELECT * FROM emp_record_table WHERE FIRST_NAME = 'Eric';
-- Run this in MySQL Workbench and capture the output (Screenshot 11).
-- Expect type = ALL (full table scan), key = NULL, since no index
-- currently covers FIRST_NAME.

SELECT * FROM emp_record_table WHERE FIRST_NAME = 'Eric';

-- STEP 2: Create the index
CREATE INDEX idx_emp_first_name ON emp_record_table (FIRST_NAME);

-- STEP 3: Execution plan AFTER the index exists
EXPLAIN SELECT * FROM emp_record_table WHERE FIRST_NAME = 'Eric';
-- Capture this as Screenshot 13. Expect type = ref (or const),
-- key = idx_emp_first_name, rows examined dropping close to 1.
