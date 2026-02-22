CREATE TABLE hospital_data(
		Hospital_name	VARCHAR(100),
		Location 	VARCHAR(100),
		Department	VARCHAR(100),
		Doctors_count	INT,
		Patients_count	INT,
		Admission_date	DATE,
		Discharge_date  DATE,
		Medical_expenses NUMERIC(20,2)

);

SELECT * FROM hospital_data;
drop table hospital_data;



--1. Total Number of Patients
 --Write an SQL query to find the total number of patients across all hospitals.

SELECT SUM(patients_count) as total_patients
FROM hospital_data;

SELECT * FROM hospital_data;
 
------------------------------------------------------

--2. Average Number of Doctors per Hospital
-- Retrieve the average count of doctors available in each hospital.

SELECT hospital_name, AVG(doctors_count) as average_dc
FROM hospital_data
group by hospital_name;


 
SELECT * FROM hospital_data;
------------------------------------------------------------
--3. Top 3 Departments with the Highest Number of Patients
-- Find the top 3 hospital departments that have the highest number of patients.
 SELECT department , sum(patients_count) as highest_p
 FROM hospital_data 
 GROUP BY department 
 ORDER BY highest_p DESC
 LIMIT 3;
 
 ----------------------------------------------------
--4. Hospital with the Maximum Medical Expenses
--Identify the hospital that recorded the highest medical expenses.
 SELECT hospital_name , sum(medical_expenses) as highest_me
 FROM hospital_data 
 GROUP BY hospital_name 
 ORDER BY highest_me DESC
 LIMIT 1;

SELECT * FROM hospital_data;
-------------------------------------------------
--5. Daily Average Medical Expenses
--Calculate the average medical expenses per day for each hospital.

SELECT hospital_name , AVG(medical_expenses) as average_per_day
FROM hospital_data
GROUP BY hospital_name;
--------------------------------------------------------
--6. Longest Hospital Stay
--Find the patient with the longest stay by calculating the difference between
--Discharge Date and Admission Date.

SELECT *,(discharge_date-admission_date) as longest_stay
FROM hospital_data
ORDER BY longest_stay Desc limit 1 ;


---------------------------------------------------
--7. Total Patients Treated Per City
-- Count the total number of patients treated in each city.
SELECT location, SUM(patients_count) as total_patients
FROM hospital_data
GROUP BY location;


------------------------------------------------ 
--8. Average Length of Stay Per Department
-- Calculate the average number of days patients spend in each department.
SELECT department,AVG(discharge_date-admission_date) as avg_stay
FROM hospital_data
group by department;

SELECT * FROM hospital_data;
---------------------------------------------
--9. Identify the Department with the Lowest Number of Patients
-- Find the department with the least number of patients.
SELECT department ,SUM(patients_count) AS LOWEST_P
FROM hospital_data
group by department
ORDER BY LOWEST_P ASC
LIMIT 1;

----------------------------------------
--10. Monthly Medical Expenses Report
--Group the data by month and calculate the total medical expenses for each month.

SELECT EXTRACT(MONTH FROM Admission_date) AS month, 
       SUM(Medical_expenses) AS total_expenses
FROM hospital_data
GROUP BY month;


*/


