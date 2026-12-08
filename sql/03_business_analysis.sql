USE india_job_market;

-- QUERY 1: Top 10 most demanded job roles

SELECT
    job_title,
    COUNT(*) AS total_openings
FROM job_listings
GROUP BY job_title
ORDER BY total_openings DESC
LIMIT 10;



-- QUERY 2: Top 10 cities by job openings

SELECT
    primary_city,
    COUNT(*) AS total_openings
FROM job_listings
GROUP BY primary_city
ORDER BY total_openings DESC
LIMIT 10;


-- QUERY 3: Hyderabad job market analysis

SELECT
    job_title,
    COUNT(*) AS total_openings
FROM job_listings
WHERE primary_city = 'Hyderabad'
GROUP BY job_title
ORDER BY total_openings DESC
LIMIT 10;


-- QUERY 4: Fresher-friendly opportunities in Hyderabad

SELECT
    COUNT(*) AS total_jobs,

    SUM(
        CASE
            WHEN is_fresher_friendly = TRUE THEN 1
            ELSE 0
        END
    ) AS fresher_friendly_jobs,

    SUM(
        CASE
            WHEN is_fresher_friendly = FALSE THEN 1
            ELSE 0
        END
    ) AS non_fresher_jobs,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN is_fresher_friendly = TRUE THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS fresher_friendly_percentage

FROM job_listings
WHERE primary_city = 'Hyderabad';


-- QUERY 5: Work mode distribution in Hyderabad

SELECT
    work_mode,
    COUNT(*) AS total_jobs,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM job_listings
         WHERE primary_city = 'Hyderabad'),
        2
    ) AS percentage
FROM job_listings
WHERE primary_city = 'Hyderabad'
GROUP BY work_mode
ORDER BY total_jobs DESC;



-- QUERY 6: Average disclosed salary by job role in Hyderabad

SELECT
    job_title,
    COUNT(*) AS disclosed_salary_jobs,
    ROUND(AVG(salary_min_lpa), 2) AS avg_min_salary_lpa,
    ROUND(AVG(salary_max_lpa), 2) AS avg_max_salary_lpa,
    ROUND(AVG(salary_midpoint_lpa), 2) AS avg_salary_lpa
FROM job_listings
WHERE primary_city = 'Hyderabad'
  AND salary_disclosed = TRUE
  AND salary_midpoint_lpa > 0
GROUP BY job_title
HAVING COUNT(*) >= 3
ORDER BY avg_salary_lpa DESC;


-- QUERY 7: India vs Hyderabad job demand

SELECT
    job_title,

    COUNT(*) AS india_job_count,

    SUM(
        CASE
            WHEN primary_city = 'Hyderabad' THEN 1
            ELSE 0
        END
    ) AS hyderabad_job_count,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN primary_city = 'Hyderabad' THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS hyderabad_share_percentage

FROM job_listings

GROUP BY job_title

HAVING COUNT(*) >= 50

ORDER BY hyderabad_job_count DESC

LIMIT 15;




-- QUERY 8: Average experience requirement by job role

SELECT
    job_title,
    COUNT(*) AS total_jobs,

    ROUND(
        AVG(experience_min_yrs), 2
    ) AS avg_min_experience,

    ROUND(
        AVG(experience_max_yrs), 2
    ) AS avg_max_experience

FROM job_listings

WHERE primary_city = 'Hyderabad'
  AND experience_min_yrs IS NOT NULL

GROUP BY job_title

HAVING COUNT(*) >= 3

ORDER BY avg_min_experience DESC;




-- QUERY 9: Technical skills demand in Hyderabad

SELECT
    'Python' AS skill,
    SUM(CASE
        WHEN LOWER(skills_required) LIKE '%python%'
        THEN 1 ELSE 0
    END) AS job_count
FROM job_listings
WHERE primary_city = 'Hyderabad'

UNION ALL

SELECT
    'SQL',
    SUM(CASE
        WHEN LOWER(skills_required) LIKE '%sql%'
        THEN 1 ELSE 0
    END)
FROM job_listings
WHERE primary_city = 'Hyderabad'

