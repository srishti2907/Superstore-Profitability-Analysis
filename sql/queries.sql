-- Q1: Highest-value lines
SELECT row_id, ROUND(sales,2) AS sales, ROUND(profit,2) AS profit FROM order_items ORDER BY sales DESC LIMIT 10;

-- Q2: High-discount losses
SELECT row_id, discount, ROUND(profit,2) AS profit FROM order_items WHERE discount >= .3 AND profit < 0 ORDER BY profit LIMIT 10;

-- Q3: Selected categories or regions
SELECT p.category,o.region,COUNT(*) AS lines FROM order_items i JOIN products p USING(product_key) JOIN orders o USING(order_id) WHERE p.category IN ('Furniture','Technology') OR o.region='Central' GROUP BY p.category,o.region ORDER BY lines DESC;

-- Q4: Mid-range discounts
SELECT discount, COUNT(*) AS lines, ROUND(AVG(profit),2) AS avg_profit FROM order_items WHERE discount BETWEEN .2 AND .5 GROUP BY discount ORDER BY discount;

-- Q5: Chair product search
SELECT p.sub_category, COUNT(*) AS lines, ROUND(SUM(i.profit),2) AS profit FROM order_items i JOIN products p USING(product_key) WHERE p.product_name LIKE '%chair%' GROUP BY p.sub_category ORDER BY lines DESC;

-- Q6: Missing-value check
SELECT COUNT(*) AS lines, SUM(CASE WHEN profit IS NULL THEN 1 ELSE 0 END) AS null_profit, SUM(COALESCE(profit,0)) AS checked_profit FROM order_items;

-- Q7: Profit status
SELECT CASE WHEN profit<0 THEN 'Loss' WHEN profit=0 THEN 'Break-even' ELSE 'Profit' END AS status, COUNT(*) AS lines, ROUND(SUM(profit),2) AS total_profit FROM order_items GROUP BY status ORDER BY lines DESC;

-- Q8: Overall financial performance
SELECT COUNT(*) AS lines, ROUND(SUM(sales),2) AS sales, ROUND(SUM(profit),2) AS profit, ROUND(AVG(profit),2) AS avg_profit, ROUND(MIN(profit),2) AS min_profit, ROUND(MAX(profit),2) AS max_profit FROM order_items;

-- Q9: Profitability by category
SELECT p.category, COUNT(*) AS lines, ROUND(SUM(i.sales),2) AS sales, ROUND(SUM(i.profit),2) AS profit, ROUND(100*SUM(i.profit)/SUM(i.sales),2) AS margin_pct FROM order_items i JOIN products p USING(product_key) GROUP BY p.category ORDER BY profit DESC;

-- Q10: Positive-profit subcategories
SELECT p.sub_category, ROUND(SUM(i.profit),2) AS profit FROM order_items i JOIN products p USING(product_key) GROUP BY p.sub_category HAVING SUM(i.profit)>0 ORDER BY profit DESC;

-- Q11: Customer segment performance
SELECT c.segment, COUNT(DISTINCT c.customer_id) AS customers, COUNT(i.row_id) AS lines, ROUND(SUM(i.profit),2) AS profit FROM customers c INNER JOIN orders o USING(customer_id) INNER JOIN order_items i USING(order_id) GROUP BY c.segment ORDER BY profit DESC;

-- Q12: Customer order coverage
SELECT c.segment, COUNT(DISTINCT c.customer_id) AS customers, COUNT(DISTINCT o.order_id) AS orders, COUNT(DISTINCT CASE WHEN o.order_id IS NULL THEN c.customer_id END) AS customers_without_orders FROM customers c LEFT JOIN orders o USING(customer_id) GROUP BY c.segment;

-- Q13: Monthly performance
SELECT strftime('%Y-%m',o.order_date) AS month, ROUND(SUM(i.sales),2) AS sales, ROUND(SUM(i.profit),2) AS profit FROM orders o JOIN order_items i USING(order_id) GROUP BY month ORDER BY month;

-- Q14: Discount and category profitability
SELECT p.category, CASE WHEN i.discount=0 THEN 'None' WHEN i.discount<=.2 THEN 'Low (0–20%]' ELSE 'High (>20%)' END AS discount_band, COUNT(*) AS lines, ROUND(AVG(i.profit),2) AS avg_profit, ROUND(SUM(i.profit),2) AS profit FROM order_items i JOIN products p USING(product_key) GROUP BY p.category,discount_band ORDER BY p.category,discount_band;

-- Q15: SQL-to-Python regional margin
SELECT o.region, ROUND(SUM(i.profit),2) AS profit, ROUND(100*SUM(i.profit)/SUM(i.sales),2) AS margin_pct FROM orders o JOIN order_items i USING(order_id) GROUP BY o.region ORDER BY margin_pct DESC;


-- Q16: Product category and subcategory combinations
SELECT DISTINCT category, sub_category FROM products ORDER BY category, sub_category;

-- Q17: Revenue per unit and margin on large lines
SELECT row_id, quantity, ROUND(sales / NULLIF(quantity,0),2) AS revenue_per_unit, ROUND(100*profit / NULLIF(sales,0),2) AS profit_margin_pct FROM order_items ORDER BY sales DESC LIMIT 10;
