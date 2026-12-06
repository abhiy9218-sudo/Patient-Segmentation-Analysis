-- CREATING TABLE 
CREATE TABLE public.patient_segmentation(
       id int unique ,
	   age int  not null,
	   sex varchar(20) not null,
	   bmi int not null,
	   children int not null,
	   smoker varchar(20) not null,
	   region varchar(50) not null, 
	   charges bigint not null

);

ALTER TABLE public.patient_segmentation
ALTER COLUMN bmi  TYPE float;

ALTER TABLE public.patient_segmentation
ALTER COLUMN charges  TYPE float;

select * from public.patient_segmentation;

-- Loding the data 
copy public.patient_segmentation
from 'C:\Project_Dataset\MedicalHealthcare Industry\Patient Segmentation Analysis.csv'
delimiter ','
csv header; 

--  cheacking the dataset 
SELECT COUNT(*) AS total_patients
FROM public.patient_segmentation; 

-- Average charges 
SELECT AVG(charges) AS avg_charges
FROM public.patient_segmentation;

-- Average chharges by gender 
SELECT
sex,
AVG(charges) AS avg_charges
FROM public.patient_segmentation
GROUP BY sex;

-- Smoker vs Non - Smoker 
SELECT
smoker,
COUNT(*) AS patients,
AVG(charges) AS avg_charges
FROM public.patient_segmentation
GROUP BY smoker;

-- region wise analysis 
SELECT
region,
COUNT(*) AS patients,
AVG(charges) AS avg_charge
FROM public.patient_segmentation
GROUP BY region
ORDER BY avg_charge DESC;

-- Bmi category 
SELECT
CASE
WHEN bmi < 18.5 THEN 'Underweight'
WHEN bmi < 25 THEN 'Normal'
WHEN bmi < 30 THEN 'Overweight'
ELSE 'Obese'
END AS bmi_category,
COUNT(*) AS patients,
AVG(charges) AS avg_charges
FROM public.patient_segmentation
GROUP BY bmi_category;

-- Age group analysis 
SELECT
CASE
WHEN age BETWEEN 18 AND 30 THEN 'Young'
WHEN age BETWEEN 31 AND 50 THEN 'Middle Age'
ELSE 'Senior'
END AS age_group,
COUNT(*) AS patients,
AVG(charges) AS avg_charges
FROM public.patient_segmentation
GROUP BY age_group
ORDER BY avg_charges DESC;

-- Top 10 Highest Charges
SELECT *
FROM public.patient_segmentation
ORDER BY charges DESC
LIMIT 10;

-- Correlation Between Smoking and Cost
SELECT
smoker,
MIN(charges),
MAX(charges),
AVG(charges)
FROM public.patient_segmentation
GROUP BY smoker;

