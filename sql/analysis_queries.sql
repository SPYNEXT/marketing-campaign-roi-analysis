-- KPI summary
SELECT SUM(spend_ngn) AS spend_ngn_total,
       SUM(revenue_ngn) AS revenue_ngn_total,
       ROUND(AVG(rate_pct),2) AS average_rate_pct
FROM data;

-- Performance by channel
SELECT channel, SUM(spend_ngn) AS spend_ngn_total,
       SUM(revenue_ngn) AS revenue_ngn_total,
       ROUND(AVG(rate_pct),2) AS average_rate_pct
FROM data GROUP BY channel ORDER BY average_rate_pct DESC;

-- Monthly trend
SELECT month, SUM(spend_ngn) AS spend_ngn_total, SUM(revenue_ngn) AS revenue_ngn_total
FROM data GROUP BY month ORDER BY month;
