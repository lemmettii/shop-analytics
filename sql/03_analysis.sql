-- 1.3. 10 самых дорогих товаров 
select name, price 
from shop.products p 
order by p.price desc 
limit 10

-- 1.4. кол-во покупателей по городам 
select city, count(city) as customers_count
from shop.customers c 
group by city 
order by customers_count desc 

-- 1.5. заказы по месяцам и статусам 
select count(order_id) as orders_count, date_trunc('month', order_date) as month, status
from shop.orders o 
group by month, status 
order by month, status 