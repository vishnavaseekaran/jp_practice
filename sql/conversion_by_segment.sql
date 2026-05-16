SELECT
    segment,
    AVG(sales) AS avg_sales,
    AVG(converted) AS conversion_rate
FROM df
GROUP BY segment
ORDER BY conversion_rate DESC;