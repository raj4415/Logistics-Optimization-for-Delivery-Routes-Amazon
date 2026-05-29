use logistic_optimization;
-- Task 4: Warehouse Performance 
--  Find the top 3 warehouses with the highest average processing time

select Warehouse_ID, 
avg(Processing_Time_Min) as AVG_Processing_Time_Min from warehouses
Group by Warehouse_ID
order by AVG_Processing_Time_Min desc
limit 3;

-- Calculate total vs. delayed shipments for each warehouse. 
SELECT 
    Warehouse_ID,

    COUNT(*) AS total_orders,

    SUM(
        CASE 
            WHEN DATEDIFF(Actual_Delivery_Date, Expected_Delivery_Date) > 0 
            THEN 1 ELSE 0 
        END
    ) AS delayed_orders

FROM orders

GROUP BY Warehouse_ID;

-- Use CTEs to find bottleneck warehouses where processing time > global average. 

WITH avg_val AS (
    SELECT AVG(Processing_Time_Min) AS global_avg
    FROM warehouses
)

SELECT 
    w.Warehouse_ID,
    w.Processing_Time_Min,
    a.global_avg,

    CASE 
        WHEN w.Processing_Time_Min > a.global_avg 
        THEN 'Bottleneck'
        ELSE 'Normal'
    END AS bottleneck_status

FROM warehouses w
JOIN avg_val a;
-- Rank warehouses based on on-time delivery percentage.
SELECT 
    Warehouse_ID,

    (SUM(
        CASE 
            WHEN DATEDIFF(Actual_Delivery_Date, Expected_Delivery_Date) = 0 
            THEN 1 ELSE 0 
        END
    ) * 100.0 / COUNT(*)) AS ontime_percent,

    RANK() OVER (
        ORDER BY 
        (SUM(
            CASE 
                WHEN DATEDIFF(Actual_Delivery_Date, Expected_Delivery_Date) = 0 
                THEN 1 ELSE 0 
            END
        ) * 100.0 / COUNT(*)) DESC
    ) AS rank_warehouse

FROM orders

GROUP BY Warehouse_ID;