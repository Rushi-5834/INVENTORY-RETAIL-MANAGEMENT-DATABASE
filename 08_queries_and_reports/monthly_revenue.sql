SELECT DATE_FORMAT(payment_date,'%Y-%m') AS month,
       SUM(amount) AS revenue
FROM payments
GROUP BY month
ORDER BY month;
