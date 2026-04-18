--Sql views
use faiz
select * from data
-- ============================================
-- WHAT IS A VIEW IN SQL
-- A view is a virtual table that stores a SELECT query
-- ============================================
-- ============================================
-- BEGINNER LEVEL: CREATE A SIMPLE VIEW
-- This view shows all data from the table
-- ============================================
CREATE VIEW view_data
AS
SELECT * FROM data;
-- Using the view like a table
SELECT * FROM view_data;
-- ============================================
-- BEGINNER LEVEL: VIEW WITH SELECTED COLUMNS
-- This view hides unnecessary columns
-- ============================================
CREATE VIEW view_basic
AS
SELECT Name, City, Salery
FROM data;
select * from view_basic
-- ============================================
-- INTERMEDIATE LEVEL: VIEW WITH WHERE CONDITION
-- This view only shows Islamabad employees
-- ============================================
CREATE VIEW view_islamabad
AS
SELECT *
FROM data
WHERE City = 'Islamabad';
-- Display data from filtered view
SELECT * FROM view_islamabad;

