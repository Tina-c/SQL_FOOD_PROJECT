-- DELIVERY PROJECT

SELECT * FROM FOOD_ORDERS;

CREATE TABLE food_orders (
    order_id INT,
    customer_id INT,
    restaurant_name VARCHAR(100),
    food_category VARCHAR(50),
    order_amount DECIMAL(10,2),
    delivery_time INT,
    order_date DATE,
    order_time TIME,
    delivery_status VARCHAR(20)
);

INSERT INTO FOOD_ORDERS VALUES
(1, 101, 'Pizza Hub', 'Pizza', 25.50, 30, '2023-01-01', '12:30:00', 'Delivered'),
(2, 102, 'Burger Town', 'Burger', 15.00, 45, '2023-01-01', '18:00:00', 'Delivered'),
(3, 101, 'Pizza Hub', 'Pizza', 35.00, 25, '2023-01-02', '13:00:00', 'Delivered'),
(4, 103, 'Sushi World', 'Sushi', 50.00, 60, '2023-01-02', '20:00:00', 'Cancelled'),
(5, 104, 'Burger Town', 'Burger', 22.00, 35, '2023-01-03', '11:30:00', 'Delivered'),
(6, 102, 'Pizza Hub', 'Pizza', 40.00, 50, '2023-01-03', '19:30:00', 'Delivered')
;

SELECT * FROM FOOD_ORDERS;

-- 1. TOTAL REVENUE;

SELECT RESTAURANT_NAME,FOOD_CATEGORY,SUM(ORDER_AMOUNT) AS TOTAL
FROM FOOD_ORDERS
GROUP BY 1,2;

-- 2. 	Orders by Food Category

SELECT FOOD_CATEGORY,COUNT(*)
FROM FOOD_ORDERS
GROUP BY 1;

-- 3.Average Delivery Time

SELECT restaurant_name,FOOD_CATEGORY,AVG(DELIVERY_TIME) AS AVG
FROM FOOD_ORDERS
GROUP BY 1,2;


-- 4.Delivered vs Cancelled Orders

SELECT DELIVERY_STATUS,count(*)
from food_orders
group by 1;

-- 5.Peak Ordering Hours

SELECT HOUR(order_time) AS order_hour,
COUNT(*) AS total_orders
FROM food_orders
GROUP BY order_hour
ORDER BY total_orders DESC;

-- 6.Top Customers by Spending

SELECT CUSTOMER_ID,SUM(ORDER_AMOUNT)
FROM FOOD_ORDERS
GROUP BY 1
ORDER BY 2 DESC;

-- 7.Running Revenue Trend

SELECT ORDER_DATE,
SUM(ORDER_AMOUNT) AS DAILY_SALES,
SUM(SUM(ORDER_AMOUNT)) OVER (ORDER BY ORDER_DATE) AS RUNNING_REVENUE
FROM FOOD_ORDERS
GROUP BY ORDER_DATE;
;

-- 8.Top Restaurant per Category
SELECT *
FROM (
    SELECT restaurant_name,
    food_category,
    SUM(order_amount) AS revenue,
    RANK() OVER (
        PARTITION BY food_category
        ORDER BY SUM(order_amount) DESC
    ) AS rnk
    FROM food_orders
    GROUP BY restaurant_name, food_category
) t
WHERE rnk = 1;


-- end of project

