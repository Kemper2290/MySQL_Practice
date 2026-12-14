
create table accounts_1907(
account_id int,
income int
);

#drop table accounts_1907;


select *
from accounts_1907;

insert into accounts_1907 ( account_id,income)
values
    (3, 108939),
    (2, 12747),
    (8, 87709),
    (6, 91796);

select *
from accounts_1907


/*
 Write a solution to calculate the number of bank accounts for each salary category. The salary categories are:

"Low Salary": All the salaries strictly less than $20000.
"Average Salary": All the salaries in the inclusive range [$20000, $50000].
"High Salary": All the salaries strictly greater than $50000.
The result table must contain all three categories. If there are no accounts in a category, return 0.

Return the result table in any order.

The result format is in the following example.
 */

/*
 Example 1:

Input:
Accounts table:
+------------+--------+
| account_id | income |
+------------+--------+
| 3          | 108939 |
| 2          | 12747  |
| 8          | 87709  |
| 6          | 91796  |
+------------+--------+
Output:
+----------------+----------------+
| category       | accounts_count |
+----------------+----------------+
| Low Salary     | 1              |
| Average Salary | 0              |
| High Salary    | 3              |
+----------------+----------------+
 */

select *
from accounts_1907;

select *,
case
    when income < 20000 then 'Low Salary'
    when (income >= 20000 and income <= 50000) then 'Average Salary'
    when income > 50000 then 'High Salary'
    end as catagory
from accounts_1907;


select
    #'Low Salary' as Category,
    #account_id,
    'count' as accounts_count,
    sum(case when income < 20000 then 1 else 0 end)                      as Low_Salary,
    sum(case when income >= 20000 and income <= 50000 then 1 else 0 end) as Average_Salary,
    sum(case when income > 50000 then 1 else 0 end)                      as High_Salary
from accounts_1907
group by account_id;


with cte as (select
                 #'Low Salary' as Category,
                 #account_id,
                 sum(case when income < 20000 then 1 else 0 end)                      as Low_Salary,
                 sum(case when income >= 20000 and income <= 50000 then 1 else 0 end) as Average_Salary,
                 sum(case when income > 50000 then 1 else 0 end)                      as High_Salary
             from accounts_1907
#group by account_id
)
select 'Low Salary' as category,low_salary as accounts_count
from cte

union all
select 'Average Salary' as category, Average_salary as accounts_count
from cte
union all
select 'High Salary' as category, High_Salary as accounts_count
from cte


;


select 'Low Salary' as category, sum(case when income < 20000 then 1 else 0 end) as account_count
from accounts_1907

union all

select 'Average Salary' as category, sum(case when income >= 20000 and income <= 50000 then 1 else 0 end) as account_count
from accounts_1907

union all

select 'High Salary' as category, sum(case when income > 50000 then 1 else 0 end ) as account_count
from accounts_1907
;




