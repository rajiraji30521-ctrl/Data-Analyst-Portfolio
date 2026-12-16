CREATE TABLE patients (
    patient_id VARCHAR(20),
    age INT,
    gender VARCHAR(20),
    department VARCHAR(50),
    admission_date DATE,
    admission_type VARCHAR(30),
    triage_level VARCHAR(20),
    wait_time_minutes INT,
    length_of_stay INT,
    bed_type VARCHAR(30),
    doctor_id VARCHAR(20),
    treatment_cost NUMERIC(12,2),
    satisfaction_score INT
);

SELECT COUNT(*) AS total_patients
FROM patients;

SELECT
    department,
    COUNT(*) AS total_patients
FROM patients
GROUP BY department
ORDER BY total_patients DESC;

SELECT
    department,
    ROUND(AVG(wait_time_minutes), 2) AS avg_wait_time
FROM patients
GROUP BY department
ORDER BY avg_wait_time DESC;

SELECT *
FROM patients
WHERE admission_type = 'Emergency'
AND wait_time_minutes > 30;

SELECT *
FROM patients
WHERE admission_type = 'Emergency'
AND wait_time_minutes > 30;

SELECT
    patient_id,
    wait_time_minutes,
    CASE
        WHEN wait_time_minutes <= 30 THEN 'Low'
        WHEN wait_time_minutes <= 60 THEN 'Medium'
        ELSE 'High'
    END AS waiting_category
FROM patients;

SELECT
    department,
    CASE
        WHEN wait_time_minutes <= 30 THEN 'Low'
        WHEN wait_time_minutes <= 60 THEN 'Medium'
        ELSE 'High'
    END AS waiting_category,
    COUNT(*) AS patient_count
FROM patients
GROUP BY department, waiting_category
ORDER BY department;

WITH department_wait AS (

    SELECT
        department,
        AVG(wait_time_minutes) AS avg_wait
    FROM patients
    GROUP BY department

)

SELECT *
FROM department_wait
WHERE avg_wait > 60;

WITH patient_count AS (

    SELECT
        department,
        COUNT(*) AS total_patients
    FROM patients
    GROUP BY department

),

waiting_analysis AS (

    SELECT
        department,
        AVG(wait_time_minutes) AS avg_wait
    FROM patients
    GROUP BY department

)

SELECT
    p.department,
    p.total_patients,
    ROUND(w.avg_wait, 2) AS avg_wait
FROM patient_count p
JOIN waiting_analysis w
ON p.department = w.department;

SELECT
    patient_id,
    department,
    treatment_cost,
    RANK() OVER (
        PARTITION BY department
        ORDER BY treatment_cost DESC
    ) AS cost_rank
FROM patients;

WITH ranked_patients AS (

    SELECT
        patient_id,
        department,
        treatment_cost,
        RANK() OVER (
            PARTITION BY department
            ORDER BY treatment_cost DESC
        ) AS patient_rank
    FROM patients

)

SELECT *
FROM ranked_patients
WHERE patient_rank <= 3;

SELECT
    admission_date,
    COUNT(*) AS daily_patients,
    SUM(COUNT(*)) OVER (
        ORDER BY admission_date
    ) AS running_patients
FROM patients
GROUP BY admission_date
ORDER BY admission_date;

WITH monthly_data AS (

    SELECT
        DATE_TRUNC('month', admission_date) AS month,
        COUNT(*) AS total_patients
    FROM patients
    GROUP BY DATE_TRUNC('month', admission_date)

)

SELECT
    month,
    total_patients,
    LAG(total_patients) OVER (
        ORDER BY month
    ) AS previous_month
FROM monthly_data
ORDER BY month;

WITH monthly_data AS (

    SELECT
        DATE_TRUNC('month', admission_date) AS month,
        COUNT(*) AS total_patients
    FROM patients
    GROUP BY DATE_TRUNC('month', admission_date)

),

comparison AS (

    SELECT
        month,
        total_patients,
        LAG(total_patients) OVER (
            ORDER BY month
        ) AS previous_month
    FROM monthly_data

)

SELECT
    month,
    total_patients,
    previous_month,
    total_patients - previous_month AS patient_change
FROM comparison
ORDER BY month;


