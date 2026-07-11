-- Check all tables

SHOW TABLES;

-- Check patient table

SELECT * FROM default.dim_patients LIMIT 10;

-- Check doctor table

SELECT * FROM default.dim_doctors LIMIT 10;

-- Check fact table

SELECT * FROM default.fact_appointments LIMIT 10;