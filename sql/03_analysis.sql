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