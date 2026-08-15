-- Action 3: EMP_RATING classification (<2, 2-4, >4)
USE employee;
SELECT EMP_ID, FIRST_NAME, LAST_NAME, GENDER, DEPT AS DEPARTMENT, EMP_RATING,
    CASE
        WHEN EMP_RATING < 2 THEN 'Low Performance'
        WHEN EMP_RATING BETWEEN 2 AND 4 THEN 'Moderate Performance'
        WHEN EMP_RATING > 4 THEN 'High Performance'
    END AS PERFORMANCE_CATEGORY
FROM emp_record_table
ORDER BY EMP_RATING;
