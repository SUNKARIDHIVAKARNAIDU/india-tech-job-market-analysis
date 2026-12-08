-- Create our project database
CREATE DATABASE india_job_market;
-- Select the database
USE india_job_market;
-- Confirm selected database
SELECT DATABASE();


-- Create the job listings table
CREATE TABLE job_listings (
    job_id INT PRIMARY KEY,
    job_title VARCHAR(255),
    company_name VARCHAR(255),
    location VARCHAR(255),
    primary_city VARCHAR(100),
    role_category VARCHAR(100),
    experience_min_yrs DECIMAL(5,2),
    experience_max_yrs DECIMAL(5,2),
    salary_min_lpa DECIMAL(10,2),
    salary_max_lpa DECIMAL(10,2),
    salary_midpoint_lpa DECIMAL(10,2),
    salary_disclosed BOOLEAN,
    work_mode VARCHAR(50),
    is_fresher_friendly BOOLEAN,
    skills_required TEXT,
    scraped_at DATE
);



CREATE TABLE job_listings_staging (
    job_id INT,
    job_title TEXT,
    company_name TEXT,
    company_rating DECIMAL(5,2),
    location TEXT,
    scraped_city VARCHAR(100),
    role_category VARCHAR(100),
    experience_raw TEXT,
    experience_min_yrs DECIMAL(5,2),
    experience_max_yrs DECIMAL(5,2),
    salary_raw TEXT,
    salary_min_lpa DECIMAL(10,2),
    salary_max_lpa DECIMAL(10,2),
    salary_disclosed BOOLEAN,
    skills_required TEXT,
    skills_count INT,
    job_description LONGTEXT,
    posted_date_raw TEXT,
    work_mode VARCHAR(50),
    company_size_bucket VARCHAR(100),
    job_url TEXT,
    data_source VARCHAR(100),
    scraped_at DATE,
    salary_tier VARCHAR(100),
    experience_tier VARCHAR(100),
    is_senior BOOLEAN,
    primary_city VARCHAR(100),
    skill_domain VARCHAR(100),
    salary_midpoint_lpa DECIMAL(10,2),
    days_since_posted DECIMAL(10,2),
    is_fresher_friendly BOOLEAN,
    salary_negotiable BOOLEAN,
    primary_city_clean VARCHAR(100)
);



SHOW TABLES;

DESCRIBE job_listings;







SELECT COUNT(*) AS total_records
FROM job_listings_staging;




SELECT COUNT(*) AS total_records
FROM job_listings_staging;




ALTER TABLE job_listings_staging
MODIFY COLUMN data_source TEXT;


TRUNCATE TABLE job_listings_staging;


SELECT COUNT(*) AS total_records
FROM job_listings_staging;

SELECT job_id, job_title, data_source, scraped_at
FROM job_listings_staging
ORDER BY job_id DESC
LIMIT 10;


SELECT
    COUNT(*) AS total_records,
    MIN(job_id) AS first_job_id,
    MAX(job_id) AS last_job_id,
    COUNT(DISTINCT job_id) AS unique_job_ids
FROM job_listings_staging;

SET SESSION cte_max_recursion_depth = 10000;

WITH RECURSIVE numbers AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1
    FROM numbers
    WHERE n < 9031
)
SELECT numbers.n AS missing_job_id
FROM numbers
LEFT JOIN job_listings_staging j
    ON numbers.n = j.job_id
WHERE j.job_id IS NULL
ORDER BY numbers.n
LIMIT 50;



CREATE USER 'analyst_user'@'localhost'
IDENTIFIED BY 'YOUR_SECURE_PASSWORD';

GRANT ALL PRIVILEGES ON india_job_market.*
TO 'analyst_user'@'localhost';

FLUSH PRIVILEGES;


CREATE USER 'analyst_user'@'localhost'
IDENTIFIED BY 'YOUR_SECURE_PASSWORD';

GRANT ALL PRIVILEGES ON india_job_market.*
TO 'analyst_user'@'localhost';

FLUSH PRIVILEGES;




USE india_job_market;

-- 1. Check total records
SELECT COUNT(*) AS total_jobs
FROM job_listings;

-- 2. Preview first 10 records
SELECT *
FROM job_listings
LIMIT 10;

-- 3. Check Hyderabad job count
SELECT COUNT(*) AS hyderabad_jobs
FROM job_listings
WHERE primary_city = 'Hyderabad';

-- 4. Check jobs by work mode
SELECT
    work_mode,
    COUNT(*) AS total_jobs
FROM job_listings
GROUP BY work_mode
ORDER BY total_jobs DESC;