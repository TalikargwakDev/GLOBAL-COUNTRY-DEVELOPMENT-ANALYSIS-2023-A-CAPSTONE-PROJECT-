SELECT country, gdp_usd
FROM Global_Country_Dataset
WHERE gdp_usd IS NOT NULL AND gdp_usd > 0
ORDER BY gdp_usd DESC
LIMIT 10;

SELECT country, gdp_usd
FROM Global_Country_Dataset
WHERE gdp_usd IS NOT NULL AND gdp_usd > 0
ORDER BY gdp_usd ASC
LIMIT 10;


SELECT country, unemployment_rat
FROM Global_Country_Dataset
WHERE unemployment_rat IS NOT NULL AND unemployment_rat > 0
ORDER BY unemployment_rat DESC
LIMIT 10;



SELECT country, unemployment_rat
FROM Global_Country_Dataset
WHERE unemployment_rat IS NOT NULL AND unemployment_rat > 0
ORDER BY unemployment_rat ASC
LIMIT 10;


SELECT country, gdp_usd,unemployment_rat
FROM Global_Country_Dataset
WHERE gdp_usd is not NULL and gdp_usd > 0 and unemployment_rat is NOT NULL
ORDER by gdp_usd DESC;

SELECT CASE	
			when gdp_usd >=1000000000000 then 'High GDP'
            when gdp_usd>= 100000000000 THEN 'Medium GDP'
            else 'low GDP'
            end as gdp_category,
         COUNT(*) as number_of_countries,
         ROUND(AVG(unemployment_rat),2) AS average_unemployment
FROM Global_Country_Dataset
WHERE gdp_usd is NOT NULL and gdp_usd > 0 and unemployment_rat is NOT NULL
GROUP by gdp_category
ORDER by average_unemployment DESC;
        
        
SELECT
    ROUND(
        (
            AVG(gdp_usd * unemployment_rat ) -
            AVG(gdp_usd) * AVG(unemployment_rat)
        ) /
        SQRT(
            (AVG(gdp_usd * gdp_usd) - AVG(gdp_usd) * AVG(gdp_usd)) *
            (AVG(unemployment_rat * unemployment_rat) -
             AVG(unemployment_rat) * AVG(unemployment_rat))
        ),
        4
    ) AS gdp_unemployment_correlation
FROM Global_Country_Dataset
WHERE gdp_usd IS NOT NULL
AND gdp_usd > 0
AND unemployment_rat IS NOT NULL;

SELECT country  , labor_force_part
FROM Global_Country_Dataset
WHERE labor_force_part is not NULL
ORDER by labor_force_part asc
LIMIT 10;


SELECT country  , labor_force_part
FROM Global_Country_Dataset
WHERE labor_force_part is not NULL
ORDER by labor_force_part asc
LIMIT 10;


WITH indicator_ranks as (
   SELECT country, 'High GDP' as indicator
  FROM Global_Country_Dataset
  WHERE gdp_usd is not NULL and gdp_usd > 0
  order by gdp_usd DESC
  LIMIT 10
  
  UNION ALL
  
  SELECT country, 'Low Unemployment'
  FROM Global_Country_Dataset
  WHERE unemployment_rat is not NULL
  ORDER by unemployment_rat ASC
  LIMIT 10
  UNION ALL
  SELECT country, 'High Labour Participation'
  FROM Global_Country_Dataset
  WHERE labor_force_part is not NULL
  ORDER by labor_force_part DESC
  LIMIT 10
  UNION all 
  SELECT country, 'High Tax Revenue'
  FROM Global_Country_Dataset
  WHERE tax_revenue_pct is not NULL
  ORDER by tax_revenue_pct DESC
  limit 10
    
  UNION ALL
  SELECT country, 'Low Total Tax Rate'
  FROM Global_Country_Dataset
  WHERE total_tax_rate_p is not NULL
  ORDER by total_tax_rate_p asc 
  LIMIT 10
  )
  
  SELECT country,
  COUNT (*) as indicators_count,
  GROUP_CONCAT(indicator,',') as indicators
  FROM indicator_ranks
  group by country 
  HAVING COUNT(*) > 1
  ORDER by indicators_count DESC;


