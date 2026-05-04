SELECT * FROM investments LIMIT 10;

SELECT city, AVG(investment_amount)
FROM investments
GROUP BY city;

SELECT investor_name, SUM(investment_amount) AS total
FROM investments
GROUP BY investor_name
HAVING total > 500000;

SELECT * FROM investments
WHERE returns_percentage < 0;