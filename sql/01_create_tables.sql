-- ============================================================================
-- Nigeria Food Price Trends & Inflation Analysis (2007 - 2026)
-- Script 01: Database Schema, CSV Import Notes, and Table Normalization
-- ============================================================================

CREATE DATABASE IF NOT EXISTS nigeria_food_prices;
USE nigeria_food_prices;

-- 1. Create the wide staging table matching the 24-column cleaned Excel CSV
DROP TABLE IF EXISTS rtfp_prices_wide;

CREATE TABLE rtfp_prices_wide (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    adm1_name VARCHAR(100) NOT NULL,
    adm2_name VARCHAR(100),
    mkt_name VARCHAR(120) NOT NULL,
    price_date DATE NOT NULL,
    year SMALLINT NOT NULL,
    month TINYINT NOT NULL,
    c_beans DECIMAL(12, 4),
    c_eggs DECIMAL(12, 4),
    c_fish DECIMAL(12, 4),
    c_gari_fao DECIMAL(12, 4),
    c_groundnuts DECIMAL(12, 4),
    c_maize_fao DECIMAL(12, 4),
    c_maize_flour DECIMAL(12, 4),
    c_meat_beef DECIMAL(12, 4),
    c_meat_goat DECIMAL(12, 4),
    c_milk DECIMAL(12, 4),
    c_millet DECIMAL(12, 4),
    c_onions DECIMAL(12, 4),
    c_rice DECIMAL(12, 4),
    c_rice_fao DECIMAL(12, 4),
    c_sorghum_fao DECIMAL(12, 4),
    c_yam DECIMAL(12, 4),
    c_food_price_index DECIMAL(10, 4),
    inflation_food_price_index DECIMAL(10, 4),
    INDEX idx_adm1_mkt (adm1_name, mkt_name),
    INDEX idx_year_month (year, month)
);

-- 2. Data Ingestion Note:
-- Imported NGA_RTFP_mkt_2007_2026-09-28_2.csv (17,538 rows x 24 columns)
-- directly via MySQL Workbench -> Table Data Import Wizard.

-- 3. Normalize wide commodity columns into a tidy long table (280,608 rows)
-- Stacking 16 closing price columns (c_*) into commodity + close_price
-- simplifies SQL aggregations and creates a star-schema-ready table for Power BI.
DROP TABLE IF EXISTS rtfp_prices_long;

CREATE TABLE rtfp_prices_long AS
SELECT adm1_name, adm2_name, mkt_name, price_date, year, month,
       c_food_price_index, inflation_food_price_index,
       'beans' AS commodity, c_beans AS close_price FROM rtfp_prices_wide
UNION ALL
SELECT adm1_name, adm2_name, mkt_name, price_date, year, month,
       c_food_price_index, inflation_food_price_index,
       'eggs', c_eggs FROM rtfp_prices_wide
UNION ALL
SELECT adm1_name, adm2_name, mkt_name, price_date, year, month,
       c_food_price_index, inflation_food_price_index,
       'fish', c_fish FROM rtfp_prices_wide
UNION ALL
SELECT adm1_name, adm2_name, mkt_name, price_date, year, month,
       c_food_price_index, inflation_food_price_index,
       'gari_fao', c_gari_fao FROM rtfp_prices_wide
UNION ALL
SELECT adm1_name, adm2_name, mkt_name, price_date, year, month,
       c_food_price_index, inflation_food_price_index,
       'groundnuts', c_groundnuts FROM rtfp_prices_wide
UNION ALL
SELECT adm1_name, adm2_name, mkt_name, price_date, year, month,
       c_food_price_index, inflation_food_price_index,
       'maize_fao', c_maize_fao FROM rtfp_prices_wide
UNION ALL
SELECT adm1_name, adm2_name, mkt_name, price_date, year, month,
       c_food_price_index, inflation_food_price_index,
       'maize_flour', c_maize_flour FROM rtfp_prices_wide
UNION ALL
SELECT adm1_name, adm2_name, mkt_name, price_date, year, month,
       c_food_price_index, inflation_food_price_index,
       'meat_beef', c_meat_beef FROM rtfp_prices_wide
UNION ALL
SELECT adm1_name, adm2_name, mkt_name, price_date, year, month,
       c_food_price_index, inflation_food_price_index,
       'meat_goat', c_meat_goat FROM rtfp_prices_wide
UNION ALL
SELECT adm1_name, adm2_name, mkt_name, price_date, year, month,
       c_food_price_index, inflation_food_price_index,
       'milk', c_milk FROM rtfp_prices_wide
UNION ALL
SELECT adm1_name, adm2_name, mkt_name, price_date, year, month,
       c_food_price_index, inflation_food_price_index,
       'millet', c_millet FROM rtfp_prices_wide
UNION ALL
SELECT adm1_name, adm2_name, mkt_name, price_date, year, month,
       c_food_price_index, inflation_food_price_index,
       'onions', c_onions FROM rtfp_prices_wide
UNION ALL
SELECT adm1_name, adm2_name, mkt_name, price_date, year, month,
       c_food_price_index, inflation_food_price_index,
       'rice', c_rice FROM rtfp_prices_wide
UNION ALL
SELECT adm1_name, adm2_name, mkt_name, price_date, year, month,
       c_food_price_index, inflation_food_price_index,
       'rice_fao', c_rice_fao FROM rtfp_prices_wide
UNION ALL
SELECT adm1_name, adm2_name, mkt_name, price_date, year, month,
       c_food_price_index, inflation_food_price_index,
       'sorghum_fao', c_sorghum_fao FROM rtfp_prices_wide
UNION ALL
SELECT adm1_name, adm2_name, mkt_name, price_date, year, month,
       c_food_price_index, inflation_food_price_index,
       'yam', c_yam FROM rtfp_prices_wide;

-- Add indexes to speed up analytical queries and Power BI refreshes
ALTER TABLE rtfp_prices_long
    ADD INDEX idx_long_commodity_date (commodity, price_date),
    ADD INDEX idx_long_adm1_mkt (adm1_name, mkt_name),
    ADD INDEX idx_long_year_month (year, month);

-- 4. Post-Import Verification Check
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT commodity) AS distinct_commodities,
    MIN(price_date) AS earliest_date,
    MAX(price_date) AS latest_date
FROM rtfp_prices_long;-- MySQL table creation and CSV import script
