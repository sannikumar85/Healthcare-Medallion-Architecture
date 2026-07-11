-- ============================================
-- Healthcare Medallion Project
-- Procedure Like SQL Scripts
-- ============================================

USE default;

-- Total Patients
SELECT COUNT(*) AS total_patients
FROM dim_patients;


-- Total Doctors
SELECT COUNT(*) AS total_doctors
FROM dim_doctors;


-- Total Appointments
SELECT COUNT(*) AS total_appointments
FROM fact_appointments;


-- Total Revenue
SELECT SUM(amount) AS total_revenue
FROM fact_appointments;


-- Average Billing
SELECT ROUND(AVG(amount),2) AS average_bill
FROM fact_appointments;