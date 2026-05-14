USE churn_analysis;

SHOW TABLES;

RENAME TABLE `telco-customer-churn`
TO customer_churn;

SHOW TABLES;

SELECT * FROM customer_churn
LIMIT 5;

SELECT Churn,
       COUNT(*) AS total_customers
FROM customer_churn
GROUP BY Churn;

SELECT Contract,
       Churn,
       COUNT(*) AS total_customers
FROM customer_churn
GROUP BY Contract, Churn
ORDER BY Contract;

SELECT Churn,
       AVG(MonthlyCharges) AS avg_monthly_charge
FROM customer_churn
GROUP BY Churn;

SELECT InternetService,
       Churn,
       COUNT(*) AS total_customers
FROM customer_churn
GROUP BY InternetService, Churn;

SELECT Churn,
       AVG(tenure) AS avg_tenure
FROM customer_churn
GROUP BY Churn;

SELECT PaymentMethod,
       Churn,
       COUNT(*) AS total_customers
FROM customer_churn
GROUP BY PaymentMethod, Churn;

SELECT Churn,
       AVG(TotalCharges) AS avg_total_spending
FROM customer_churn
GROUP BY Churn;

SELECT SeniorCitizen,
       Churn,
       COUNT(*) AS total_customers
FROM customer_churn
GROUP BY SeniorCitizen, Churn;