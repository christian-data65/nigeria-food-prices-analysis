# Excel Power Query Cleaning & Preparation Log

## Source File
- **Raw File:** `NGA_RTFP_mkt_2007_2026-09-28.csv` (`17,538` rows × `125` columns, January 2007 – September 2026)
- **Exported File:** `NGA_RTFP_mkt_2007_2026-09-28_2.csv` (`17,538` rows × `24` columns)

## Why I Trimmed to 24 Columns Before Reshaping
Attempting wide unpivoting across all columns inside Excel Power Query can balloon row counts into the millions and slow down Excel. Keeping **24 focused columns** (location, date/time, 16 closing price `c_<item>` columns, and the 2 food price index columns) keeps Excel responsive while preserving `100%` non-zero closing price coverage for the analysis.

## Power Query Transformation Steps
1. **Load CSV:** Connected to `NGA_RTFP_mkt_2007_2026-09-28.csv` in Excel Power Query.
2. **Choose Columns (24 Core Columns):** Kept `adm1_name`, `adm2_name`, `mkt_name`, `price_date`, `year`, `month`, the 16 `c_*` closing price columns (`c_beans`, `c_eggs`, `c_fish`, `c_gari_fao`, `c_groundnuts`, `c_maize_fao`, `c_maize_flour`, `c_meat_beef`, `c_meat_goat`, `c_milk`, `c_millet`, `c_onions`, `c_rice`, `c_rice_fao`, `c_sorghum_fao`, `c_yam`), `c_food_price_index`, and `inflation_food_price_index`.
3. **Standardize State & Location Text:** Trimmed extra spaces on text fields and replaced `Kano State (1)` with `Kano` in `adm1_name` for consistent state grouping.
4. **Set Data Types:** Formatted `price_date` as **Date**, `year` and `month` as **Whole Number**, and all `c_*` price and index columns as **Decimal Number**.
5. **Export Cleaned CSV:** Loaded the cleaned table to the worksheet/CSV and saved as `NGA_RTFP_mkt_2007_2026-09-28_2.csv` in `data/processed/`.
