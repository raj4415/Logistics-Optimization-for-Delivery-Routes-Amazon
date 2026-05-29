-- Task 2: Delivery Delay Analysis
-- Calculate delivery delay (in days) for each order
select Order_Id,Customer_ID,
DATEDIff(Actual_Delivery_Date,Expected_Delivery_Date) as Delay_Day
from orders;
-- Find Top 10 delayed routes based on average delay days. 
select Route_Id,
avg(datediff( Actual_Delivery_Date, Expected_Delivery_Date)) as AVG_Delay_Day
from orders 
group by Route_ID
order by Avg_Delay_Day desc
limit 10;

-- Use window functions to rank all orders by delay within each warehouse.
SELECT 
    Order_ID,
    Warehouse_ID,
    DATEDIFF(Actual_Delivery_Date, Expected_Delivery_Date) AS delay_days,
    dense_rank() OVER (
        PARTITION BY Warehouse_ID 
        ORDER BY DATEDIFF(Actual_Delivery_Date, Expected_Delivery_Date) DESC
    ) AS rank_in_warehouse
FROM orders;