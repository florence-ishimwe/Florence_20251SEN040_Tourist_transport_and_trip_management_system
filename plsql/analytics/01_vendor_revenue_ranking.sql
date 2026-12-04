-- Name: Ishimwe Florence
-- ID: 20251SEN040
-- Group: C wednesday
-- Project: Tourist Transport and Trip Management System
-- Business Question:
-- Which vendors generate the highest total revenue?

SELECT
    VENDORID,
    COUNT(*) AS TOTAL_TRIPS,
    SUM(TOTALAMOUNT) AS TOTAL_REVENUE,
    RANK() OVER (
        ORDER BY SUM(TOTALAMOUNT) DESC
    ) AS REVENUE_RANK
FROM TRIP
GROUP BY VENDORID
ORDER BY REVENUE_RANK;
