-- select all dashboard
SELECT 
    *
FROM
    health_statistics.health_stat;

-- check the countries involved and group by the country
SELECT 
    country, COUNT(country)
FROM
    health_statistics.health_stat
GROUP BY country;

-- checked for the occurence in souithafrica
SELECT 
    *
FROM
    health_statistics.health_stat
WHERE
    country LIKE '%south%';

-- checked for the total no of female with covid
SELECT 
    *
FROM
    health_statistics.health_stat
WHERE
    Disease_name LIKE '%covid%'
        AND gender LIKE 'Female';


-- altered diseaseName 
ALTER TABLE health_statistics.health_stat 
RENAME COLUMN `Disease Name` TO Disease_name;

ALTER TABLE health_statistics.health_stat 
RENAME COLUMN `Age Group` TO Age_group;


-- checked for the total occurence of each disease
SELECT 
    disease_name, COUNT(disease_name) Total_occurence
FROM
    health_statistics.health_stat
GROUP BY disease_name;

SELECT 
    SUM(Age_Group),
    age_group,
    Disease_Name,
    COUNT(disease_name) Total_occurence
FROM
    health_statistics.health_stat
GROUP BY age_group , Disease_name;
 
 
 -- grouped age group to check the no of each age range 
SELECT 
    CASE
        WHEN age_group LIKE '0-18' THEN 'Young age'
        WHEN age_group LIKE '36-60' THEN 'Middle age'
        WHEN age_group LIKE '61+' THEN 'Old age'
        ELSE 'Others'
    END AS Age_grade,
    COUNT(age_group),
    age_group
FROM
    health_statistics.health_stat
GROUP BY Age_grade , age_group;
 
 
 -- checking for null
SELECT * FROM (
    SELECT *,
           ROW_NUMBER() OVER(PARTITION BY LOWER(disease_name), LOWER(country) 
                             ORDER BY (SELECT NULL)) AS Rowed
    FROM health_statistics.health_stat
) AS subquery_alias
WHERE Rowed = 1;

-- delete duplicate 
WITH Duplicates AS (
    SELECT *,
           ROW_NUMBER() OVER(
               PARTITION BY LOWER(disease_name), LOWER(country) 
               ORDER BY (SELECT NULL)
           ) AS Rowed
    FROM health_statistics.health_stat
)
DELETE FROM Duplicates WHERE Rowed > 1;