UNION ALL

SELECT
    'Excel',
    SUM(CASE
        WHEN LOWER(skills_required) LIKE '%excel%'
        THEN 1 ELSE 0
    END)
FROM job_listings
WHERE primary_city = 'Hyderabad'

UNION ALL

SELECT
    'Power BI',
    SUM(CASE
        WHEN LOWER(skills_required) LIKE '%power bi%'
          OR LOWER(skills_required) LIKE '%powerbi%'
        THEN 1 ELSE 0
    END)
FROM job_listings
WHERE primary_city = 'Hyderabad'

UNION ALL

SELECT
    'Tableau',
    SUM(CASE
        WHEN LOWER(skills_required) LIKE '%tableau%'
        THEN 1 ELSE 0
    END)
FROM job_listings
WHERE primary_city = 'Hyderabad'

ORDER BY job_count DESC;





-- QUERY 10: Salary disclosure analysis in Hyderabad

SELECT
    COUNT(*) AS total_jobs,

    SUM(
        CASE
            WHEN salary_disclosed = TRUE THEN 1
            ELSE 0
        END
    ) AS disclosed_salary_jobs,

    SUM(
        CASE
            WHEN salary_disclosed = FALSE THEN 1
            ELSE 0
        END
    ) AS undisclosed_salary_jobs,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN salary_disclosed = TRUE THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS salary_disclosure_percentage

FROM job_listings
WHERE primary_city = 'Hyderabad';





-- QUERY 11: Top companies by job listings in Hyderabad

SELECT
    company_name,
    COUNT(*) AS total_openings,
    COUNT(DISTINCT job_title) AS different_job_roles

FROM job_listings

WHERE primary_city = 'Hyderabad'
  AND company_name IS NOT NULL
  AND TRIM(company_name) <> ''

GROUP BY company_name

HAVING COUNT(*) >= 2

ORDER BY total_openings DESC,
         different_job_roles DESC

LIMIT 15;





-- QUERY 12: Experience-level distribution in Hyderabad

SELECT
    CASE
        WHEN experience_min_yrs <= 1
            THEN 'Entry Level (0-1 years)'
        WHEN experience_min_yrs <= 3
            THEN 'Junior (1-3 years)'
        WHEN experience_min_yrs <= 5
            THEN 'Mid Level (3-5 years)'
        WHEN experience_min_yrs <= 10
            THEN 'Senior (5-10 years)'
        ELSE 'Expert (10+ years)'
    END AS experience_category,

    COUNT(*) AS total_jobs,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM job_listings
         WHERE primary_city = 'Hyderabad'
           AND experience_min_yrs IS NOT NULL),
        2
    ) AS percentage

FROM job_listings

WHERE primary_city = 'Hyderabad'
  AND experience_min_yrs IS NOT NULL

GROUP BY experience_category

ORDER BY total_jobs DESC;






-- QUERY 13: Top 3 job roles in every city
-- Concepts: CTE + GROUP BY + DENSE_RANK()

WITH city_role_counts AS (

    SELECT
        primary_city,
        job_title,
        COUNT(*) AS total_openings

    FROM job_listings

    GROUP BY primary_city, job_title

),

ranked_roles AS (

    SELECT
        primary_city,
        job_title,
        total_openings,

        DENSE_RANK() OVER (
            PARTITION BY primary_city
            ORDER BY total_openings DESC
        ) AS job_rank

    FROM city_role_counts

)

SELECT
    primary_city,
    job_title,
    total_openings,
    job_rank

FROM ranked_roles

WHERE job_rank <= 3

ORDER BY primary_city, job_rank;






-- QUERY 14: Check city standardisation

SELECT
    COUNT(DISTINCT primary_city) AS original_city_count,
    COUNT(DISTINCT TRIM(primary_city)) AS trimmed_city_count
FROM job_listings;

-- Check locations containing brackets
SELECT
    primary_city,
    COUNT(*) AS total_jobs
FROM job_listings
WHERE primary_city LIKE '%(%'
GROUP BY primary_city
ORDER BY total_jobs DESC
LIMIT 20;




