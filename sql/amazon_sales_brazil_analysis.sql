-- AMAZON SALES sql Analysis

-- Q1. find the total number of orders fulfilled by each seller state.

select sellers.seller_state, count(distinct order_items.order_id) as total_orders
from order_items join sellers using (seller_id)
group by sellers.seller_state order by total_orders desc;

-- Q2. for each product category, calculate the cumulative revenue generated as orders come in over time.

select products.product_category_name, orders.order_purchase_timestamp, order_items.price,
sum(order_items.price) over (partition by products.product_category_name order by orders.order_purchase_timestamp) as cumulative_revenue
from order_items join products using (product_id) 
join orders using (order_id)
order by products.product_category_name, orders.order_purchase_timestamp;

-- Q3. which payment method do customers use the most, and what is the average order value for each payment type?

select payment_type, count(distinct order_id) as total_orders_using_method,
sum(payment_value) / count(distinct order_id) as avg_order_value
from order_payments group by payment_type order by total_orders_using_method desc;

-- Q4. find the customer who has spent the most money across all their orders.

select customers.customer_unique_id, sum(op.payment_value) as total_spent
from customers join orders using(customer_id)
join order_payments using(order_id)
group by customers.customer_unique_id order by total_spent desc limit 1;

-- Q5. find the average review score for each product category.

select products.product_category_name, avg(order_reviews.review_score) as avg_review_score
from order_reviews join order_items using (order_id)
join products using(product_id)
group by products.product_category_name order by avg_review_score asc;

-- Q6. find the total number of orders placed by each customer, broken down by the state they live in.

select customers.customer_unique_id, customers.customer_state, count(orders.order_id) as total_orders
from customers join orders using(customer_id)
group by customers.customer_unique_id, customers.customer_state order by total_orders desc;

-- Q7. identify sellers who registered on the platform but have never fulfilled a single order.

select sellers.seller_id from sellers
left join order_items using(seller_id)
where order_items.order_id is null;

-- Q8. find the top 5 product categories by total revenue.

select products.product_category_name, sum(order_items.price) as total_revenue
from order_items join products using(product_id)
group by products.product_category_name order by total_revenue desc limit 5;

-- Q9. find the median delivery time (in days) between order placement and actual delivery.

with cte as (
    select datediff(order_delivered_customer_date, order_purchase_timestamp) as delivery_days,
    row_number() over (order by datediff(order_delivered_customer_date, order_purchase_timestamp)) as row_num,
    count(*) over () as total_rows
    from orders where order_delivered_customer_date is not null
)
select avg(delivery_days) as median_delivery_days from cte
where row_num in (floor((total_rows + 1) / 2), ceil((total_rows + 1) / 2));

-- Q10. find all products that have never been ordered.

select products.product_id, products.product_category_name
from products left join order_items using(product_id)
where order_items.order_id is null;

-- Q11. find sellers who have fulfilled more orders than the average seller on the platform.

with cte as (
    select seller_id, count(distinct order_id) as order_count
    from order_items group by seller_id
)
select seller_id, order_count from cte
where order_count > (select avg(order_count) from cte)
order by order_count desc;

-- Q12. find which brazilian states have the highest average customer review score for orders delivered there.

select customers.customer_state, avg(order_reviews.review_score) as avg_review_score
from customers join orders using(customer_id)
join order_reviews using(order_id)
where orders.order_status = 'delivered'
group by customers.customer_state order by avg_review_score desc;

-- Q13. identify customers who have placed orders but never left a review.

select distinct customers.customer_unique_id ,  customers.customer_city, count(orders.order_id) as total_order
from customers
join orders using(customer_id)
left join order_reviews using(order_id)
where order_reviews.review_id is null
group by 1,2;

-- Q14. find the month with the highest number of orders placed across the entire platform.
  
select date_format(order_purchase_timestamp,"%M") months, count(order_id) orders
from orders
group by 1
order by orders desc
limit 1;
