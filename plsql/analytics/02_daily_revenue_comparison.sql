-- Name: Ishimwe Florence
-- ID: 20251SEN040
-- Group: C wednesday
-- Project: Tourist Transport and Trip Management System

-- Business Question:
-- How does daily revenue change compared with the previous day?

SELECT
    TRUNC(PICKUPDATETIME) AS TRIP_DATE,
    SUM(TOTALAMOUNT) AS DAILY_REVENUE,
    LAG(SUM(TOTALAMOUNT)) OVER (
        ORDER BY TRUNC(PICKUPDATETIME)
    ) AS PREVIOUS_DAY_REVENUE
FROM TRIP
GROUP BY TRUNC(PICKUPDATETIME)
ORDER BY TRIP_DATE;
