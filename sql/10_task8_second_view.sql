-- Action 9: "another" view of employees across countries earning > 6000
-- ------------------------------------------------------------------
-- Analysis: Action 8 and Action 9 in the official project statement are
-- worded almost identically ("employees in various countries whose salary
-- is more than six thousand" vs. "employees across different countries who
-- earn a salary greater than 6000"). Both map to the exact same filter
-- condition (SALARY > 6000) against the exact same source table
-- (emp_record_table) with no distinguishing business rule supplied.
--
-- Conclusion: this is a duplicated requirement in the official wording,
-- not two distinct business needs. Rather than creating a second view with
-- identical logic (which would add redundant maintenance overhead with no
-- analytical value), the single view created in 09_task7_salary_view.sql
-- (high_salary_by_country) satisfies both Action 8 and Action 9.
USE employee;
SELECT * FROM high_salary_by_country ORDER BY COUNTRY, SALARY DESC;
