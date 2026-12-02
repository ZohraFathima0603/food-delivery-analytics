# 🛵 Food Delivery Operations & SLA Performance Analytics

![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![MySQL](https://img.shields.io/badge/MySQL-Database%20%26%20SQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Excel](https://img.shields.io/badge/Microsoft%20Excel-Data%20Cleaning-217346?style=for-the-badge&logo=microsoftexcel&logoColor=white)
![Status](https://img.shields.io/badge/Project-Complete-success?style=for-the-badge)

## 📌 Executive Summary
Last-mile food delivery platforms operate on razor-thin time margins where kitchen preparation delays, traffic congestion, and adverse weather directly erode customer retention and Service Level Agreement (SLA) compliance. 

This end-to-end analytics project evaluates **1,000 food delivery orders** across varying distances, weather conditions, traffic levels, vehicle types, and courier experience tiers. Using **Excel** for data cleaning and feature engineering, **MySQL** for relational querying and bottleneck ranking, and **Power BI** for interactive executive reporting, this analysis uncovers why **66.0% of orders breach the 45-minute delivery SLA** and provides concrete dispatch and kitchen-throttling recommendations.

---

## 🎯 Business Problem & Objectives
Operations leadership needed clear visibility into the root causes driving late deliveries (`> 45 minutes`). Specifically, this project answers:
1. **SLA Baseline:** What percentage of total orders meet vs. breach the 45-minute delivery target, and how is total delivery time split between kitchen prep and road transit?
2. **Environmental & Temporal Impact:** How severely do adverse weather (`Snowy`, `Rainy`, `Foggy`) and peak ordering windows (`Evening` vs. `Morning`) degrade delivery speed?
3. **Fleet & Traffic Efficiency:** Which vehicle types (`Bike`, `Scooter`, `Car`) maintain the highest SLA compliance under `High` traffic congestion?
4. **Courier Experience:** Does courier tenure (`0–9 years`) measurably reduce transit times and delivery variance?

---

## 🛠️ Tech Stack & Architecture
* **Data Cleaning & Feature Engineering:** Microsoft Excel (Missing-value imputation, static value conversion, UTF-8 CSV standardization)
* **Relational Database & Analysis:** MySQL Workbench (`food_delivery_db`, aggregations, `CASE` bucketing, window functions `RANK() OVER`)
* **Business Intelligence & Visualization:** Power BI Desktop (Custom DAX measures, dynamic slicers, conditional formatting, single-page executive layout)

### Repository Structure
```text
food-delivery-analytics/
├── data/
│   ├── Food_Delivery_Times.csv          # Raw dataset (1,000 records, 9 attributes)
│   └── food_delivery_cleaned.csv        # Cleaned dataset with 3 engineered KPI columns (12 attributes)
├── sql/
│   ├── 01_setup_and_import.sql          # MySQL schema creation and table setup
│   └── 02_business_analysis.sql         # 7 operational SQL queries (SLA, weather, traffic, fleet, tenure)
├── dashboard/
│   ├── delivery_performance.pbix        # Interactive Power BI report file
│   └── screenshots/
│       └── food_delivery_dashboard.pdf  # High-resolution dashboard preview
└── README.md                            # Project documentation & business recommendations
```

---

## 🧹 Data Preparation & Feature Engineering
The raw dataset (`1,000` rows) contained missing categorical values in `Weather`, `Traffic_Level`, and `Time_of_Day`, as well as missing numeric values in `Courier_Experience_yrs`.

1. **Missing Value Imputation:**
   * Replaced blank entries in `Weather`, `Traffic_Level`, and `Time_of_Day` with `"Unknown"` to preserve order volume integrity without distorting category averages.
   * Imputed missing `Courier_Experience_yrs` entries with the dataset median (`5 years`) to avoid skewing tenure distributions.
2. **Engineered Operational Features:**
   * **`Transit_Time_min`:** `Delivery_Time_min - Preparation_Time_min` — isolates pure road travel duration from restaurant kitchen prep time.
   * **`Distance_Bucket`:** Categorizes trips into `0-5 km (Short)`, `5-12 km (Medium)`, and `12+ km (Long)` tiers.
   * **`SLA_Status`:** Flags every order as `"On-Time"` (`<= 45 min`) or `"Delayed"` (`> 45 min`).

---

## 🔍 Key Analytical Findings
* **High Overall SLA Breach Rate:** Across `1,000` orders, the average total delivery time is **56.73 minutes** (`~17 min` average kitchen prep + `~31–39 min` road transit), resulting in a **66.0% SLA breach rate** (`34.0%` On-Time Delivery).
* **Weather & Congestion Multipliers:** `Snowy` conditions push average delivery times to **67 minutes**, compared to **53 minutes** in `Clear` weather—a **+26.4% slowdown**. Under `High` traffic, delivery times climb above **63–68 minutes** across all vehicle classes.
* **Two-Wheelers Outperform Cars in Heavy Traffic:** In `High` traffic congestion, **Bikes** (`63.44 min` avg, `77%` delay rate) and **Scooters** (`65.30 min` avg, `74%` delay rate) consistently outperform **Cars** (`67.78 min` avg, `89%` delay rate).
* **Consistent Kitchen Prep Bottleneck:** Average restaurant preparation time remains steady at **~17 minutes** across all distance buckets, meaning kitchen delays consume over one-third of the entire 45-minute SLA budget before a courier even leaves the restaurant.

---

## 📊 Power BI Dashboard & DAX Measures

![Food Delivery Operations & SLA Performance Dashboard](dashboard/screenshots/food_delivery_dashboard.png)

### Core DAX Measures Built
```dax
Total Orders = COUNTROWS(deliveries)

Avg Delivery Time (Min) = AVERAGE(deliveries[Delivery_Time_min])

Avg Prep Time (Min) = AVERAGE(deliveries[Preparation_Time_min])

Avg Transit Time (Min) = AVERAGE(deliveries[Transit_Time_min])

Delayed Orders = CALCULATE([Total Orders], deliveries[SLA_Status] = "Delayed")

SLA Breach Rate % = DIVIDE([Delayed Orders], [Total Orders], 0)

On-Time Delivery % = 1 - [SLA Breach Rate %]
```

### Dashboard Highlights
* **Interactive Slicers:** Filter dynamically across `Vehicle_Type`, `Traffic_Level`, and `Distance_Bucket`.
* **Executive KPI Strip:** Tracks `Total Orders`, `Avg Delivery Time (Min)`, `Avg Transit Time (Min)`, `On-Time Delivery %`, and `SLA Breach Rate %`.
* **Diagnostic Visuals:** Combines a distance-vs-time scatter plot, weather and peak-hour bar/column charts, a 100% stacked prep-vs-transit breakdown, a vehicle-by-traffic SLA matrix, and a courier experience dual-axis chart.

---

## 💡 Strategic Recommendations
1. **Dynamic Fleet Dispatch Rules:** Restrict `Car` assignments on short and medium trips (`0–12 km`) during `High` traffic periods and prioritize `Bikes` and `Scooters`, which reduce average transit delays by `4+ minutes` and cut SLA breaches by `12–15 percentage points`.
2. **Weather-Adjusted Customer ETAs:** Automatically add a **+10 to +14 minute buffer** to customer-facing ETAs during `Rainy` and `Snowy` conditions to protect customer satisfaction scores when physical transit speeds drop.
3. **Parallel Courier Dispatching for High-Prep Kitchens:** Trigger courier dispatch alerts halfway through the `17-minute` kitchen preparation window rather than waiting for order completion, shaving `5–8 minutes` off idle courier wait times and bringing medium-distance orders back inside the 45-minute SLA threshold.

---

## 🚀 How to Run This Project
1. **Database Setup:** Execute `sql/01_setup_and_import.sql` in MySQL Workbench and import `data/food_delivery_cleaned.csv` into the `deliveries` table.
2. **SQL Exploration:** Run `sql/02_business_analysis.sql` to reproduce all 7 operational KPI tables.
3. **Interactive Dashboard:** Open `dashboard/delivery_performance.pbix` in **Power BI Desktop** (connects directly to `data/food_delivery_cleaned.csv` with zero external credentials required).
