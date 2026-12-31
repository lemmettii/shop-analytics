-- 1.3. 10 самых дорогих товаров 
select name, category, price 
from shop.products p 
where p.category like 'Книги'
order by p.price desc, p.product_id
limit 10;

-- 1.4. кол-во покупателей по городам 
select city, count(city) as customers_count
from shop.customers c 
group by city 
having count(city) > 100
order by customers_count desc ;

-- 1.5. заказы по месяцам и статусам 
select date_trunc('month', order_date) as month, count(*) filter(where status = 'cancelled')::numeric / count(*) as cancelled_share
from shop.orders o 
group by month
order by month; 

-- 2.1. выручка по категориям
select sum(qty*oi.price) as revenue, sum(qty) as qty, category, count(distinct(o.order_id)) as orders_count
from shop.order_items oi 
join shop.orders o on oi.order_id=o.order_id
join shop.products p on oi.product_id=p.product_id
where status='paid'
group by category
order by revenue desc;

 -- 2.2. топ 10 покупателей 
 with customer_revenue as(
select c.customer_id, sum(qty*oi.price) as revenue, city
from shop.customers c 
join shop.orders o on c.customer_id=o.customer_id
join shop.order_items oi on o.order_id=oi.order_id
where status ='paid'
group by c.customer_id, city
)
select customer_id, revenue, city, round(100*revenue/sum(revenue) over(), 2) as revenue_share
from customer_revenue 
order by revenue_share desc, customer_id
limit 10 ;