# Excel Power Query Cleaning & Preparation Log

- **Source:** `NGA_RTFP_mkt_2007_2026-09-28.csv` (17,538 rows, 125 columns, Jan 2007 – Sep 2026)
- **Text Cleanup:** Trimmed whitespace on `adm1_name`, `adm2_name`, and `mkt_name`; standardized `Kano State (1)` to `Kano`.
- **Record Classification:** Added `record_type` (`National Average`, `Market Average`, `Geopolitical Zone`, `State/Market`)
    to separate aggregate rows from individual markets.
- **Data Types:** Parsed `price_date` as Date (`YYYY-MM-DD`), `year`/`month` as Whole Number, and all price/index columns
    (`o_`, `h_`, `l_`, `c_`, `inflation_`, `trust_`) as Decimal Number.