SELECT country  , total_tax_rate_p
FROM Global_Country_Dataset
WHERE total_tax_rate_p is not NULL
ORDER by total_tax_rate_p ASC
LIMIT 10;



WITH indicator_ranks AS (

    SELECT country, 'High GDP' AS indicator
    FROM (
        SELECT country
        FROM Global_Country_Dataset
        WHERE gdp_usd IS NOT NULL AND gdp_usd > 0
        ORDER BY gdp_usd DESC
        LIMIT 10
    )

    UNION ALL

    SELECT country, 'Low Unemployment'
    FROM (
        SELECT country
        FROM Global_Country_Dataset
        WHERE unemployment_rat IS NOT NULL
        ORDER BY unemployment_rat ASC
        LIMIT 10
    )

    UNION ALL

    SELECT country, 'High Labour Participation'
    FROM (
        SELECT country
        FROM Global_Country_Dataset
        WHERE labor_force_part IS NOT NULL
        ORDER BY labor_force_part DESC
        LIMIT 10
    )

    UNION ALL

    SELECT country, 'High Tax Revenue'
    FROM (
        SELECT country
        FROM Global_Country_Dataset
        WHERE tax_revenue_pct IS NOT NULL
        ORDER BY tax_revenue_pct DESC
        LIMIT 10
    )

    UNION ALL

    SELECT country, 'Low Total Tax Rate'
    FROM (
        SELECT country
        FROM Global_Country_Dataset
        WHERE total_tax_rate_p IS NOT NULL
        ORDER BY total_tax_rate_p ASC
        LIMIT 10
    )
)

SELECT
    country,
    COUNT(*) AS indicators_count,
    GROUP_CONCAT(indicator, ', ') AS indicators
FROM indicator_ranks
GROUP BY country
HAVING COUNT(*) > 1
ORDER BY indicators_count DESC;

SELECT country, life_expectancy
FROM Global_Country_Dataset
WHERE life_expectancy is NOT NULL
ORDER by life_expectancy ASC
LIMIT 10;

SELECT country, gdp_usd, life_expectancy
FROM Global_Country_Dataset
WHERE gdp_usd is not NULL and gdp_usd > 0 and life_expectancy is NOT NULL
ORDER BY gdp_usd DESC;


WITH stats AS (
    SELECT
        AVG(gdp_usd) AS avg_gdp,
        AVG(life_expectancy) AS avg_life,
        AVG(gdp_usd * life_expectancy) AS avg_product,
        AVG(gdp_usd * gdp_usd) AS avg_gdp_squared,
        AVG(life_expectancy * life_expectancy) AS avg_life_squared
    FROM Global_Country_Dataset
    WHERE gdp_usd > 0
    AND life_expectancy IS NOT NULL
)
SELECT ROUND(
    (avg_product - avg_gdp * avg_life) /
    SQRT(
        (avg_gdp_squared - avg_gdp * avg_gdp) *
        (avg_life_squared - avg_life * avg_life)
    ), 4
) AS gdp_life_expectancy_correlation
FROM stats;
SELECT country, physicians_per_t
FROM Global_Country_Dataset
WHERE physicians_per_t is not NULL
ORDER BY physicians_per_t DESC
limit 10;

SELECT country, out_of_pocket_pc
FROM Global_Country_Dataset
WHERE out_of_pocket_pc is not NULL
ORDER by out_of_pocket_pc DESC
LIMIT 10;

SELECT country, physicians_per_t, life_expectancy
FROM Global_Country_Dataset
WHERE physicians_per_t is not NULL and life_expectancy is not NULL
order by physicians_per_t DESC;



WITH stats AS (
    SELECT
        AVG(gdp_usd) AS avg_gdp,
        AVG(life_expectancy) AS avg_life,
        AVG(gdp_usd * life_expectancy) AS avg_product,
        AVG(gdp_usd * gdp_usd) AS avg_gdp_squared,
        AVG(life_expectancy * life_expectancy) AS avg_life_squared
    FROM Global_Country_Dataset
    WHERE gdp_usd > 0
    AND life_expectancy IS NOT NULL
)
SELECT ROUND(
    (avg_product - avg_gdp * avg_life) /
    SQRT(
        (avg_gdp_squared - avg_gdp * avg_gdp) *
        (avg_life_squared - avg_life * avg_life)
    ), 4
) AS gdp_life_expectancy_correlation
FROM stats;


