-- CREATE DATABASE
CREATE DATABASE HOSPITAL_MANAGEMENT;

-- CREATE TABLE
CREATE TABLE Hospital_Data (
    Hospital_ID INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    Hospital_Name VARCHAR(100),
    Location VARCHAR(100),
    Department VARCHAR(100),
    Doctors_Count INT,
    Patients_Count INT,
    Admission_Date DATE,
    Discharge_Date DATE,
    Medical_Expenses DECIMAL(10, 2)
);

-- TEST THE STRUCTURE
SELECT * FROM HOSPITAL_DATA;

-- SET DATESTYLE = DMY
SET DATESTYLE = 'DMY';

-- IMPORT CSV FILE
COPY HOSPITAL_DATA(HOSPITAL_NAME, LOCATION, DEPARTMENT, DOCTORS_COUNT, PATIENTS_COUNT, ADMISSION_DATE, DISCHARGE_DATE, MEDICAL_EXPENSES)
FROM 'E:\New_Folder\Importants\Data Analytics\SQL\Projects\Online Book Store\Assignment\Hospital_Data.csv'
CSV HEADER;

-- ANSWERING THE QUERY QUESTIONS
-- 1. Total Number of Patients 
	-- Write an SQL query to find the total number of patients across all hospitals.
SELECT SUM(PATIENTS_COUNT) AS TOTAL_PATIENTS
FROM HOSPITAL_DATA;


-- 2. Average Number of Doctors per Hospital 
	-- Retrieve the average count of doctors available in each hospital.
SELECT ROUND(AVG(DOCTORS_COUNT), 2) AS AVERAGE_DOCTORS
FROM HOSPITAL_DATA;


-- 3. Top 3 Departments with the Highest Number of Patients 
	-- Find the top 3 hospital departments that have the highest number of patients.
SELECT HOSPITAL_ID, HOSPITAL_NAME, DEPARTMENT, SUM(PATIENTS_COUNT) AS TOTAL_PATIENTS
FROM HOSPITAL_DATA
GROUP BY HOSPITAL_ID, HOSPITAL_NAME, DEPARTMENT
ORDER BY TOTAL_PATIENTS DESC
LIMIT 3;


-- 4. Hospital with the Maximum Medical Expenses 
	-- Identify the hospital that recorded the highest medical expenses.
SELECT HOSPITAL_ID, HOSPITAL_NAME, SUM(MEDICAL_EXPENSES) AS TOTAL_MEDICAL_EXPENSES
FROM HOSPITAL_DATA
GROUP BY HOSPITAL_ID, HOSPITAL_NAME
ORDER BY TOTAL_MEDICAL_EXPENSES DESC
LIMIT 1;


-- 5. Daily Average Medical Expenses 
	-- Calculate the average medical expenses per day for each hospital.
SELECT HOSPITAL_ID, HOSPITAL_NAME, ADMISSION_DATE, ROUND(AVG(MEDICAL_EXPENSES), 2) AS AVG_DAILY_EXPENSES
FROM HOSPITAL_DATA
GROUP BY HOSPITAL_ID, HOSPITAL_NAME, ADMISSION_DATE
ORDER BY AVG_DAILY_EXPENSES DESC;


-- 6. Longest Hospital Stay 
	-- Find the patient with the longest stay by calculating the difference between Discharge Date and Admission Date.
SELECT HOSPITAL_ID, HOSPITAL_NAME, DEPARTMENT, ADMISSION_DATE, DISCHARGE_DATE,
	(DISCHARGE_DATE - ADMISSION_DATE) AS STAY_DAYS
FROM HOSPITAL_DATA
ORDER BY STAY_DAYS DESC
LIMIT 1;


-- 7. Total Patients Treated Per City 
	-- Count the total number of patients treated in each city.
SELECT LOCATION AS CITY, SUM(PATIENTS_COUNT) AS TOTAL_PATIENTS
FROM HOSPITAL_DATA
GROUP BY CITY;


-- 8. Average Length of Stay Per Department 
	-- Calculate the average number of days patients spend in each department.
SELECT DEPARTMENT, ROUND(AVG(DISCHARGE_DATE - ADMISSION_DATE), 2) AS AVG_DAYS_SPEND
FROM HOSPITAL_DATA
GROUP BY DEPARTMENT;


-- 9. Identify the Department with the Lowest Number of Patients 
	-- Find the department with the least number of patients.
SELECT DEPARTMENT, SUM(PATIENTS_COUNT) AS TOTAL_PATIENTS
FROM HOSPITAL_DATA
GROUP BY DEPARTMENT
ORDER BY TOTAL_PATIENTS
LIMIT 1;


-- 10. Monthly Medical Expenses Report 
	-- Group the data by month and calculate the total medical expenses for each month.
SELECT DATE_TRUNC('MONTH', ADMISSION_DATE)::DATE AS MONTH,
	SUM(MEDICAL_EXPENSES) AS TOTAL_MEDICAL_EXPENSES
FROM HOSPITAL_DATA
GROUP BY MONTH
ORDER BY MONTH;

