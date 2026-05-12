**# 🍔 Food Delivery Analysis SQL Project**



**## 📌 Project Overview**

**This project analyzes food delivery order data using SQL to uncover business insights related to customer behavior, restaurant performance, revenue trends, delivery efficiency, and operational KPIs.**



**The project simulates a real-world food delivery business scenario similar to Uber Eats, Deliveroo, or DoorDash.**



**---**



**## 🎯 Business Problem**

**Food delivery companies need to understand:**



**- Which restaurants generate the highest revenue**

**- Peak customer ordering times**

**- Delivery performance efficiency**

**- Customer spending behavior**

**- Cancellation trends**

**- Revenue contribution by restaurant/category**



**This SQL project solves these analytical questions using real business logic.**



**-- DELIVERY PROJECT**



SELECT \* FROM FOOD\_ORDERS;



CREATE TABLE food\_orders (

&#x20;   order\_id INT,

&#x20;   customer\_id INT,

&#x20;   restaurant\_name VARCHAR(100),

&#x20;   food\_category VARCHAR(50),

&#x20;   order\_amount DECIMAL(10,2),

&#x20;   delivery\_time INT,

&#x20;   order\_date DATE,

&#x20;   order\_time TIME,

&#x20;   delivery\_status VARCHAR(20)

);



INSERT INTO FOOD\_ORDERS VALUES

(1, 101, 'Pizza Hub', 'Pizza', 25.50, 30, '2023-01-01', '12:30:00', 'Delivered'),

(2, 102, 'Burger Town', 'Burger', 15.00, 45, '2023-01-01', '18:00:00', 'Delivered'),

(3, 101, 'Pizza Hub', 'Pizza', 35.00, 25, '2023-01-02', '13:00:00', 'Delivered'),

(4, 103, 'Sushi World', 'Sushi', 50.00, 60, '2023-01-02', '20:00:00', 'Cancelled'),

(5, 104, 'Burger Town', 'Burger', 22.00, 35, '2023-01-03', '11:30:00', 'Delivered'),

(6, 102, 'Pizza Hub', 'Pizza', 40.00, 50, '2023-01-03', '19:30:00', 'Delivered')

;



SELECT \* FROM FOOD\_ORDERS;



**-- 1. TOTAL REVENUE;**



SELECT RESTAURANT\_NAME,FOOD\_CATEGORY,SUM(ORDER\_AMOUNT) AS TOTAL

FROM FOOD\_ORDERS

GROUP BY 1,2;



**-- 2. 	Orders by Food Category**



SELECT FOOD\_CATEGORY,COUNT(\*)

FROM FOOD\_ORDERS

GROUP BY 1;



**-- 3.Average Delivery Time**



SELECT restaurant\_name,FOOD\_CATEGORY,AVG(DELIVERY\_TIME) AS AVG

FROM FOOD\_ORDERS

GROUP BY 1,2;





**-- 4.Delivered vs Cancelled Orders**



SELECT DELIVERY\_STATUS,count(\*)

from food\_orders

group by 1;



**-- 5.Peak Ordering Hours**



SELECT HOUR(order\_time) AS order\_hour,

COUNT(\*) AS total\_orders

FROM food\_orders

GROUP BY order\_hour

ORDER BY total\_orders DESC;



**-- 6.Top Customers by Spending**



SELECT CUSTOMER\_ID,SUM(ORDER\_AMOUNT)

FROM FOOD\_ORDERS

GROUP BY 1

ORDER BY 2 DESC;



**-- 7.Running Revenue Trend**



SELECT ORDER\_DATE,

SUM(ORDER\_AMOUNT) AS DAILY\_SALES,

SUM(SUM(ORDER\_AMOUNT)) OVER (ORDER BY ORDER\_DATE) AS RUNNING\_REVENUE

FROM FOOD\_ORDERS

GROUP BY ORDER\_DATE;

;



**-- 8.Top Restaurant per Category**

SELECT \*

FROM (

&#x20;   SELECT restaurant\_name,

&#x20;   food\_category,

&#x20;   SUM(order\_amount) AS revenue,

&#x20;   RANK() OVER (

&#x20;       PARTITION BY food\_category

&#x20;       ORDER BY SUM(order\_amount) DESC

&#x20;   ) AS rnk

&#x20;   FROM food\_orders

&#x20;   GROUP BY restaurant\_name, food\_category

) t

WHERE rnk = 1;





**-- end of project**





