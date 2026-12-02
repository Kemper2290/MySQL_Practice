-- Write your own SQL object definition here, and it'll be included in your package.


select max(salesytd)
from sales;

Create table If Not Exists Person (Id int, Email varchar(255));
Truncate table Person;
insert into Person (id, email) values ('1', 'john@example.com');
insert into Person (id, email) values ('2', 'bob@example.com');
insert into Person (id, email) values ('3', 'john@example.com');


select *
from person;


select email
from person
group by email
having count(email)>1;

delete
from person
where email not in (select email from person
                    group by Email
                    having count(email)>1);


with cte as (
    select *,
           row_number() over (partition by email order by id) as rn
    from person
)
delete from person
where id in (select id from cte where rn > 1);


select *,
       row_number() over (partition by email order by id) as rn
from person
order by email asc;


select *
from person;



