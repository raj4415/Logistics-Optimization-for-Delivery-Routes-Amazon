use logistic_optimization;
-- Task 7: Advanced KPI Reporting 
-- Average Delivery Delay per Region (Start_Location). 
SELECT 
    r.Start_Location,

    AVG(DATEDIFF(o.Actual_Delivery_Date, o.Expected_Delivery_Date)) AS avg_delay_days

FROM orders o
JOIN routes r 
ON o.Route_ID = r.Route_ID

GROUP BY r.Start_Location;
-- On-Time Delivery % = (Total On-Time Deliveries / Total Deliveries) * 100.
SELECT 

    COUNT(*) AS total_deliveries,

    SUM(
        CASE 
            WHEN DATEDIFF(Actual_Delivery_Date, Expected_Delivery_Date) = 0 
            THEN 1 ELSE 0 
        END
    ) AS ontime_deliveries,

    (SUM(
        CASE 
            WHEN DATEDIFF(Actual_Delivery_Date, Expected_Delivery_Date) = 0 
            THEN 1 ELSE 0 
        END
    ) * 100.0 / COUNT(*)) AS ontime_percentage

FROM orders;


-- Average Traffic Delay per Route.
SELECT 
    Route_ID,
    AVG(Traffic_Delay_Min) AS avg_traffic_delay
FROM routes
GROUP BY Route_ID;