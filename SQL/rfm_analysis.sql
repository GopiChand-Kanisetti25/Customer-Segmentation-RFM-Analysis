
USE customer_segmentation;

-- 1. Total customers
SELECT COUNT(*) AS total_customers
FROM rfm_customer_segments;

-- 2. Customer segment summary
SELECT
    Customer_Segment,
    COUNT(*) AS total_customers,
    ROUND(AVG(Monetary), 2) AS average_spending
FROM rfm_customer_segments
GROUP BY Customer_Segment
ORDER BY total_customers DESC;

-- 3. Top 10 highest-spending customers
SELECT
    customer_unique_id,
    Recency,
    Frequency,
    Monetary,
    Customer_Segment
FROM rfm_customer_segments
ORDER BY Monetary DESC
LIMIT 10;

-- 4. Average spending by customer segment
SELECT
    Customer_Segment,
    ROUND(AVG(Monetary), 2) AS average_spending
FROM rfm_customer_segments
GROUP BY Customer_Segment
ORDER BY average_spending DESC;

-- 5. At-risk customers
SELECT *
FROM rfm_customer_segments
WHERE Customer_Segment = 'At Risk'
ORDER BY Monetary DESC;
