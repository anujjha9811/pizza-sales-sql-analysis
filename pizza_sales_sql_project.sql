-- BASIC QUESTION
  --  1 Retrieve the total number of orders placed.
select count(order_id)  as Total_orders from orders;
-- result is 21350



-- 2 Calculate the total revenue generated from pizza sales.
select 
round(sum(order_details.quantity * pizzas.price),2) as Total_rev_gen 
from order_details join pizzas
on order_details.pizza_id = pizzas.pizza_id;
-- Result  817860.05

-- 3 Identify the highest-priced pizza.
select pizza_types.name , pizzas.price
from pizza_types join pizzas
on pizza_types.pizza_type_id = pizzas.pizza_type_id
order by pizzas.price desc LIMIT 1;
-- Result = Name the greek pizzas
		--  Price = 35.95

-- 4Identify the most common pizza size ordered.
select pizzas.size, count(order_details.order_details_id) as pizza_size_orders
from pizzas join order_details
on pizzas.pizza_id = order_details.pizza_id
group by pizzas.size order by pizza_size_orders desc;

-- Result
-- M	15385
-- S	14137
-- XL	544
-- XXL	28 



-- 5 List the top 5 most ordered pizza types along with their quantities.
select pizza_types.name ,
sum(order_details.quantity )as total_quantity from pizza_types
join pizzas
on pizza_types.pizza_type_id = pizzas.pizza_type_id
join order_details
on order_details.pizza_id = pizzas.pizza_id
group by pizza_types.name order by total_quantity desc limit 5 ;

-- Result 
-- The Barbecue Chicken Pizza	2432
-- The Classic Deluxe Pizza	2453
-- The Hawaiian Pizza	2422
-- The Pepperoni Pizza	2418
-- The Thai Chicken Pizza	2371



-- INTERMEDIATE QUESTIONS

-- 1  Join the necessary tables to find the total quantity of each pizza category ordered.
select pizza_types.category ,
 sum(order_details.quantity) as quantity from pizza_types
 join pizzas
 on pizza_types.pizza_type_id = pizzas.pizza_type_id
 join order_details
 on order_details.pizza_id = pizzas.pizza_id
 group by pizza_types.category order by quantity desc  ;
 
 -- Result  Classic	14888
--          Supreme	11987
--          Veggie	11649
--          Chicken	11050
 
 -- 2 Determine the distribution of orders by hour of the day.
select hour	(order_time) , count(order_id)  as order_count from orders
group by hour(order_time) ;


--  Result
-- 11	1231
-- 12	2520
-- 13	2455
-- 14	1472
-- 15	1468
-- 16	1920
-- 17	2336
-- 18	2399
-- 19	2009
-- 20	1642
-- 21	1198
-- 22	663
-- 23	28
-- 10	8
-- 9	1



-- 3 Join relevant tables to find the category-wise distribution of pizzas.
select category, count(name) 
from pizza_types
group by category;

-- Result Chicken	6
-- Classic	8
-- Supreme	9
-- Veggie	9


-- 4 Group the orders by date andbatch10
-- calculate the average number of pizzas ordered per day.

select round(avg(quantity),0)  as avg_pizza_per_day from 
(select orders.order_date , sum(order_details.quantity) as quantity 
from orders join order_details
 on orders.order_id = order_details.order_id
 group by orders.order_date) as  piz_or_per_day;
 
 -- Result avg_pizza_per_day = 138
 
 
--  5 Determine the top 3 most ordered pizza types
--  based on revenue.

 select pizza_types. name , 
 sum(order_details.quantity * pizzas.price) as revenue 
 from pizza_types
 join pizzas
 on pizzas.pizza_type_id = pizza_types.pizza_type_id
 join order_details
 on order_details.pizza_id = pizzas.pizza_id
 group by pizza_types. name	order by revenue desc limit 3;
 
 -- Result The Thai Chicken Pizza	43434.25
--         The Barbecue Chicken Pizza	42768
--         The California Chicken Pizza	41409.5
 
 
 -- ADVANCE QUESTIONS 
 
 --  1Analyze the cumulative revenue generated over time.
 
select order_date,
sum(revenue) over( order by order_date ) as cum_revenue
from
(select orders.order_date , sum(order_details.quantity * pizzas. price) as revenue 
from order_details join pizzas
on order_details.pizza_id = pizzas.pizza_id
join orders 
on orders.order_id = order_details.order_id
group by orders.order_date ) as sale ;
 
 -- 2 Determine the top 3 most ordered pizza types based on revenue for each pizza category.
 select name , revenue from
 (select category ,name , revenue ,
 rank() over(partition  by category order by revenue desc) as rnk
 from 
 (select  pizza_types.category, pizza_types.name ,
 sum((order_details.quantity) * pizzas.price) as revenue 
 from pizza_types join pizzas 
 on pizza_types.pizza_type_id = pizzas.pizza_type_id
 join order_details 
 on order_details.pizza_id = pizzas.pizza_id
 group by pizza_types.category, pizza_types.name) as a )as b
 where rnK <= 3;
 
 
-- Result = 
-- The Thai Chicken Pizza	43434.25
-- The Barbecue Chicken Pizza	42768
-- The California Chicken Pizza	41409.5
-- The Classic Deluxe Pizza	38180.5
-- The Hawaiian Pizza	32273.25
-- The Pepperoni Pizza	30161.75
-- The Spicy Italian Pizza	34831.25
-- The Italian Supreme Pizza	33476.75
-- The Sicilian Pizza	30940.5
-- The Four Cheese Pizza	32265.70000000065
-- The Mexicana Pizza	26780.75
-- The Five Cheese Pizza	26066.5