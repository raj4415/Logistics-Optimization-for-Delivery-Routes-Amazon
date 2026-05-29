use logistic_optimization;
--  Task 1 
-- Identify and delete duplicate Order_ID records. 
select Order_ID , count(*)
from orders
group by Order_ID
having count(*)>1;


-- Replace null Traffic_Delay_Min with the average delay for that route.
select * from routes where Traffic_Delay_Min is null;

UPDATE routes rt
JOIN (
    SELECT Route_ID, AVG(Traffic_Delay_Min) avg_delay
    FROM routes
    GROUP BY Route_ID
) r
ON rt.Route_ID = r.Route_ID
SET rt.Traffic_Delay_Min = r.avg_delay
WHERE rt.Traffic_Delay_Min IS NULL;

-- Convert all date columns into YYYY-MM-DD format using SQL functions. 
SELECT 
    DATE_FORMAT(Order_Date, '%Y-%m-%d') AS Order_Date,
    DATE_FORMAT(Expected_Delivery_Date, '%Y-%m-%d') AS Expected_Date,
    DATE_FORMAT(Actual_Delivery_Date, '%Y-%m-%d') AS Actual_Date
FROM orders;
select Order_date from orders;


-- Ensure that no Actual_Delivery_Date is before Order_Date (flag such records).
select * from orders where Actual_Delivery_Date<Order_Date;
delete from orders where Actual_Delivery_Date<Order_Date;

SELECT 
    Order_ID,
    Order_Date,
    Actual_Delivery_Date,

    CASE 
        WHEN Actual_Delivery_Date < Order_Date 
        THEN 'Invalid'
        ELSE 'Valid'
    END AS data_status

FROM orders;
