USE Emade_Dev
SELECT * 
FROM

[dbo].[healthcare_dataset]


-- 1.  Counting Total Record in Database Healthcare;
SELECT COUNT(*) 
FROM healthcare_dataset

-- 2. Finding maximum age of patient admitted Healthcare;
SELECT MAX(Age)
AS Maximum_Age
FROM healthcare_dataset

-- 3. Finding Average age of hospitalized patients Healthcare;
SELECT AVG (Age) 
as Average_Age
FROM healthcare_dataset

-- 4. Calculating Patients Hospitalized Age-wise from Maximum to Minimum

SELECT Age, COUNT(*)
AS Total
FROM healthcare_dataset
GROUP BY Age
ORDER BY Age DESC

-- 5. Calculating Maximum Count of patients on basis of total patients hospitalized with respect to age.
SELECT Age, COUNT (*) 
AS Total_PatientsHospitalized
FROM healthcare_dataset
GROUP BY Age
ORDER BY Total_PatientsHospitalized DESC

-- 6. Ranking Age on the number of patients Hospitalized 
SELECT Age,COUNT (*)
AS Total_Number_of_Patients, 
RANK() OVER (ORDER BY COUNT(*))
AS Age_Rank
FROM healthcare_dataset
GROUP BY Age
ORDER BY Total_Number_of_Patients ASC


--7.Finding Count of Medical Condition of patients and lisitng it by maximum no of patients.
--all patients based on their conditions

SELECT Medical_Condition, COUNT(*)
AS Patients
FROM healthcare_dataset
GROUP BY Medical_Condition
ORDER BY Patients DESC

--8Finding rank & maximum number of medicines recommended to patients based on medical condition pertaining to them 
SELECT Medical_Condition, Medication, COUNT(Medication)
AS number_of_Medicines,
RANK() OVER (ORDER BY COUNT(Medication)) AS Conditions_Rank
FROM healthcare_dataset
GROUP BY Medical_Condition, Medication
ORDER BY number_of_Medicines ASC

--9 Most preffered insurance provider by patients hospitalized 
SELECT Insurance_Provider, COUNT(Insurance_Provider)
AS Patients
FROM healthcare_dataset
GROUP BY Insurance_Provider
ORDER BY Patients DESC

-- 10 Finding out most preffered hospital
SELECT Hospital, COUNT(Hospital)
AS All_Patients
FROM healthcare_dataset
GROUP BY Hospital
ORDER BY All_Patients DESC

-- 10 Finding out most preffered hospital
SELECT Top 10 Hospital, COUNT(Hospital)
AS All_Patients
FROM healthcare_dataset
GROUP BY Hospital
ORDER BY All_Patients DESC


-- 11Identifying average billing amount by medical condition
SELECT Medical_Condition, ROUND( AVG(Billing_Amount),2)
AS AVG_Billing_Amount
FROM healthcare_dataset
GROUP BY Medical_Condition
ORDER BY AVG_Billing_Amount DESC

--12 Finding billing amount of patients admitted and number of days spent in respective hospital 
SELECT Hospital, SUM(Billing_Amount)
AS Total_Billing
FROM healthcare_dataset
GROUP BY Hospital
ORDER BY Total_Billing DESC


SELECT Medical_Condition, Name, Hospital,
DATEDIFF(DAY,Date_of_Admission,Discharge_date) as Number_of_Days, 
SUM(ROUND(Billing_Amount,2)) OVER(Partition by Hospital ORDER BY Hospital DESC) AS Total_Amount
FROM healthcare_dataset
ORDER BY Medical_Condition


-- 13. Finding Total number of days sepnt by patient in an hospital for given medical condition
SELECT Name, Medical_Condition, 
ROUND(Billing_Amount,2) as Billing_Amount, 
Hospital, 
DATEDIFF(DAY,Date_of_Admission,Discharge_Date) as Total_Hospitalized_days
FROM healthcare_dataset


-- 14. Finding Hospitals which were successful in discharging patients after having test results as 'Normal' with count of days taken to get results to Normal
SELECT Medical_Condition, Hospital, 
DATEDIFF(DAY, Date_of_Admission,Discharge_Date) as Total_Hospitalized_days,Test_results
FROM healthcare_dataset
WHERE Test_results LIKE 'Normal'
ORDER BY Medical_Condition, Hospital


-- 15. Calculate number of blood types of patients which lies betwwen age 20 to 45
SELECT Age, Blood_type,
COUNT(Blood_Type) as Count_Blood_Type
FROM healthcare_dataset
WHERE AGE BETWEEN 20 AND 45
GROUP BY Age, Blood_type
ORDER BY Blood_Type DESC


-- 16. Find how many of patient are Universal Blood Donor and Universal Blood reciever
SELECT DISTINCT (SELECT Count(Blood_Type) 
FROM healthcare_dataset
WHERE Blood_Type IN ('O-')) AS Universal_Blood_Donor, 
(SELECT Count(Blood_Type) 
FROM healthcare_dataset
WHERE Blood_Type  IN ('AB+')) as Universal_Blood_reciever
FROM healthcare_dataset


--17 Provide a list of hospitals along with the count of patients admitted in the year 2024 and 2025
SELECT Hospital, COUNT(Hospital)
AS Total_Hospitalized_Patients
FROM healthcare_dataset
WHERE YEAR (Date_of_Admission) IN (2024,2025)
GROUP BY Hospital
ORDER BY Total_Hospitalized_Patients DESC


--18 Find the average, minimum and maximum billing amount for each insurance provider
SELECT Insurance_Provider AS Insurance_Providers,  
       ROUND (AVG(Billing_Amount),2) AS AVG_Billing_Amount, 
       ROUND (MIN(Billing_Amount),2) AS  MIN_Billing_Amount,
	  ROUND (MAX(Billing_Amount),2) AS MAX_Billing_Amount

FROM healthcare_dataset
GROUP BY Insurance_Provider
ORDER BY MAX_Billing_Amount DESC



--19 create a new column that categorizes patients as high, medium, or low risk based on their medical condition
SELECT DISTINCT Medical_Condition
FROM healthcare_dataset

SELECT Medical_Condition AS Patients_Conditions,

CASE WHEN Medical_Condition IN ('Cancer')
     THEN 'High'
	 WHEN Medical_Condition IN ('Diabetes', 'Hypertension','Asthma')
	 THEN 'Medium'
	 WHEN Medical_Condition IN ('Obesity', 'Arthritis')
	 THEN 'Low'
END AS Risk_Level
FROM healthcare_dataset
GROUP BY Medical_Condition
