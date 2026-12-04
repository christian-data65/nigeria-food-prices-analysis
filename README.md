# Nigerian Food Price & Market Inflation Analysis (2007–2026)

![Dashboard Preview](screenshots/dashboard_overview.png)

## Project Overview
Analyzed **17,538 market price records** covering **16 staple food commodities** across Nigerian states, LGAs, and retail markets from **2007 to 2026** using **MySQL**, **Excel**, and **Power BI**. The goal of this analysis is to track long-term food inflation, pinpoint high-pressure states and markets, identify low-cost procurement hubs, and uncover seasonal price cycles.

## Tools & Skills Used
- **MySQL 8.0 / Workbench:** Data exploration, aggregations (`AVG`, `MIN`, `MAX`, `COUNT(DISTINCT)`), conditional logic (`CASE WHEN`), and year/month grouping
- **Microsoft Excel:** Data inspection, CSV exports, and summary charts
- **Power BI Desktop:** Executive KPI cards, inflation trend lines, and regional comparisons

---

## Business Questions & Key Findings

### 1. How wide is our market coverage across Nigeria?
- **Result:** Tracks **17 state/regional classifications**, **53 LGAs**, and **74 retail markets** spanning **2007 to 2026**.
- **Data Quality Note:** The `adm1_name` column includes 14 individual states alongside 3 benchmark rollups (`National Average`, `Market Average`, and `Geopolitical Zone`), which are important to distinguish when ranking individual states.

### 2. How has Nigeria's overall Food Price Index changed every year?
- **Result:** The average Food Price Index rose slowly from **0.30 (2007)** to **0.94 (2020)**, before accelerating sharply between **2022 (1.44)** and **2024 (3.70)**, peaking at an average of **4.17 in 2025** (with a single-market high of **6.04**) and averaging **4.03 in 2026**.
- **Insight:** Food price inflation more than doubled between 2023 (`1.94`) and 2025 (`4.17`), marking the sharpest cost-of-living surge in the 20-year dataset.

### 3. Which 10 states face the highest overall food price pressure in 2025?
- **Result:** Among individual states, **Borno (4.65)**, **Adamawa (4.23)**, **Abia (4.07)**, **Yobe (3.95)**, **Gombe (3.88)**, **Lagos (3.84)**, and **Kaduna (3.56)** recorded the highest average Food Price Index in 2025—exceeding or approaching the **National Average (3.87)**.
- **Insight:** North-Eastern states (Borno, Adamawa, Yobe, Gombe) experience the heaviest food price pressure, making them top priorities for food-security and supply-chain interventions.

### 4. Which 10 markets had the highest average price for rice and maize in 2025?
- **Result:** All 10 highest-priced markets for local rice in 2025 were located in **Borno State**, led by **Tashan Bama (₦7,771.25)**, **Monday Market (₦7,727.77)**, and **Abba Gamaram (₦6,572.91)**, with maize prices in those markets ranging from **₦515.22 to ₦765.43**.
- **Insight:** Severe regional logistics and security bottlenecks in Borno drive local rice prices significantly above national levels.

### 5. Which 10 markets offer the lowest sourcing prices for beans and sorghum?
- **Result:** Among individual retail markets in 2025, **Gwoza Central in Borno (₦2,169.89)**, **Potiskum in Yobe (₦2,173.05)**, **Pulka in Borno (₦2,186.98)**, and **Dawanau in Kano (₦2,308.34)** offered the lowest average prices for beans, while **Potiskum (₦500.91)** and **Gulani/Tettaba (₦563.34)** offered the cheapest sorghum.
- **Insight:** Major northern grain hubs like **Potiskum (Yobe)** and **Dawanau (Kano)** provide the most cost-effective sourcing locations for bulk buyers and food processors.

### 6. What is the seasonal pattern of onions and yam across the 12 months?
- **Result:** Average prices for both crops hit their lowest points in **February–March** (**₦102.17** for onions in March; **₦687.07** for yam in January) and peak during **July–September** (**₦114.44** for onions and **₦846.33** for yam in August), before dropping sharply in **October** (**₦104.76** onions; **₦708.87** yam) as new harvests enter markets.
- **Insight:** Agricultural traders and institutional buyers can lock in lower inventory costs between **October and March** ahead of the mid-year lean-season spike.

### 7. How do household protein prices compare each year since 2015?
- **Result:** Between **2015 and 2026**, average prices climbed across every major protein source:
  - **Eggs:** ₦568.79 → **₦6,123.31** (+976.6%)
  - **Beef:** ₦669.83 → **₦5,789.79** (+764.4%)
  - **Goat Meat:** ₦661.32 → **₦5,531.96** (+736.5%)
  - **Fish:** ₦101.17 → **₦1,467.66** (+1,350.7%)
- **Insight:** Protein costs surged dramatically after 2023, with fish and eggs experiencing the steepest percentage jumps—squeezing affordable household nutrition options.

### 8. How wide is the price gap for Gari across states in 2025?
- **Result:** **Kaduna** recorded the widest intra-state price spread for gari (**₦969.20** gap between its lowest market price of **₦437.61** and highest of **₦1,406.81**), followed by **Kano (₦904.75 spread)** and **Katsina (₦848.21 spread)**.
- **Insight:** Wide price gaps within the same state point to local distribution inefficiencies and arbitrage opportunities between surplus rural markets and urban centers.

### 9. How much have core staples multiplied between 2007 and 2026?
- **Result:** Between **2007 and 2026**, average local **rice** jumped from **₦297.02 to ₦4,506.23** (**+1,417.1%**), and **beans** rose from **₦169.27 to ₦2,249.13** (**+1,228.7%**).
- **Insight:** Over two decades, the retail price of Nigeria's two primary household staples multiplied by more than **13x to 15x**, underscoring sustained long-term food inflation.

---

## Repository Structure
- `README.md` — Project summary, 9 business questions, data insights, and dashboard preview
- `sql/01_business_analysis.sql` — All 9 MySQL queries with clear comments
- `screenshots/` — MySQL Workbench result tables and Power BI / Excel visuals

1. <img width="1364" height="720" alt="image" src="https://github.com/user-attachments/assets/8c43d49e-eb8e-49e7-8758-8f275afa3c94" />

2. <img width="1366" height="768" alt="image" src="https://github.com/user-attachments/assets/085f0e26-ab09-4e8c-9a97-79da93e18173" />

3. <img width="1366" height="768" alt="image" src="https://github.com/user-attachments/assets/39bb3e18-3ab3-48e2-b692-942e707b1a36" />

4. <img width="1366" height="768" alt="image" src="https://github.com/user-attachments/assets/6e83c351-d691-4fd3-bb56-28fda5d25d6c" />

5. <img width="1366" height="768" alt="image" src="https://github.com/user-attachments/assets/f79a1584-d3db-4fcb-a07f-b64f0847b9d0" />

6. <img width="1366" height="768" alt="image" src="https://github.com/user-attachments/assets/f1ea7941-9182-441c-8604-c5fa5266f3b4" />

7. <img width="1366" height="768" alt="image" src="https://github.com/user-attachments/assets/973ae720-23b5-4e28-b28c-e5fb759ce206" />

8. <img width="1366" height="768" alt="image" src="https://github.com/user-attachments/assets/7268d44c-0001-4430-835d-40a4fd319ec9" />

9. <img width="1366" height="768" alt="image" src="https://github.com/user-attachments/assets/da352e51-566b-4976-b2ca-e1b70e9c18d7" />

<img width="910" height="511" alt="image" src="https://github.com/user-attachments/assets/9d15dd4d-4272-45bd-bfa0-9aa6c47b5cec" />
















