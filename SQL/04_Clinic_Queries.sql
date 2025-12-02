1. Find the revenue we got from each sales channel in a given year 
SELECT
  cs.sales_channel,
  SUM(cs.amount) AS revenue
FROM clinic_sales cs
WHERE cs.datetime >= '2021-01-01'::timestamp
  AND cs.datetime <  '2022-01-01'::timestamp
GROUP BY cs.sales_channel
ORDER BY revenue DESC;


2. Find top 10 the most valuable customers for a given year 
SELECT
  cs.uid,
  c.name,
  SUM(cs.amount) AS total_spent
FROM clinic_sales cs
LEFT JOIN customer c ON cs.uid = c.uid
WHERE cs.datetime >= '2021-01-01'::timestamp
  AND cs.datetime <  '2022-01-01'::timestamp
GROUP BY cs.uid, c.name
ORDER BY total_spent DESC
LIMIT 10;


3. Find month wise revenue, expense, profit , status (profitable / not-profitable) for a given year
WITH rev AS (
  SELECT DATE_TRUNC('month', datetime) AS month_start,
         SUM(amount) AS revenue
  FROM clinic_sales
  WHERE datetime >= '2021-01-01'::timestamp
    AND datetime <  '2022-01-01'::timestamp
  GROUP BY DATE_TRUNC('month', datetime)
),
exp AS (
  SELECT DATE_TRUNC('month', datetime) AS month_start,
         SUM(amount) AS expense
  FROM expenses
  WHERE datetime >= '2021-01-01'::timestamp
    AND datetime <  '2022-01-01'::timestamp
  GROUP BY DATE_TRUNC('month', datetime)
)
SELECT
  COALESCE(r.month_start, e.month_start)        AS month_start,
  COALESCE(r.revenue, 0)                        AS revenue,
  COALESCE(e.expense, 0)                        AS expense,
  COALESCE(r.revenue,0) - COALESCE(e.expense,0) AS profit,
  CASE
    WHEN COALESCE(r.revenue,0) - COALESCE(e.expense,0) > 0 THEN 'profitable'
    WHEN COALESCE(r.revenue,0) - COALESCE(e.expense,0) = 0 THEN 'break-even'
    ELSE 'not-profitable'
  END AS status
FROM rev r
FULL OUTER JOIN exp e ON r.month_start = e.month_start
ORDER BY month_start;

4. For each city find the most profitable clinic for a given month
WITH clinic_rev AS (
  SELECT cid, SUM(amount) AS revenue
  FROM clinic_sales
  WHERE datetime >= '2021-10-01'::timestamp
    AND datetime <  '2021-11-01'::timestamp
  GROUP BY cid
),
clinic_exp AS (
  SELECT cid, SUM(amount) AS expense
  FROM expenses
  WHERE datetime >= '2021-10-01'::timestamp
    AND datetime <  '2021-11-01'::timestamp
  GROUP BY cid
),
clinic_profit AS (
  SELECT c.cid,
         c.clinic_name,
         c.city,
         COALESCE(cr.revenue,0) AS revenue,
         COALESCE(ce.expense,0) AS expense,
         COALESCE(cr.revenue,0) - COALESCE(ce.expense,0) AS profit
  FROM clinics c
  LEFT JOIN clinic_rev cr ON c.cid = cr.cid
  LEFT JOIN clinic_exp ce ON c.cid = ce.cid
)
SELECT city, cid, clinic_name, revenue, expense, profit
FROM (
  SELECT *,
         ROW_NUMBER() OVER (PARTITION BY city ORDER BY profit DESC) AS rn
  FROM clinic_profit
) t
WHERE rn = 1
ORDER BY city;


5. For each state find the second least profitable clinic for a given month 
WITH clinic_rev AS (
  SELECT cid, SUM(amount) AS revenue
  FROM clinic_sales
  WHERE datetime >= '2021-10-01'::timestamp
    AND datetime <  '2021-11-01'::timestamp
  GROUP BY cid
),
clinic_exp AS (
  SELECT cid, SUM(amount) AS expense
  FROM expenses
  WHERE datetime >= '2021-10-01'::timestamp
    AND datetime <  '2021-11-01'::timestamp
  GROUP BY cid
),
clinic_profit AS (
  SELECT c.state, c.cid, c.clinic_name,
         COALESCE(cr.revenue,0) AS revenue,
         COALESCE(ce.expense,0) AS expense,
         COALESCE(cr.revenue,0) - COALESCE(ce.expense,0) AS profit
  FROM clinics c
  LEFT JOIN clinic_rev cr ON c.cid = cr.cid
  LEFT JOIN clinic_exp ce ON c.cid = ce.cid
)
SELECT state, cid, clinic_name, revenue, expense, profit
FROM (
  SELECT *,
         ROW_NUMBER() OVER (PARTITION BY state ORDER BY profit ASC) AS rn
  FROM clinic_profit
) t
WHERE rn = 2
ORDER BY state;