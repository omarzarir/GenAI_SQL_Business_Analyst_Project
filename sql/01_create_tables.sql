-- ============================================================
-- 01_create_tables.sql
-- Table structures matching the supplied CSV schemas exactly
-- ============================================================
USE employee;

DROP TABLE IF EXISTS emp_record_table;
CREATE TABLE emp_record_table (
    EMP_ID       VARCHAR(10) PRIMARY KEY,
    FIRST_NAME   VARCHAR(50),
    LAST_NAME    VARCHAR(50),
    GENDER       VARCHAR(5),
    ROLE         VARCHAR(50),
    DEPT         VARCHAR(50),
    EXP          INT,
    COUNTRY      VARCHAR(50),
    CONTINENT    VARCHAR(50),
    SALARY       INT,
    EMP_RATING   INT,
    MANAGER_ID   VARCHAR(10),
    PROJ_ID      VARCHAR(10)
);

DROP TABLE IF EXISTS proj_table;
CREATE TABLE proj_table (
    PROJECT_ID    VARCHAR(10) PRIMARY KEY,
    PROJ_NAME     VARCHAR(100),
    DOMAIN        VARCHAR(50),
    START_DATE    DATE,
    CLOSURE_DATE  DATE,
    DEV_QTR       VARCHAR(5),
    STATUS        VARCHAR(20)
);

DROP TABLE IF EXISTS data_science_team;
CREATE TABLE data_science_team (
    EMP_ID       VARCHAR(10) PRIMARY KEY,
    FIRST_NAME   VARCHAR(50),
    LAST_NAME    VARCHAR(50),
    GENDER       VARCHAR(5),
    ROLE         VARCHAR(50),
    DEPT         VARCHAR(50),
    EXP          INT,
    COUNTRY      VARCHAR(50),
    CONTINENT    VARCHAR(50)
);

-- NOTE: proj_table dates in the source CSV are supplied in two different
-- formats (DD-MM-YYYY, e.g. 04-06-2021, and M/D/YYYY, e.g. 6/20/2021).
-- To load these into a MySQL DATE column without altering their business
-- meaning, either:
--   (a) normalise both formats to YYYY-MM-DD before/during LOAD DATA using
--       STR_TO_DATE() with the correct format mask per column, or
--   (b) stage the raw values in a VARCHAR column first, then convert with
--       a single UPDATE using STR_TO_DATE(), verifying each row manually
--       because the source mixes DD-MM and MM-DD ordering.
-- This project stages dates as VARCHAR on import and converts them
-- explicitly in 02_data_quality.sql so no date value is silently altered.

-- Import (run from MySQL Workbench with "Table Data Import Wizard",
-- or via LOAD DATA LOCAL INFILE as below - adjust the path to your machine):

-- LOAD DATA LOCAL INFILE 'data_science_team.csv'
-- INTO TABLE data_science_team
-- FIELDS TERMINATED BY ',' ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS;

-- LOAD DATA LOCAL INFILE 'emp_record_table.csv'
-- INTO TABLE emp_record_table
-- FIELDS TERMINATED BY ',' ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS
-- (EMP_ID, FIRST_NAME, LAST_NAME, GENDER, ROLE, DEPT, EXP, COUNTRY, CONTINENT,
--  SALARY, EMP_RATING, @MGR, @PROJ)
-- SET MANAGER_ID = NULLIF(@MGR,'NULL'),
--     PROJ_ID   = NULLIF(NULLIF(@PROJ,'NULL'),'NA');

-- LOAD DATA LOCAL INFILE 'proj_table.csv'
-- INTO TABLE proj_table
-- FIELDS TERMINATED BY ',' ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS;
