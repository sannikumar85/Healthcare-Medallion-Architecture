-- ============================================
-- Healthcare Medallion Project
-- SQL Views
-- ============================================

USE default;

-- Patient Details View
CREATE OR REPLACE VIEW vw_patient_details AS
SELECT
    patient_id,
    first_name,
    last_name,
    gender,
    insurance_provider
FROM dim_patients;


-- Doctor Details View
CREATE OR REPLACE VIEW vw_doctor_details AS
SELECT
    doctor_id,
    first_name,
    last_name,
    specialization,
    hospital_branch
FROM dim_doctors;


-- Appointment Summary View
CREATE OR REPLACE VIEW vw_appointment_summary AS
SELECT
    appointment_id,
    patient_id,
    doctor_id,
    appointment_date,
    appointment_time,
    amount
FROM fact_appointments;


-- Revenue Summary View
CREATE OR REPLACE VIEW vw_revenue_summary AS
SELECT
    appointment_date,
    SUM(amount) AS total_revenue
FROM fact_appointments
GROUP BY appointment_date;


-- Treatment Cost View
CREATE OR REPLACE VIEW vw_treatment_cost AS
SELECT
    treatment_id,
    description,
    cost
FROM treatments;