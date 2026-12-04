# Nigerian Food Price & Market Inflation Analysis (2007–2026)

<img width="910" height="511" alt="image" src="https://github.com/user-attachments/assets/9d15dd4d-4272-45bd-bfa0-9aa6c47b5cec" />

## Project Overview
Analyzed **17,538 retail market price records** across Nigerian states, LGAs, and markets from **2007 to 2026** using **MySQL**, **Excel**, and **Power BI**. This project tracks long-term food inflation, identifies high-pressure states and markets, highlights low-cost sourcing hubs, and maps monthly seasonality for staple foods.

## Tools & Workflow
- **MySQL 8.0 / Workbench:** Data exploration, aggregations (`AVG`, `MIN`, `MAX`, `COUNT(DISTINCT)`), conditional logic (`CASE WHEN`), and year/month grouping
- **Microsoft Excel:** Data inspection, CSV checks, and summary review
- **Power BI Desktop:** Executive KPI cards, multi-year trend lines, regional bar charts, and seasonal price charts

---

## Business Questions & Key Findings

### 1. How wide is our market coverage across Nigeria?
- **Result:** Covers **17 state/regional classifications**, **53 LGAs**, and **74 retail markets** spanning **2007 to 2026**.
- **Data Quality Note:** `adm1_name` includes individual states alongside summary rows (`National Average`, `Market Average`, and `Geopolitical Zone`), which are important to separate when ranking individual states.

<img width="1364" height="720" alt="image" src="https://github.com/user-attachments/assets/8c43d49e-eb8e-49e7-8758-8f275afa3c94" />

### 2. How has Nigeria's overall Food Price Index changed every year?
- **Result:** The average Food Price Index rose gradually from **0.30 (2007)** to **0.94 (2020)** before climbing sharply between **2022 (1.44)** and **2024 (3.70)**, peaking at an average of **4.17 in 2025** (with a single-market high of **6.04**) and sitting at **4.03 in 2026**.
- **Insight:** Food price inflation more than doubled between 2023 (`1.94`) and 2025 (`4.17`), marking the sharpest cost-of-living surge in the dataset.

<img width="1366" height="768" alt="image" src="https://github.com/user-attachments/assets/085f0e26-ab09-4e8c-9a97-79da93e18173" />

### 3. Which states face the highest overall food price pressure in 2025?
- **Result:** Among individual states in 2025, **Borno (4.65)**, **Adamawa (4.23)**, **Abia (4.07)**, **Yobe (3.95)**, **Gombe (3.88)**, **Lagos (3.84)**, and **Kaduna (3.56)** recorded the highest average Food Price Index, with several exceeding or approaching the **National Average (3.87)**.
- **Insight:** North-Eastern states (Borno, Adamawa, Yobe, Gombe) experience heavy price pressure alongside high-demand hubs like Lagos.

<img width="1366" height="768" alt="image" src="https://github.com/user-attachments/assets/39bb3e18-3ab3-48e2-b692-942e707b1a36" />

### 4. Which markets had the highest average prices for rice and maize in 2025?
- **Result:** All 10 highest-priced markets for local rice in 2025 were located in **Borno State**, led by **Tashan Bama (₦7,771.25)**, **Monday Market (₦7,727.77)**, and **Abba Gamaram (₦6,572.91)**, with maize prices in those markets ranging from **₦515.22 to ₦765.43**.
- **Insight:** Regional logistics and security bottlenecks in Borno drive staple prices well above national levels.

<img width="1366" height="768" alt="image" src="https://github.com/user-attachments/assets/6e83c351-d691-4fd3-bb56-28fda5d25d6c" />

### 5. Which markets offer lower sourcing prices for beans and sorghum?
- **Result:** Among individual retail markets in 2025, **Gwoza Central in Borno (₦2,169.89)**, **Potiskum in Yobe (₦2,173.05)**, **Pulka in Borno (₦2,186.98)**, and **Dawanau in Kano (₦2,308.34)** offered lower average prices for beans, while **Potiskum (₦500.91)** and **Gulani/Tettaba (₦563.34)** offered lower sorghum averages.
- **Insight:** Major northern grain markets like **Potiskum** and **Dawanau** are key hubs to evaluate for cost-effective bulk sourcing.

<img width="1366" height="768" alt="image" src="https://github.com/user-attachments/assets/f79a1584-d3db-4fcb-a07f-b64f0847b9d0" />

### 6. What is the seasonal pattern of onions and yam across the 12 months?
- **Result:** Prices tend to dip early in the year (**₦102.17** for onions in March; **₦687.07** for yam in January) and peak mid-year (**₦114.44** for onions and **₦846.33** for yam in August), easing in **October** (**₦104.76** onions; **₦708.87** yam) as new harvests arrive.
- **Insight:** Timing procurement outside the mid-year peak helps reduce seasonal buying costs.

<img width="1366" height="768" alt="image" src="https://github.com/user-attachments/assets/f1ea7941-9182-441c-8604-c5fa5266f3b4" />

### 7. How do household protein prices compare each year since 2015?
- **Result:** Between **2015 and 2026**, average prices climbed across every major protein source:
  - **Eggs:** ₦568.79 → **₦6,123.31** (+976.6%)
  - **Beef:** ₦669.83 → **₦5,789.79** (+764.4%)
  - **Goat Meat:** ₦661.32 → **₦5,531.96** (+736.5%)
  - **Fish:** ₦101.17 → **₦1,467.66** (+1,350.7%)
- **Insight:** Protein costs rose sharply after 2023, squeezing affordable household nutrition options.

<img width="1366" height="768" alt="image" src="https://github.com/user-attachments/assets/973ae720-23b5-4e28-b28c-e5fb759ce206" />

### 8. How wide is the price gap for Gari across states in 2025?
- **Result:** **Kaduna** recorded the widest intra-state price spread for gari (**₦969.20** gap between its lowest market price of **₦437.61** and highest of **₦1,406.81**), followed by **Kano (₦904.75 spread)** and **Katsina (₦848.21 spread)**.
- **Insight:** Wide within-state price gaps point to local distribution differences between rural and urban markets.

<img width="1366" height="768" alt="image" src="https://github.com/user-attachments/assets/7268d44c-0001-4430-835d-40a4fd319ec9" />

### 9. How much have core staples multiplied between 2007 and 2026?
- **Result:** Between **2007 and 2026**, average local **rice** jumped from **₦297.02 to ₦4,506.23** (**+1,417.1%**), and **beans** rose from **₦169.27 to ₦2,249.13** (**+1,228.7%**).
- **Insight:** Over two decades, retail prices of Nigeria's primary household staples multiplied by more than 13x, underscoring sustained long-term food inflation.

<img width="1366" height="768" alt="image" src="https://github.com/user-attachments/assets/da352e51-566b-4976-b2ca-e1b70e9c18d7" />

---

## Repository Structure
- `README.md` — Project summary, 9 business questions, insights, and visual evidence
- `sql/01_business_analysis.sql` — MySQL queries for the 9 business questions
