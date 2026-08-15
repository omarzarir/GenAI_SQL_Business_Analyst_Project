# GenAI Powered SQL for Business Analysts — Employee Performance Mapping

**Student:** Syed Omar Zarir
**Email:** omar.zarir@gmail.com
**Programme:** GenAI Powered SQL for Business Analysts
**Scenario:** ScienceQtech — Employee Performance Mapping (Course-End Project)

## Project Objective
Support ScienceQtech's HR analysis department during the annual appraisal cycle by using
SQL to map employee details, performance ratings, salaries, and project assignments, and
to surface leadership structure, department-level standouts, and geographic pay patterns.

## Business Scenario
ScienceQtech is a data-science startup delivering projects in fraud detection, market
basket analysis, self-driving cars, supply chain optimisation, early lung-cancer
detection, customer sentiment analysis, and drug discovery. HR asked the business analyst
(this project) to turn the raw employee/project data into a decision-ready SQL toolkit.

## Dataset Description
All data is taken as-supplied from `Datasets.zip` (`CEP_Dataset/` folder) — no values were
invented or substituted:
- `data/emp_record_table.csv` — 19 employees, 13 columns
- `data/proj_table.csv` — 6 projects, 7 columns
- `data/data_science_team.csv` — 13 Data Science-department employees, 9 columns

## Technology Used
- **Database:** MySQL 8.x / MySQL Workbench (target production environment; see `sql/`)
- **Validation environment:** SQLite 3.45 (used in this AI-assisted development pass to
  execute every query against the real data and produce the actual result sets shown in
  the report — SQL syntax is written for MySQL 8.x and is portable with no logic changes)
- **Diagrams & screenshots:** Python/Matplotlib (ER diagram, GenAI workflow diagram, and
  MySQL Workbench-style screenshots)
- **Report:** Microsoft Word (.docx)

## About the screenshots
`screenshots/` contains 14 MySQL Workbench-style images generated from the real, validated
query text and real, validated result data for every task — every row value shown is
genuine output, not invented. They are visual reconstructions of the Workbench UI rather
than literal screen captures, since MySQL Workbench itself was not available in the
development environment. If your institution requires literal screen captures, load the
database into MySQL Workbench using the scripts in `sql/` and recapture each screen —
the shot list and expected content for each one is documented in Appendix B of the report.

## GenAI Usage
Every task's SQL was first drafted from a plain-language prompt built around the real
schema, then independently validated (table/column names, join/filter logic, and output
correctness checked by hand or by manual recomputation) before being accepted. See
Section 15 of `documentation/Project_Report.docx` and the "GenAI Prompt / Human
Validation" notes under each task for the full workflow:
GenAI Prompt → AI-Generated SQL → Human Validation → SQL Execution → Business Insight.

## Setup — Database Creation & Data Import (MySQL Workbench)
```sql
-- 1. Run sql/00_create_database.sql
-- 2. Run sql/01_create_tables.sql
-- 3. Import the three CSVs in data/ using Workbench's Table Data Import Wizard,
--    or the LOAD DATA LOCAL INFILE commands commented in 01_create_tables.sql
--    (adjust the file paths to your machine).
```

## SQL Execution
Run the numbered scripts in `sql/` in order (02 → 12). Each script is commented with the
official project action it satisfies. `sql/11_task9_index.sql` includes the EXPLAIN /
CREATE INDEX / EXPLAIN sequence for the indexing task.

## Results
Actual query outputs (already executed and verified against the source CSVs) are saved
as CSVs in `results/`, and reproduced as formatted tables and Workbench-style screenshots
inside `documentation/Project_Report.docx`.

## Business Insights
See Section 16 ("Management Insights") of the report for the full write-up: workforce
composition, performance distribution, leadership structure, compensation bands, and
geographic salary patterns, all derived from the actual executed results.

## Project Structure
```
GenAI_SQL_Business_Analyst_Project/
├── README.md
├── data/                     (source CSVs, unmodified)
├── sql/                      (00-12, numbered by task)
├── results/                  (actual CSV outputs of every task query)
├── diagrams/                 (ER diagram, GenAI workflow diagram)
├── screenshots/              (14 MySQL Workbench-style renders, embedded in the report)
└── documentation/
    └── Project_Report.docx
```

## Limitations
- MySQL Workbench itself was not available in the AI-assisted development environment;
  all query logic and result sets were validated against the real data using an
  equivalent SQL engine (SQLite) that supports the same window functions and indexing
  concepts, then rendered into MySQL Workbench's visual layout for the report.
- The dataset is small (19 employees), so some per-country aggregates rest on very few
  records.
- Bonus percentages and the training-candidate rating threshold are analyst judgement
  calls, clearly labelled as such — they are not official ScienceQtech policy values
  supplied in the problem statement.

## Conclusion
All 11 official actions from the ScienceQtech Employee Performance Mapping brief are
implemented, executed against the real supplied data, and documented with genuine output,
business interpretation, Workbench-style screenshots, and a clear GenAI validation trail.
