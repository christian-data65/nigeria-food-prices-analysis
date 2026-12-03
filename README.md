# Nigerian Food Price & Market Inflation Analysis (2007–2026)

![Dashboard P

## Project Overview
Analyzed **17,538 market price records** covering **16 staple food commodities** across Nigerian states, LGAs, and retail markets from **2007 to 2026** using **MySQL**, **Excel**, and **Power BI** to uncover long-term food inflation trends, seasonal price cycles, and regional sourcing opportunities.

## Tools & Skills Used
- **MySQL 8.0 / Workbench:** Data exploration, aggregation (`AVG`, `MIN`, `MAX`, `COUNT(DISTINCT)`), conditional logic (`CASE WHEN`), and date/year filtering
- **Microsoft Excel:** Result validation, CSV exports, and summary charts
- **Power BI Desktop:** Interactive KPI cards, trend lines, and state/market comparisons

---

## Business Questions & Key Findings

### 1. How wide is our market coverage across Nigeria?
- **Insight:** The dataset tracks **[X] states**, **[X] LGAs**, and **[X] markets** from **2007 to 2026**.

### 2. How has Nigeria's overall Food Price Index changed every year?
- **Insight:** The Food Price Index remained relatively stable before accelerating sharply between **[Year]** and **[Year]**, reaching a peak average of **[X]**.

### 3. Which 10 states face the highest overall food price pressure in 2025?
- **Insight:** **[Top State 1]**, **[Top State 2]**, and **[Top State 3]** recorded the highest average Food Price Index, signaling priority regions for food-supply intervention.

### 4. Which 10 markets had the highest average price for rice and maize in 2025?
- **Insight:** **[Top Market]** in **[State]** recorded the highest retail price for rice at **₦[X]**, driven by logistics and regional supply constraints.

### 5. Which 10 markets offer the lowest sourcing prices for beans and sorghum?
- **Insight:** Bulk buyers and food processors can reduce procurement costs by sourcing beans and sorghum from **[Cheapest Market 1]** and **[Cheapest Market 2]**.

### 6. What is the seasonal pattern of onions and yam across the 12 months?
- **Insight:** Onion and yam prices peak during **[Peak Months]** and drop during **[Harvest Months]**, providing a clear buying window before lean-season price spikes.

### 7. How do household protein prices compare each year since 2015?
- **Insight:** Beef and goat meat rose steadily alongside fish and eggs, illustrating sustained protein inflation across Nigerian households.

### 8. How wide is the price gap for Gari across states in 2025?
- **Insight:** **[State]** had the widest price spread (**₦[X]** gap between its cheapest and most expensive market), highlighting intra-state transport bottlenecks.

### 9. How much have core staples multiplied between 2007 and 2026?
- **Insight:** Between 2007 and 2026, average prices increased by **1,711.8%** for local rice, **1,998.5%** for FAO rice, and **[X]%** for beans.

---

## Repository Structure
- `README.md` — Project overview, business questions, key findings, and dashboard preview
- `sql/01_business_analysis.sql` — All 9 SQL queries with plain-English comments
- `screenshots/` — MySQL Workbench result tables and Power BI dashboard visuals
