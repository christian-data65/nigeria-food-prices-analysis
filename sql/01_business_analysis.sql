-- ============================================================================
-- Nigeria Food Price Trends & Inflation Analysis (2007 - 2026)
-- File: sql/01_business_analysis.sql
-- Data Source: Imported directly via MySQL Workbench Table Data Import Wizard
-- ============================================================================

USE nigeria_food_prices;

-- Question 1: How wide is our market coverage across Nigeria?
SELECT
    COUNT(DISTINCT adm1_name) AS total_states,
    COUNT(DISTINCT adm2_name) AS total_lgas,
    COUNT(DISTINCT mkt_name) AS total_markets,
    MIN(year) AS start_year,
    MAX(year) AS end_year
FROM `NGA_RTFP_mkt_2007_2026-09-28`;

-- Question 2: How has Nigeria's overall Food Price Index changed every year?
SELECT
    year,
    ROUND(AVG(c_food_price_index), 2) AS avg_food_index,
    ROUND(MIN(c_food_price_index), 2) AS lowest_index,
    ROUND(MAX(c_food_price_index), 2) AS highest_index
FROM `NGA_RTFP_mkt_2007_2026-09-28`
GROUP BY year
ORDER BY year;

-- Question 3: Which 10 states face the highest overall food price pressure in 2025?
SELECT
    adm1_name AS state,
    ROUND(AVG(c_food_price_index), 2) AS avg_food_index
FROM `NGA_RTFP_mkt_2007_2026-09-28`
WHERE year = 2025
GROUP BY adm1_name
ORDER BY avg_food_index DESC
LIMIT 10;

-- Question 4: Which 10 markets had the highest average price for rice and maize in 2025?
SELECT
    adm1_name AS state,
    mkt_name AS market,
    ROUND(AVG(c_rice), 2) AS avg_rice_price,
    ROUND(AVG(c_maize_fao), 2) AS avg_maize_price
FROM `NGA_RTFP_mkt_2007_2026-09-28`
WHERE year = 2025
  AND c_rice IS NOT NULL
GROUP BY adm1_name, mkt_name
ORDER BY avg_rice_price DESC
LIMIT 10;

-- Question 5: Which 10 markets offer the lowest sourcing prices for beans and sorghum?
SELECT
    adm1_name AS state,
    mkt_name AS market,
    ROUND(AVG(c_beans), 2) AS avg_beans_price,
    ROUND(AVG(c_sorghum_fao), 2) AS avg_sorghum_price
FROM `NGA_RTFP_mkt_2007_2026-09-28`
WHERE year = 2025
  AND c_beans IS NOT NULL
  AND c_sorghum_fao IS NOT NULL
GROUP BY adm1_name, mkt_name
ORDER BY avg_beans_price ASC
LIMIT 10;

-- Question 6: What is the seasonal pattern of onions and yam across the 12 months?
SELECT
    month,
    ROUND(AVG(c_onions), 2) AS avg_onions_price,
    ROUND(AVG(c_yam), 2) AS avg_yam_price
FROM `NGA_RTFP_mkt_2007_2026-09-28`
GROUP BY month
ORDER BY month;

-- Question 7: How do household protein prices compare each year since 2015?
SELECT
    year,
    ROUND(AVG(c_meat_beef), 2) AS avg_beef,
    ROUND(AVG(c_meat_goat), 2) AS avg_goat_meat,
    ROUND(AVG(c_fish), 2) AS avg_fish,
    ROUND(AVG(c_eggs), 2) AS avg_eggs
FROM `NGA_RTFP_mkt_2007_2026-09-28`
WHERE year >= 2015
GROUP BY year
ORDER BY year;

-- Question 8: How wide is the price gap for Gari across states in 2025?
SELECT
    adm1_name AS state,
    ROUND(MIN(c_gari_fao), 2) AS min_gari,
    ROUND(AVG(c_gari_fao), 2) AS avg_gari,
    ROUND(MAX(c_gari_fao), 2) AS max_gari,
    ROUND(MAX(c_gari_fao) - MIN(c_gari_fao), 2) AS price_spread
FROM `NGA_RTFP_mkt_2007_2026-09-28`
WHERE year = 2025
  AND c_gari_fao IS NOT NULL
GROUP BY adm1_name
ORDER BY price_spread DESC
LIMIT 10;

-- Question 9: How much have rice and beans multiplied between 2007 and 2026?
SELECT
    ROUND(AVG(CASE WHEN year = 2007 THEN c_rice END), 2) AS rice_2007,
    ROUND(AVG(CASE WHEN year = 2026 THEN c_rice END), 2) AS rice_2026,
    ROUND(
        (AVG(CASE WHEN year = 2026 THEN c_rice END) - AVG(CASE WHEN year = 2007 THEN c_rice END))
        / AVG(CASE WHEN year = 2007 THEN c_rice END) * 100,
    1) AS rice_pct_increase,
    ROUND(AVG(CASE WHEN year = 2007 THEN c_beans END), 2) AS beans_2007,
    ROUND(AVG(CASE WHEN year = 2026 THEN c_beans END), 2) AS beans_2026,
    ROUND(
        (AVG(CASE WHEN year = 2026 THEN c_beans END) - AVG(CASE WHEN year = 2007 THEN c_beans END))
        / AVG(CASE WHEN year = 2007 THEN c_beans END) * 100,
    1) AS beans_pct_increase
FROM `NGA_RTFP_mkt_2007_2026-09-28`
WHERE year IN (2007, 2026);
