USE ai_ecommerce_analytics;
-- ========== understanding each tables =============
select * from customers limit 10;
select * from products limit 10;
select * from orders limit 10;
select * from order_items limit 10;
select * from reviews limit 10;

#total number of orders
select count(*) as tot_orders from orders; #op 600 orders in tot

#total no of customers
select count(*) as tot_customer from customers; #op 200

#order by status in decending:
select order_status, count(*) as tot_order from orders 
group by order_status order by tot_order desc;

#total sales revenue
select * from order_items limit 10;
select sum((quantity*unit_price)+freight_value-discount_value)
as tot_revenue from order_items;

# revenue by category
select p.category, sum((oi.quantity*oi.unit_price)+oi.freight_value-oi.discount_value)
as tot_revenue from order_items oi join products p 
on oi.product_id=p.product_id  group by p.category
order by tot_revenue desc;

#top selling products:
 select p.product_name, sum(oi.quantity) as unit_sold 
 from order_items oi join products p on oi.product_id=p.product_id
 group by p.product_name order by unit_sold desc; 
 
 -- ========== business problems ==========
# find late deliveries
select order_code,order_date,estimated_delivery_date,delivered_date
, datediff(delivered_date,estimated_delivery_date) as delay_del
from orders where delivered_date > estimated_delivery_date
order by delay_del desc;

# compare customer rating for late or on time delivery
SELECT
    CASE
        WHEN o.delivered_date > o.estimated_delivery_date
            THEN 'Late Delivery'
        ELSE 'On-Time Delivery'
    END AS delivery_status,
    ROUND(AVG(r.review_score), 2) AS average_review_score,
    COUNT(*) AS total_reviews
FROM orders o
JOIN reviews r
    ON o.order_id = r.order_id
WHERE o.delivered_date IS NOT NULL
GROUP BY delivery_status;







