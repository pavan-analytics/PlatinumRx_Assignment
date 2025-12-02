Q1. For every user in the system, get the user_id and last booked room_no 
SELECT user_id, booking_id, room_no, booking_date
FROM (
  SELECT b.*,
         ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY booking_date DESC) AS rn
  FROM bookings b
) t
WHERE rn = 1
ORDER BY user_id;


2. Get booking_id and total billing amount of every booking created in November, 2021
SELECT
  bc.booking_id,
  SUM(bc.item_quantity * i.item_rate) AS booking_total
FROM booking_commercials bc
JOIN bookings b ON bc.booking_id = b.booking_id
JOIN items i ON bc.item_id = i.item_id
WHERE b.booking_date >= '2021-11-01'::timestamp
  AND b.booking_date <  '2021-12-01'::timestamp
GROUP BY bc.booking_id
ORDER BY booking_total DESC;


3. Get bill_id and bill amount of all the bills raised in October, 2021 having bill amount >1000
SELECT
  bc.bill_id,
  SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE bc.bill_date >= '2021-10-01'::timestamp
  AND bc.bill_date <  '2021-11-01'::timestamp
GROUP BY bc.bill_id
HAVING SUM(bc.item_quantity * i.item_rate) > 1000
ORDER BY bill_amount DESC;


4. Determine the most ordered and least ordered item of each month of year 2021 
WITH monthly_item_qty AS (
  SELECT
    DATE_TRUNC('month', bc.bill_date) AS month_start,
    bc.item_id,
    i.item_name,
    SUM(bc.item_quantity) AS total_qty
  FROM booking_commercials bc
  JOIN items i ON bc.item_id = i.item_id
  WHERE bc.bill_date >= '2021-01-01'::timestamp
    AND bc.bill_date <  '2022-01-01'::timestamp
  GROUP BY DATE_TRUNC('month', bc.bill_date), bc.item_id, i.item_name
),
ranked AS (
  SELECT
    month_start,
    item_id,
    item_name,
    total_qty,
    RANK() OVER (PARTITION BY month_start ORDER BY total_qty DESC) AS desc_rank,
    RANK() OVER (PARTITION BY month_start ORDER BY total_qty ASC)  AS asc_rank
  FROM monthly_item_qty
)
SELECT month_start,
       'most_ordered' AS which,
       item_id,
       item_name,
       total_qty
FROM ranked
WHERE desc_rank = 1
UNION ALL
SELECT month_start,
       'least_ordered' AS which,
       item_id,
       item_name,
       total_qty
FROM ranked
WHERE asc_rank = 1
ORDER BY month_start, which;

5. Find the customers with the second highest bill value of each month of year 2021
WITH bill_per_booking AS (
  SELECT
    b.booking_id,
    b.user_id,
    DATE_TRUNC('month', bc.bill_date) AS month_start,
    SUM(bc.item_quantity * i.item_rate) AS booking_bill_amount
  FROM booking_commercials bc
  JOIN bookings b ON bc.booking_id = b.booking_id
  JOIN items i ON bc.item_id = i.item_id
  WHERE bc.bill_date >= '2021-01-01'::timestamp
    AND bc.bill_date <  '2022-01-01'::timestamp
  GROUP BY b.booking_id, b.user_id, DATE_TRUNC('month', bc.bill_date)
),
user_month_totals AS (
  SELECT
    month_start,
    user_id,
    SUM(booking_bill_amount) AS total_user_bill_in_month
  FROM bill_per_booking
  GROUP BY month_start, user_id
),
ranked_users AS (
  SELECT
    month_start,
    user_id,
    total_user_bill_in_month,
    DENSE_RANK() OVER (PARTITION BY month_start ORDER BY total_user_bill_in_month DESC) AS dr
  FROM user_month_totals
)
SELECT
  month_start,
  user_id,
  total_user_bill_in_month AS amount,
  '2nd_highest_customer_total_in_month' AS note
FROM ranked_users
WHERE dr = 2
ORDER BY month_start;