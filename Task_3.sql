-- Task 3: Route Optimization Insights 
use logistic_optimization;
-- ● For each route, calculate: 
-- ○ Average delivery time (in days). 

select Route_ID,
avg(datediff(Actual_Delivery_Date,Order_Date)) as Average_Delivery_Time from orders 
group by Route_ID;

-- ○ Average traffic delay.
select Route_ID, avg(Traffic_Delay_Min)  as AVG_Traffic_Delay from routes
group by Route_ID;

-- ○ Distance-to-time efficiency ratio: Distance_KM / Average_Travel_Time_Min.
select Route_ID,
Distance_KM / Average_Travel_Time_Min as Efficiency from routes ;

-- Identify 3 routes with the worst efficiency ratio. 
select Route_ID,
 Distance_KM / Average_Travel_Time_Min as Efficiency from routes
order by Efficiency asc
limit 3;

-- Find routes with >20% delayed shipments. 

SELECT 
    Route_ID,

    -- Total orders
    COUNT(*) AS total_orders,

    -- Delayed orders
    SUM(
        CASE 
            WHEN DATEDIFF(Actual_Delivery_Date, Expected_Delivery_Date) > 0 
            THEN 1 
            ELSE 0 
        END
    ) AS delayed_orders,

    -- Delay percentage
    (SUM(
        CASE 
            WHEN DATEDIFF(Actual_Delivery_Date, Expected_Delivery_Date) > 0 
            THEN 1 
            ELSE 0 
        END
    ) * 100.0 / COUNT(*)) AS delay_percent

FROM orders

GROUP BY Route_ID

HAVING delay_percent > 20;


-- Recommend potential routes for optimization.
-- high delay 
SELECT 
    Route_ID,
    AVG(DATEDIFF(Actual_Delivery_Date, Expected_Delivery_Date)) AS avg_delay
FROM orders
GROUP BY Route_ID
ORDER BY avg_delay DESC;

-- high traffic 
SELECT 
    Route_ID,
    AVG(Traffic_Delay_Min) AS avg_traffic
FROM routes
GROUP BY Route_ID
ORDER BY avg_traffic DESC;

-- low efficiency
SELECT 
    r.Route_ID,
    r.Distance_KM / AVG(r.Estimated_Travel_Time_Min) AS efficiency
FROM routes r
JOIN orders o ON r.Route_ID = o.Route_ID
GROUP BY r.Route_ID
ORDER BY efficiency ASC;


SELECT 
    Route_ID,
    Distance_KM / AVG(Estimated_Travel_Time_Min) AS efficiency
FROM routes
GROUP BY Route_ID
ORDER BY efficiency;


