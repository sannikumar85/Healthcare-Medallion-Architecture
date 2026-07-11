-- Dashboard KPIs

SELECT COUNT(*) AS total_patients
FROM default.dim_patients;

SELECT COUNT(*) AS total_doctors
FROM default.dim_doctors;

SELECT COUNT(*) AS total_appointments
FROM default.fact_appointments;

SELECT COUNT(*) AS total_treatments
FROM default.treatments;

SELECT SUM(amount) AS total_revenue
FROM default.billing;


-- Dashboard data

SELECT
f.patient_id,
f.doctor_id,
f.appointment_date,
b.amount,
b.payment_method,
t.treatment_type
FROM default.fact_appointments f
LEFT JOIN default.billing b
ON f.bill_id = b.bill_id
LEFT JOIN default.treatments t
ON b.treatment_id = t.treatment_id;