-- 2.3. покупатели без заказов 
select c.customer_id, city, c.signup_date 
from shop.customers c
left join shop.orders o on c.customer_id=o.customer_id
where o.order_id is null ;

-- заказы есть, но ни один не оплачен 
select c.customer_id, city, c.signup_date 
from shop.customers c
left join shop.orders o on c.customer_id=o.customer_id
group by c.customer_id
having count (*) filter(where status = 'paid')=0 ;

-- 2.4. заказы без товаров
select count(o.order_id) filter(where oi.order_id is null) as empty_orders, count(*) as all_orders, 
round(100*count(o.order_id) filter(where oi.order_id is null)/count(*), 1),
count(o.order_id) filter (where status='paid' and oi.order_id is null)
from shop.orders o 
left join (select distinct order_id from shop.order_items) oi on o.order_id=oi.order_id;

-- 2.5. заказы раньше регистрации 
select count (*) filter(where o.order_date<c.signup_date )
from shop.orders o 
join shop.customers c on o.customer_id=c.customer_id;