-- Task 5: Delivery Agent Performance 
use logistic_optimization;
-- Rank agents (per route) by on-time delivery percentage  
SELECT 
    Agent_ID,
    Route_ID,
    On_Time_Percentage,

    RANK() OVER (
        PARTITION BY Route_ID
        ORDER BY On_Time_Percentage DESC
    ) AS rank_in_route

FROM deliveryagents;

-- Find agents with on-time % < 80%. 
SELECT 
    a.Agent_ID,

    COUNT(*) AS total_orders,

    SUM(
        CASE 
            WHEN DATEDIFF(o.Actual_Delivery_Date, o.Expected_Delivery_Date) = 0 
            THEN 1 ELSE 0 
        END
    ) AS ontime_orders,

    (SUM(
        CASE 
            WHEN DATEDIFF(o.Actual_Delivery_Date, o.Expected_Delivery_Date) = 0 
            THEN 1 ELSE 0 
        END
    ) * 100.0 / COUNT(*)) AS ontime_percent

FROM orders o
JOIN deliveryagents a 
ON o.Route_ID = a.Route_ID

GROUP BY a.Agent_ID

HAVING ontime_percent < 80;

-- Compare average speed of top 5 vs bottom 5 agents using subqueries.
SELECT 
    'Top 5 Agents' AS category,
    AVG(Avg_Speed_KM_HR) AS avg_speed
FROM (
    SELECT Avg_Speed_KM_HR
    FROM deliveryagents
    ORDER BY Avg_Speed_KM_HR DESC
    LIMIT 5
) top_agents

UNION ALL

SELECT 
    'Bottom 5 Agents' AS category,
    AVG(Avg_Speed_KM_HR) AS avg_speed
FROM (
    SELECT Avg_Speed_KM_HR
    FROM deliveryagents
    ORDER BY Avg_Speed_KM_HR ASC
    LIMIT 5
) bottom_agents;
