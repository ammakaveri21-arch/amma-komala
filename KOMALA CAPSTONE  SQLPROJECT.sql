create table capstone_sales_staging(
order_id INT PRIMARY KEY,
order_date DATE,
customer_id INT,
product_sku VARCHAR(100),
units_sold DECIMAL(12,2),
gross_revenue NUMERIC(12,2),
shipping_city varchar(100)
);
INSERT INTO  capstone_sales_staging(
order_id,
order_date,
customer_id,
product_sku,
units_sold,
gross_revenue,
shipping_city)
VALUES
(10011,'2025-01-15',101,'P101',2,10000,'HYD'),
(10012,'2025-01-20',102,'P102',4,15000,'HYD'),
(10013,'2026-01-25',103,'P103',6,20000,'USA'),
(10014,'2026-01-30',104,'P104',8,25000,'USA'),
(10015,'2026-04-10',105,'P105',10,30000,'UK'),
(10016,'2026-04-05',106,'P106',12,35000,'UK');

SELECT * FROM capstone_sales_staging;

create table capstone_products(
product_sku VARCHAR(100),
product_name VARCHAR(60),
category VARCHAR(100),
unit_cost NUMERIC(12,2)
);
INSERT INTO  capstone_products 
(Product_sku,product_name,category,unit_cost)
VALUES

('P101','LAPTOP','ELETRONIICS',35000),
('P102','MOBILE','ELETRONICS',15000),
('P103','CHAIR','FURNITURE',8000),
('P104','TABLE','FURNITURE',5000),
('P105','NOTEBOOK','STATIONERY',30),
('P106','PEN','STATIONERY',10);

SELECT * FROM capstone_products ;
------------ Aggregation functions-------------
select
    TRIM(UPPER(shipping_city))AS cleaned_city ,
	SUM(gross_revenue)AS total_revenue,
	COUNT(order_id)AS total_orders
FROM capstone_sales_staging
GROUP BY TRIM (UPPER(shipping_city))
ORDER BY total_revenue DESC;
------------INNER JOIN-----------------------
SELECT
p.category,
p.product_name,
SUM(s.gross_revenue)AS total_revenue,
SUM(s.units_sold* p.unit_cost) AS total_cost,
SUM(s.gross_revenue   -
    (s.units_sold * p.unit_cost))AS net_profit,
ROUND(
      SUM(s.gross_revenue   -
	    (s.units_sold  * p.unit_cost))
/ NULLIF (SUM(s.gross_revenue), 0) * 100,
2
) AS  profit_margin_percentage
FROM capstone_sales_staging  s
INNER JOIN  capstone_products p
      ON s.product_sku = p.product_sku
GROUP BY p.category, p.product_name
ORDER BY net_profit DESC;
---------EXTRACT----
SELECT 
    EXTRACT(YEAR FROM order_date) AS  fiscal_year,
	EXTRACT(QUARTER  FROM order_date)AS fiscal_quater,
	EXTRACT(MONTH FROM order_date)AS fiscal_month,
	SUM (gross_revenue) AS  total_revenue,
	COUNT(order_id)AS total_orders
FROM capstone_sales_staging
GROUP BY 
      EXTRACT(YEAR FROM order_date),
	  EXTRACT(QUARTER  FROM order_date),
	  EXTRACT(MONTH FROM order_date)
ORDER BY
	fiscal_year,
	fiscal_quater,
	fiscal_month;

WITH product_sales AS(
    SELECT 
	p.category,
	p.product_name,
	SUM(s.gross_revenue)AS total_revenue
FROM capstone_sales_staging s
INNER JOIN capstone_products p
  ON  s.product_sku = p.product_sku
  GROUP BY 
     p.category,
	 p.product_name
)
 SELECT 
     category,
	 product_name,
	 total_revenue,
RANK()  OVER (
     PARTITION BY category
	 ORDER BY total_revenue DESC
	 ) AS category_rank
	 from  product_sales
	 ORDER BY category, category_rank;
	 
SELECT * FROM capstone_products;
SELECT * FROM capstone_sales_staging;
	