-- QUERY 15: Add standardised city column

UPDATE job_listings
SET city_standardized =
    CASE
        WHEN primary_city LIKE 'Ahmedabad%' THEN 'Ahmedabad'
        WHEN primary_city LIKE 'Bangalore%' THEN 'Bangalore'
        WHEN primary_city LIKE 'Chennai%' THEN 'Chennai'
        WHEN primary_city LIKE 'Hyderabad%' THEN 'Hyderabad'
        WHEN primary_city LIKE 'Kolkata%' THEN 'Kolkata'
        WHEN primary_city LIKE 'Mumbai%' THEN 'Mumbai'
        WHEN primary_city LIKE 'Pune%' THEN 'Pune'
        WHEN primary_city LIKE 'Delhi%' THEN 'Delhi'
        WHEN primary_city LIKE 'Gurgaon%' THEN 'Gurgaon'
        WHEN primary_city LIKE 'Noida%' THEN 'Noida'
        ELSE TRIM(primary_city)
    END
WHERE job_id > 0;






SELECT
    city_standardized,
    COUNT(*) AS total_jobs
FROM job_listings
GROUP BY city_standardized
ORDER BY total_jobs DESC;




-- QUERY 17: Top 10 cities by job openings

SELECT
    city_standardized,
    COUNT(*) AS total_openings,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM job_listings),
        2
    ) AS percentage_of_jobs
FROM job_listings
GROUP BY city_standardized
ORDER BY total_openings DESC
LIMIT 10;




-- QUERY 18: Hyderabad vs India job listings

SELECT
    'India' AS market,
    COUNT(*) AS total_jobs,
    SUM(is_fresher_friendly = TRUE) AS fresher_friendly_jobs,
    ROUND(
        AVG(is_fresher_friendly = TRUE) * 100,
        2
    ) AS fresher_friendly_percentage
FROM job_listings

UNION ALL

SELECT
    'Hyderabad' AS market,
    COUNT(*) AS total_jobs,
    SUM(is_fresher_friendly = TRUE) AS fresher_friendly_jobs,
    ROUND(
        AVG(is_fresher_friendly = TRUE) * 100,
        2
    ) AS fresher_friendly_percentage
FROM job_listings
WHERE city_standardized = 'Hyderabad';



-- QUERY 19: Top 10 companies in Hyderabad
-- Concepts: WHERE, GROUP BY, COUNT, ORDER BY, LIMIT

SELECT
    company_name,
    COUNT(*) AS total_openings,
    COUNT(DISTINCT job_title) AS different_job_roles
FROM job_listings
WHERE city_standardized = 'Hyderabad'
GROUP BY company_name
ORDER BY total_openings DESC
LIMIT 10;



-- QUERY 20: Highest-paying job roles in Hyderabad
-- Concepts: WHERE, GROUP BY, AVG, HAVING, ORDER BY

SELECT
    job_title,
    COUNT(*) AS salary_records,
    ROUND(AVG(salary_min_lpa), 2) AS avg_min_salary,
    ROUND(AVG(salary_max_lpa), 2) AS avg_max_salary,
    ROUND(AVG(salary_midpoint_lpa), 2) AS avg_salary_lpa
FROM job_listings
WHERE city_standardized = 'Hyderabad'
  AND salary_disclosed = TRUE
  AND salary_midpoint_lpa > 0
GROUP BY job_title
HAVING COUNT(*) >= 3
ORDER BY avg_salary_lpa DESC;



-- QUERY 21: Fresher-friendly jobs by city
-- Concepts: GROUP BY, SUM, CASE, ROUND, ORDER BY

SELECT
    city_standardized,
    COUNT(*) AS total_jobs,

    SUM(
        CASE
            WHEN is_fresher_friendly = TRUE THEN 1
            ELSE 0
        END
    ) AS fresher_jobs,

    ROUND(
        SUM(is_fresher_friendly = TRUE) * 100.0
        / COUNT(*),
        2
    ) AS fresher_percentage

FROM job_listings
GROUP BY city_standardized
HAVING COUNT(*) >= 50
ORDER BY fresher_percentage DESC;




