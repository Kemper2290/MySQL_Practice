

create table Products_1164 (
    product_id int,
    new_price int,
    change_date DATE
);

select *
from products_1164;

insert into Products_1164 (product_id,new_price,change_date)
Values
    (1, 20, '2019-08-14'),
    (2, 50, '2019-08-14'),
    (1, 30, '2019-08-15'),
    (1, 35, '2019-08-16'),
    (2, 65, '2019-08-17'),
    (3, 20, '2019-08-18');

select *
from products_1164;


/*
 Initially, all products have price 10.

Write a solution to find the prices of all products on the date 2019-08-16.

Return the result table in any order.

The result format is in the following example.
 */


with cte as (
select *,
row_number() over(partition by product_id order by
                    (case when change_date <= '2019-08-16' then change_date
                    else null
                    end) desc) as rnk,
count(*) over(partition by product_id ) as max_rnk,
case when change_date <= '2019-08-16' then change_date
    else null end as test_date

from products_1164

),
cte2 as (
select *,
case
    when rnk = 1 and change_date > '2019-08-16' then 10
    else new_price
    end as final_price

from cte

)
select product_id,final_price as price
#select *
from cte2
where rnk=1
;







