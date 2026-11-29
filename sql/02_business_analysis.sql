USE food_delivery_db;

-- 1. Overall Average Delivery Time & % Exceeding 45-Min SLA (Q1 & Q9)
SELECT 
    COUNT(*) AS total_orders,
    ROUND(AVG(Delivery_Time_min), 2) AS avg_delivery_min,
    ROUND(AVG(Preparation_Time_min), 2) AS avg_prep_min,
    ROUND(AVG(Transit_Time_min), 2) AS avg_transit_min,
    SUM(CASE WHEN SLA_Status = 'Delayed' THEN 1 ELSE 0 END) AS delayed_orders,
    ROUND(SUM(CASE WHEN SLA_Status = 'Delayed' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS sla_breach_pct
FROM deliveries;

-- 2. Distance Tier Impact on Transit Time & Delays (Q2 & Q4)
SELECT 
    Distance_Bucket,
    COUNT(*) AS total_orders,
    ROUND(AVG(Distance_km), 2) AS avg_distance_km,
    ROUND(AVG(Delivery_Time_min), 2) AS avg_delivery_min,
    ROUND(AVG(Transit_Time_min), 2) AS avg_transit_min,
    ROUND(SUM(CASE WHEN SLA_Status = 'Delayed' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS delay_rate_pct
FROM deliveries
GROUP BY Distance_Bucket
ORDER BY avg_distance_km;

-- 3. Peak Hours / Time of Day Performance (Q3 & Q6)
SELECT 
    Time_of_Day,
    COUNT(*) AS total_orders,
    ROUND(AVG(Delivery_Time_min), 2) AS avg_delivery_min,
    ROUND(AVG(Preparation_Time_min), 2) AS avg_prep_min,
    ROUND(SUM(CASE WHEN SLA_Status = 'Delayed' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS delay_rate_pct
FROM deliveries
WHERE Time_of_Day <> 'Unknown'
GROUP BY Time_of_Day
ORDER BY avg_delivery_min DESC;

-- 4. Weather Conditions Impact on Delivery Time (Q5)
SELECT 
    Weather,
    COUNT(*) AS total_orders,
    ROUND(AVG(Delivery_Time_min), 2) AS avg_delivery_min,
    ROUND(AVG(Transit_Time_min), 2) AS avg_transit_min,
    ROUND(SUM(CASE WHEN SLA_Status = 'Delayed' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS delay_rate_pct
FROM deliveries
WHERE Weather <> 'Unknown'
GROUP BY Weather
ORDER BY avg_delivery_min DESC;

-- 5. Vehicle Type Efficiency Across Traffic Conditions (Q7)
SELECT 
    Vehicle_Type,
    Traffic_Level,
    COUNT(*) AS total_orders,
    ROUND(AVG(Delivery_Time_min), 2) AS avg_delivery_min,
    ROUND(AVG(Distance_km / NULLIF(Transit_Time_min / 60.0, 0)), 2) AS avg_speed_kmh,
    ROUND(SUM(CASE WHEN SLA_Status = 'Delayed' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS delay_rate_pct
FROM deliveries
WHERE Traffic_Level <> 'Unknown'
GROUP BY Vehicle_Type, Traffic_Level
ORDER BY Traffic_Level, avg_delivery_min;

-- 6. Traffic Level Bottleneck Severity Ranking (Q8)
SELECT 
    Traffic_Level,
    COUNT(*) AS total_orders,
    ROUND(AVG(Delivery_Time_min), 2) AS avg_delivery_min,
    ROUND(AVG(Delivery_Time_min) - (SELECT AVG(Delivery_Time_min) FROM deliveries), 2) AS diff_from_overall_avg,
    RANK() OVER (ORDER BY AVG(Delivery_Time_min) DESC) AS delay_severity_rank
FROM deliveries
WHERE Traffic_Level <> 'Unknown'
GROUP BY Traffic_Level;

-- 7. Kitchen Prep Time vs. Courier Experience Impact (Q2 & Q10)
SELECT 
    CASE 
        WHEN Courier_Experience_yrs <= 2 THEN 'Junior (0-2 yrs)'
        WHEN Courier_Experience_yrs <= 6 THEN 'Mid-Level (3-6 yrs)'
        ELSE 'Senior (7+ yrs)'
    END AS experience_tier,
    COUNT(*) AS total_orders,
    ROUND(AVG(Delivery_Time_min), 2) AS avg_delivery_min,
    ROUND(AVG(Transit_Time_min), 2) AS avg_transit_min,
    ROUND(SUM(CASE WHEN SLA_Status = 'Delayed' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS delay_rate_pct
FROM deliveries
GROUP BY experience_tier
ORDER BY avg_delivery_min;