-- QUERY 22: Highest-paying listing for each job role in Hyderabad
-- Concepts: CTE, ROW_NUMBER(), PARTITION BY

WITH ranked_jobs AS (
    SELECT
        job_title,
        company_name,
        salary_midpoint_lpa,
        experience_min_yrs,
        experience_max_yrs,

        ROW_NUMBER() OVER (
            PARTITION BY job_title
            ORDER BY salary_midpoint_lpa DESC
        ) AS salary_rank

    FROM job_listings
    WHERE city_standardized = 'Hyderabad'
      AND salary_disclosed = TRUE
      AND salary_midpoint_lpa > 0
)

SELECT
    job_title,
    company_name,
    salary_midpoint_lpa,
    experience_min_yrs,
    experience_max_yrs
FROM ranked_jobs
WHERE salary_rank = 1
ORDER BY salary_midpoint_lpa DESC;




-- QUERY 23: Top 3 job roles in each city
-- Concepts: CTE, GROUP BY, DENSE_RANK(), PARTITION BY

WITH city_role_counts AS (
    SELECT
        city_standardized,
        job_title,
        COUNT(*) AS total_openings
    FROM job_listings
    GROUP BY city_standardized, job_title
),

ranked_roles AS (
    SELECT
        city_standardized,
        job_title,
        total_openings,

        DENSE_RANK() OVER (
            PARTITION BY city_standardized
            ORDER BY total_openings DESC
        ) AS job_rank

    FROM city_role_counts
)

SELECT
    city_standardized,
    job_title,
    total_openings,
    job_rank
FROM ranked_roles
WHERE job_rank <= 3
ORDER BY city_standardized, job_rank;






-- QUERY 24: Create a city-level analytical view
-- Concept: CREATE VIEW, conditional aggregation

CREATE OR REPLACE VIEW vw_city_job_summary AS
SELECT
    city_standardized,
    COUNT(*) AS total_jobs,

    SUM(is_fresher_friendly = TRUE) AS fresher_friendly_jobs,

    ROUND(
        AVG(is_fresher_friendly = TRUE) * 100,
        2
    ) AS fresher_percentage,

    SUM(salary_disclosed = TRUE) AS salary_disclosed_jobs,

    ROUND(
        AVG(
            CASE
                WHEN salary_disclosed = TRUE
                 AND salary_midpoint_lpa > 0
                THEN salary_midpoint_lpa
                ELSE NULL
            END
        ),
        2
    ) AS avg_disclosed_salary_lpa

FROM job_listings
GROUP BY city_standardized;


SELECT *
FROM vw_city_job_summary
ORDER BY total_jobs DESC;





-- QUERY 25: Final India vs Hyderabad comparison
-- Concepts: UNION ALL, conditional aggregation, subqueries

SELECT
    'India' AS market,
    COUNT(*) AS total_jobs,

    SUM(is_fresher_friendly = TRUE)
        AS fresher_friendly_jobs,

    ROUND(
        AVG(is_fresher_friendly = TRUE) * 100,
        2
    ) AS fresher_percentage,

    SUM(salary_disclosed = TRUE)
        AS salary_disclosed_jobs,

    ROUND(
        AVG(
            CASE
                WHEN salary_disclosed = TRUE
                 AND salary_midpoint_lpa > 0
                THEN salary_midpoint_lpa
                ELSE NULL
            END
        ),
        2
    ) AS avg_disclosed_salary_lpa

FROM job_listings

UNION ALL

SELECT
    'Hyderabad',
    COUNT(*),

    SUM(is_fresher_friendly = TRUE),

    ROUND(
        AVG(is_fresher_friendly = TRUE) * 100,
        2
    ),

    SUM(salary_disclosed = TRUE),

    ROUND(
        AVG(
            CASE
                WHEN salary_disclosed = TRUE
                 AND salary_midpoint_lpa > 0
                THEN salary_midpoint_lpa
                ELSE NULL
            END
        ),
        2
    )

FROM job_listings
WHERE city_standardized = 'Hyderabad';