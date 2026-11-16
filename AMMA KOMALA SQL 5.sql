CREATE TABLE analycal_sales(
  transaction_id INT primary key,
  product_category VARCHAR(30),
  unit_sold  INT ,
  total_revenue DECIMAL(8,2)
  
);

TRUNCATE TABLE analycal_sales;

INSERT INTO analycal_sales VALUES
(1,'Electronics',2,1199.98),
(2,'Apparel',5,125.00),
(3,'Electronics',1,45.00),
(4,'Home Goods ',3,270.00),
(5,'Apparel',1,45.00),
(6,'Electronics',4,2400.00);

--1) Calculating Global Sales metrics using aggregate functions
select sum(total_revenue)as gross_revenue,
 avg (total_revenue)as average_order_valyue,
 COUNT(*) AStotal_transactions,
 min(total_revenue) as cheapest_sale,
 max(total_revenue)as expensive_sale 
 from analycal_sales;
 
--2) counting distinct categories using count 
select count(distinct product_category) as unique_categories
from analycal_sales;
 
 --3) segment revenue using GROUP BY 
 SELECT 
 product_category,
 SUM(total_revenue)AS category_revenue,
   SUM (unit_sold) AS total_units
  FROM 
    analycal_sales
GROUP BY 
   product_category;
 --4) ranking categories by revenue 
 SELECT 
  product_category,
  SUM(total_revenue) as highest_revenue 
  FROM analycal_sales
   GROUP BY product_category
   ORDER BY highest_revenue ASC;
  --5) Filtering INDIVIDUAL RECORDS ISING WHERE 
  SELECT* 
  FROM analycal_sales
  WHERE  unit_sold> 1;

  --6) Filtering aggregated  results using HAVING 
  SELECT product_category,
  sum(total_revenue)as gross_revenue
  from analycal_sales
  GROUP BY product_category
  HAVING SUM (total_revenue)<300
  ORDER BY gross_revenue DESC;

  --7)combing  WHERE , GROUP BY, and HAVING
  SELECT 
  product_category,
  SUM(total_revenue)AS filtered_category_revenue
  FROM
  analycal_sales
  WHERE
   unit_sold>1
   GROUP BY 
   product_category
   HAVING 
   SUM(total_revenue)>250;

   --8) SQL  Logical Execution  order 
   SELECT 
    product_category,
	SUM (total_revenue)AS filtered_category_revenue
	FROM 
	analycal_sales
	WHERE 
	unit_sold>1
	GROUP BY 
	product_category
	HAVING 
	SUM (total_revenue)>250
	ORDER BY filtered_category_revenue DESC
	LIMIT 2;
	----Correcting an aggregation error 
	SELECT 
	 product_category,
	 SUM(total_revenue)as category_revenue
	 FROM analycal_sales
	 GROUP BY product_category;