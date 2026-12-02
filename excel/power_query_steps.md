# Dataset Overview & Data Dictionary

## Source
- **Dataset:** World Bank Real-Time Food Prices (RTFP) — Nigeria (`NGA_RTFP_mkt_2007_2026-09-28.csv`)
- **Coverage:** January 2007 – September 2026 (`17,538` market-month records across Nigerian states, markets, geopolitical zones, and national/market averages)
- **Currency:** Nigerian Naira (`NGN`)

> **Note on Large Files:** Raw and processed `.csv` / `.zip` files are excluded via `.gitignore` to keep the repository lightweight. You can download the original dataset from the World Bank Microdata Library (Real-Time Food Prices) and follow the steps in `excel/power_query_steps.md` to reproduce `NGA_RTFP_mkt_2007_2026-09-28_2.csv`.

## Folder Layout
- `data/raw/` — Original downloaded World Bank RTFP files (`125` columns, `17,538` rows)
- `data/processed/` — Cleaned `24`-column CSV exported from Excel Power Query for MySQL ingestion

## Selected Core Columns (24 Columns)
| Column Name | Data Type | Description |
| :--- | :--- | :--- |
| `adm1_name` | Text | State name (standardized `Kano State (1)` → `Kano`) or aggregate group (`National Average`, `Market Average`, `Geopolitical Zone`) |
| `adm2_name` | Text | Local Government Area (LGA) or sub-region |
| `mkt_name` | Text | Specific market name or aggregate label |
| `price_date` | Date | Monthly observation date (`2007-01-01` to `2026-09-01`) |
| `year` | Integer | Calendar year (`2007`–`2026`) |
| `month` | Integer | Calendar month (`1`–`12`) |
| `c_<commodity>` (16 columns) | Decimal | Monthly closing price (`NGN`) for 16 staple foods: `beans`, `eggs`, `fish`, `gari_fao`, `groundnuts`, `maize_fao`, `maize_flour`, `meat_beef`, `meat_goat`, `milk`, `millet`, `onions`, `rice`, `rice_fao`, `sorghum_fao`, `yam` |
| `c_food_price_index` | Decimal | Closing composite Food Price Index |
| `inflation_food_price_index` | Decimal | Year-over-Year (YoY) inflation rate of the Food Price Index (%) |
