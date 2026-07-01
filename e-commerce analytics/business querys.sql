 USE ai_ecommerce_analytics;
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

#calculate the late delivery percentage

select 100*sum( 
case
	when delivered_date > estimated_delivery_date
		then 1
	else 0
    end)/count(*) as latedelper from orders where delivered_date is not null;
    
#Compare customer ratings for late and on-time deliveries

select case
			when o.delivered_date > o.estimated_delivery_date 
				then 'late delivery'
			else 'on-time delivery'
            end as delivery_status,
	ROUND(AVG(r.review_score), 2) AS average_review_score,
    COUNT(*) AS total_reviews
FROM orders o
JOIN reviews r
    ON o.order_id = r.order_id
WHERE o.delivered_date IS NOT NULL
GROUP BY delivery_status;


#Find sellers with delivery problems
SELECT
    s.seller_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(
        100 * AVG(
            CASE
                WHEN o.delivered_date > o.estimated_delivery_date THEN 1
                ELSE 0
            END
        ),
        2
    ) AS late_delivery_rate
FROM sellers s
JOIN order_items oi
    ON s.seller_id = oi.seller_id
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.delivered_date IS NOT NULL
GROUP BY s.seller_id, s.seller_name
ORDER BY late_delivery_rate DESC;

#Find common customer complaints
SELECT
    complaint_category,
    COUNT(*) AS complaint_count
FROM review_ai_analysis
WHERE sentiment_label = 'Negative'
GROUP BY complaint_category
ORDER BY complaint_count DESC;