SELECT country, primary_enrol_pc
FROM Global_Country_Dataset
WHERE primary_enrol_pc is not NULL
order BY primary_enrol_pc asc
LIMIT 10;

SELECT country, tertiary_enrol_p
FROM Global_Country_Dataset
WHERE tertiary_enrol_p is not NULL
order BY tertiary_enrol_p ASC
LIMIT 10;


SELECT country, gdp_usd, primary_enrol_pc
FROM Global_Country_Dataset
WHERE gdp_usd is not NULL and gdp_usd > 0 and primary_enrol_pc is not NULL
order BY gdp_usd DESC
LIMIT 10;


WITH stats AS (
    SELECT
        AVG(gdp_usd) AS avg_gdp,
        AVG(tertiary_enrol_p) AS avg_enrollment,
        AVG(gdp_usd * tertiary_enrol_p) AS avg_product,
        AVG(gdp_usd * gdp_usd) AS avg_gdp_squared,
        AVG(tertiary_enrol_p *
            tertiary_enrol_p) AS avg_enrollment_squared
    FROM Global_Country_Dataset
    WHERE gdp_usd > 0
    AND tertiary_enrol_p IS NOT NULL
)
SELECT ROUND(
    (avg_product - avg_gdp * avg_enrollment) /
    SQRT(
        (avg_gdp_squared - avg_gdp * avg_gdp) *
        (avg_enrollment_squared - avg_enrollment * avg_enrollment)
    ), 4
) AS gdp_tertiary_enrollment_correlation
FROM stats;


WITH stats AS (
    SELECT
        AVG(gdp) AS avg_gdp,
        AVG(gross_primary_education_enrollment) AS avg_enrollment,
        AVG(gdp * gross_primary_education_enrollment) AS avg_product,
        AVG(gdp * gdp) AS avg_gdp_squared,
        AVG(gross_primary_education_enrollment *
            gross_primary_education_enrollment) AS avg_enrollment_squared
    FROM global_country_analysis
    WHERE gdp > 0
    AND gross_primary_education_enrollment IS NOT NULL
)
SELECT ROUND(
    (avg_product - avg_gdp * avg_enrollment) /
    SQRT(
        (avg_gdp_squared - avg_gdp * avg_gdp) *
        (avg_enrollment_squared - avg_enrollment * avg_enrollment)
    ), 4
) AS gdp_primary_enrollment_correlation
FROM stats;



WITH stats AS (
    SELECT
        AVG(primary_enrol_pc) AS avg_education,
        AVG(life_expectancy) AS avg_life,
        AVG(primary_enrol_pc * life_expectancy) AS avg_product,
        AVG(primary_enrol_pc * primary_enrol_pc) AS avg_education_squared,
        AVG(life_expectancy * life_expectancy) AS avg_life_squared
    FROM Global_Country_Dataset
    WHERE primary_enrol_pc IS NOT NULL
    AND life_expectancy IS NOT NULL
)
SELECT ROUND(
    (avg_product - avg_education * avg_life) /
    SQRT(
        (avg_education_squared - avg_education * avg_education) *
        (avg_life_squared - avg_life * avg_life)
    ), 4
) AS education_life_expectancy_correlation
FROM stats;


WITH stats AS (
    SELECT
        AVG(tertiary_enrol_p) AS avg_education,
        AVG(life_expectancy) AS avg_life,
        AVG(tertiary_enrol_p * life_expectancy) AS avg_product,
        AVG(tertiary_enrol_p * tertiary_enrol_p) AS avg_education_squared,
        AVG(life_expectancy * life_expectancy) AS avg_life_squared
    FROM Global_Country_Dataset
    WHERE tertiary_enrol_p IS NOT NULL
    AND life_expectancy IS NOT NULL
)
SELECT ROUND(
    (avg_product - avg_education * avg_life) /
    SQRT(
        (avg_education_squared - avg_education * avg_education) *
        (avg_life_squared - avg_life * avg_life)
    ), 4
) AS tertiary_life_expectancy_correlation
FROM stats;


