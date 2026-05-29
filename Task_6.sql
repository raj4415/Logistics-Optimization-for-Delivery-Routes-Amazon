-- Task 6: Shipment Tracking Analytics 
-- For each order, list the last checkpoint and time. 
SELECT 
    Order_ID,
    Checkpoint,
    Checkpoint_Time
FROM (
    SELECT 
        Order_ID,
        Checkpoint,
        Checkpoint_Time,
        ROW_NUMBER() OVER (
            PARTITION BY Order_ID 
            ORDER BY Checkpoint_Time DESC
        ) AS rn
    FROM shipment_tracking_table
) t
WHERE rn = 1;

--  Find the most common delay reasons (excluding None). 
SELECT 
    Delay_Reason,
    COUNT(*) AS delay_count
FROM shipment_tracking_table
WHERE Delay_Reason <> 'None'
GROUP BY Delay_Reason
ORDER BY delay_count DESC;

-- Identify orders with >2 delayed checkpoints 
SELECT 
    Order_ID,
    COUNT(*) AS delayed_checkpoints
FROM shipment_tracking_table
WHERE Delay_Reason <> 'None'
GROUP BY Order_ID
HAVING COUNT(*) > 2;
