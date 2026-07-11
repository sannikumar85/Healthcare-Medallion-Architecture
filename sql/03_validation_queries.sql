-- Number of records

SELECT COUNT(*) FROM default.dim_patients;

SELECT COUNT(*) FROM default.dim_doctors;

SELECT COUNT(*) FROM default.fact_appointments;

SELECT COUNT(*) FROM default.billing;

SELECT COUNT(*) FROM default.treatments;


-- Check null values

SELECT *
FROM default.dim_patients
WHERE patient_id IS NULL;

SELECT *
FROM default.dim_doctors
WHERE doctor_id IS NULL;