WITH indicator_ranks AS (

    SELECT country, 'High Primary Enrollment' AS indicator
    FROM (
        SELECT country
        FROM Global_Country_Dataset
        WHERE primary_enrol_pc IS NOT NULL
        ORDER BY primary_enrol_pc DESC
        LIMIT 10
    )

    UNION ALL

    SELECT country, 'High Tertiary Enrollment'
    FROM (
        SELECT country
        FROM Global_Country_Dataset
        WHERE tertiary_enrol_p IS NOT NULL
        ORDER BY tertiary_enrol_p DESC
        LIMIT 10
    )

    UNION ALL

    SELECT country, 'High Life Expectancy'
    FROM (
        SELECT country
        FROM Global_Country_Dataset
        WHERE life_expectancy IS NOT NULL
        ORDER BY life_expectancy DESC
        LIMIT 10
    )

    UNION ALL

    SELECT country, 'High GDP'
    FROM (
        SELECT country
        FROM Global_Country_Dataset
        WHERE gdp_usd IS NOT NULL AND gdp_usd > 0
        ORDER BY gdp_usd DESC
        LIMIT 10
    )
)

SELECT
    country,
    COUNT(*) AS indicators_count,
    GROUP_CONCAT(indicator, ', ') AS indicators
FROM indicator_ranks
GROUP BY country
HAVING COUNT(*) > 1
ORDER BY indicators_count DESC;


SELECT country, cpi_change_pct
FROM Global_Country_Dataset
WHERE cpi_change_pct is NOT NULL and TRIM (cpi_change_pct) <> ''
ORDER BY CAST(cpi_change_pct AS REAL) ASC
LIMIT 10;


SELECT country, gasoline_price_u
FROM Global_Country_Dataset
WHERE gasoline_price_u is NOT NULL and TRIM (cpi_change_pct) <> ''
ORDER BY CAST(gasoline_price_u AS REAL) asc
LIMIT 10;
WITH stats as ( SELECT 
               COUNT (*) as n,
               SUM(cpi_change_pct) AS sx,
               SUM(unemployment_rat) AS sy,
               SUM (cpi_change_pct * unemployment_rat) AS sxy,
               SUM (cpi_change_pct * cpi_change_pct) AS sx2,
               SUM(unemployment_rat * unemployment_rat) AS sy2
               FROM Global_Country_Dataset
               WHERE cpi_change_pct IS NOT NULL AND unemployment_rat IS NOT NULL)
   SELECT (n*sxy-sx*sy)/(SQRT(n*sx2-sx*sx) * SQRT(n*sy2-sy*sy)) AS Corelation
   FROM STATS;
   
   
   SELECT country, cpi_change_pct, gasoline_price_u
   FROM Global_Country_Dataset
   WHERE cpi_change_pct IS NOT NULL AND gasoline_price_u IS NOT NULL
   ORDER BY cpi_change_pct DESC
   LIMIT 15;
   
   


   
   
   
              






SELECT (AVG(co2_emissions_kt * forested_area_pc)- AVG(co2_emissions_kt)
           * AVG(forested_area_pc)) / (SQRT(AVG(co2_emissions_kt*co2_emissions_kt)-
             AVG(co2_emissions_kt)* AVG(co2_emissions_kt)) * SQRT(AVG(forested_area_pc* forested_area_pc)-
             AVG(forested_area_pc)*AVG(forested_area_pc))) AS Corelation
             FROM Global_Country_Dataset
             WHERE co2_emissions_kt IS NOT NULL AND forested_area_pc IS NOT NULL;


SELECT country, population
FROM Global_Country_Dataset
WHERE population is not NULL
ORDER by population DESC
LIMIT 10;

SELECT country, density_per_km2
FROM Global_Country_Dataset
WHERE density_per_km2 is not NULL
ORDER by density_per_km2 DESC
LIMIT 10;



SELECT country, population, density_per_km2
FROM Global_Country_Dataset
WHERE population is not NULL and  density_per_km2 is not NULL
ORDER by population DESC
LIMIT 15;

SELECT country, urban_population
FROM Global_Country_Dataset
WHERE urban_population is not NULL
ORDER by 2 DESC
LIMIT 10;
