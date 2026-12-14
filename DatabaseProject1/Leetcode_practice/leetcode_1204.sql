
create table queue_1204(
    person_id int,
    person_name Varchar(50),
    weight int,
    turn int
);

select *
from queue_1204;

insert into  queue_1204(person_id,person_name,weight,turn)
values
(5, 'Alice', 250, 1),
(4, 'Bob', 175, 5),
(3, 'Alex', 350, 2),
(6, 'John Cena', 400, 3),
(1, 'Winston', 500, 6),
(2, 'Marie', 200, 4);


select *
from queue_1204;



/*
 There is a queue of people waiting to board a bus. However, the bus has a weight limit of 1000 kilograms, so there may be some people who cannot board.

Write a solution to find the person_name of the last person that can fit on the bus without exceeding the weight limit. The test cases are generated such that the first person does not exceed the weight limit.

Note that only one person can board the bus at any given turn.

The result format is in the following example.


 */


with cte as(
    select *,
           sum(weight) over(order by turn asc) as total_weight,
           row_number() over (order by turn asc) as rnk
    from queue_1204
)
#select *
select person_name
from cte
where total_weight <= 1000
order by total_weight desc limit 1
;








