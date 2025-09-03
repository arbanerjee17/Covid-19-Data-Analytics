CREATE DATABASE covid_project;
USE covid_project;
CREATE TABLE covid_data (
    location VARCHAR(50),
    date DATE,
    total_cases INT,
    new_cases INT,
    total_deaths INT,
    new_deaths INT,
    total_vaccinations INT,
    people_fully_vaccinated INT
);
SELECT * FROM COVID_DATA;
USE covid_project;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/sample_covid_data.csv'
INTO TABLE covid_data
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(location, date, total_cases, new_cases, total_deaths, new_deaths, total_vaccinations, people_fully_vaccinated);
SELECT * FROM covid_data LIMIT 10;
SELECT COUNT(*) FROM covid_data;
SELECT * FROM covid_data LIMIT 10;
SET SQL_SAFE_UPDATES = 0;
UPDATE covid_data SET total_cases = 0 WHERE total_cases IS NULL;
UPDATE covid_data SET new_cases = 0 WHERE new_cases IS NULL;
ALTER TABLE covid_data ADD PRIMARY KEY (location, date);
ALTER TABLE covid_data ADD id INT AUTO_INCREMENT PRIMARY KEY;

-- View first 10 rows
SELECT * FROM covid_data LIMIT 10;

-- Count total records
SELECT COUNT(*) FROM covid_data;

-- See all countries available
SELECT DISTINCT location FROM covid_data;
SELECT location, 
       MAX(total_cases) AS total_cases, 
       MAX(total_deaths) AS total_deaths
FROM covid_data
WHERE location = 'India';
SELECT location, 
       MAX(total_cases) AS total_cases, 
       MAX(total_deaths) AS total_deaths
FROM covid_data
GROUP BY location
ORDER BY total_cases DESC;
SELECT date, total_cases, total_deaths
FROM covid_data
WHERE location = 'India'
ORDER BY date;
SELECT date, new_cases, new_deaths
FROM covid_data
WHERE location = 'Brazil'
ORDER BY date;
SELECT location, MAX(total_vaccinations) AS vaccinations
FROM covid_data
GROUP BY location
ORDER BY vaccinations DESC
LIMIT 5;
SELECT location, MAX(people_fully_vaccinated) AS fully_vaccinated
FROM covid_data
WHERE location = 'United States';


DESCRIBE covid_data;

SELECT COUNT(*) FROM covid_data;
SELECT * FROM covid_data LIMIT 5;
SELECT location, 
       MAX(COALESCE(total_cases,0)) AS total_cases, 
       MAX(COALESCE(total_deaths,0)) AS total_deaths,
       (MAX(COALESCE(total_deaths,0)) / NULLIF(MAX(COALESCE(total_cases,0)),0)) * 100 AS death_rate
FROM covid_data
GROUP BY location
ORDER BY death_rate DESC
LIMIT 10;

SELECT location, date, new_cases
FROM covid_data
ORDER BY new_cases DESC
LIMIT 5;

-- Cases trend in India
SELECT date, total_cases, total_deaths
FROM covid_data
WHERE location = 'India'
ORDER BY date;

-- Vaccination trend in United States
SELECT date, total_vaccinations, people_fully_vaccinated
FROM covid_data
WHERE location = 'United States'
ORDER BY date;

SELECT location, 
       MAX(people_fully_vaccinated) AS fully_vaccinated, 
       MAX(total_cases) AS total_cases
FROM covid_data
GROUP BY location
ORDER BY fully_vaccinated DESC
LIMIT 10;

SELECT location, MAX(total_cases) AS highest_cases
FROM covid_data
GROUP BY location
ORDER BY highest_cases DESC
LIMIT 10;

SELECT location, MAX(total_deaths) AS highest_deaths
FROM covid_data
GROUP BY location
ORDER BY highest_deaths DESC
LIMIT 10;

SELECT date, new_cases
FROM covid_data
WHERE location = 'India'
ORDER BY date;

SELECT location, 
       MAX(total_cases) AS total_cases,
       MAX(total_deaths) AS total_deaths,
       ROUND((MAX(total_deaths) / NULLIF(MAX(total_cases), 0)) * 100, 2) AS death_rate_percent
FROM covid_data
GROUP BY location
ORDER BY death_rate_percent DESC
LIMIT 10;

SELECT DISTINCT location
FROM covid_data
WHERE total_deaths = 0;

SELECT location, MIN(date) AS first_case_date
FROM covid_data
WHERE total_cases > 0
GROUP BY location
ORDER BY first_case_date;

DELETE t1 
FROM covid_data t1
JOIN covid_data t2 
  ON t1.location = t2.location 
 AND t1.date = t2.date 
 AND t1.id > t2.id;
 
 ALTER TABLE covid_data 
MODIFY COLUMN total_cases BIGINT,
MODIFY COLUMN total_deaths BIGINT;

CREATE INDEX idx_location_date ON covid_data(location, date);
SELECT * FROM COVID_DATA;
SELECT location, 
       MAX(total_cases) AS total_cases, 
       MAX(total_deaths) AS total_deaths,
       MAX(total_vaccinations) AS vaccinations
FROM covid_data
GROUP BY location
ORDER BY total_cases DESC
LIMIT 10;
SELECT 
    location,
    MAX(total_deaths) AS total_deaths
FROM covid_data
GROUP BY location
ORDER BY total_deaths DESC
LIMIT 10;

SELECT 
    location,
    MAX(people_fully_vaccinated) AS fully_vaccinated,
    MAX(total_vaccinations) AS total_vaccinations,
    (MAX(people_fully_vaccinated) / NULLIF(MAX(total_vaccinations),0)) * 100 AS full_vaccination_rate
FROM covid_data
GROUP BY location
ORDER BY full_vaccination_rate DESC
LIMIT 10;

SELECT 
    location,
    MAX(total_cases) AS total_cases,
    MAX(total_deaths) AS total_deaths,
    (MAX(total_deaths) / NULLIF(MAX(total_cases), 0)) * 100 AS death_rate_percent
FROM covid_data
GROUP BY location
ORDER BY death_rate_percent DESC
LIMIT 10;

































