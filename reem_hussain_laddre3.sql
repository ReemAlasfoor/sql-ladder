-- 62) which employee made which sale? join the `employees` table onto the `transactions` table by `employee_id`.
--  you only need to include the employee's first/last name from `employees`.

select e.firstname, e.lastname, t.*
from "employees" e
join "transactions" t
on e.id = t.employee_id

-- 63) what is the name of the employee who made the most in sales? find this answer by doing a join as in the previous problem.
--  your resulting query will be difficult for someone else to read.

select e.firstname , e.lastname , sum("unit_price" * "quantity" ) as total_price
from "employees" e
join "transactions" t
on e.id = t.employee_id
group by e.id
order by total_price desc
limit 1

-- 64) solve the previous problem by joining `employees` onto the `trans_by_employee` view.

select e.firstname , e.lastname , t.total_cost as total_sales
from "employees" e 
join "trans_by_employee" t
on e.id = t.employee_id
order by total_sales desc
limit 1

-- 65) next, the company will try to give bonuses based on performance. 
-- show all employees who've made more in sales than 1.5 times their salary.

select e.firstname, e.lastname, e.salary, t.total_cost as total_sales
from employees e
join trans_by_employee t 
on e.id = t.employee_id
where t.total_cost > 1.5 * e.salary

-- 66) do we have potentially erroneous rows?
--  find all transactions which occurred _before_ the employee was even hired! (make sure each transaction only occupies one row).

select distinct t.order_id, t.customer, t.orderdate , e.firstname, e.lastname, e.startdate
from "transactions" t
join "employees" e
on t.employee_id = e.id
where t.orderdate < e.startdate

-- 67) among all transactions that occurred from 2015 to 2019,
--  create a table that is the monthly revenue of our company versus the total trading volume of yum! in that month.
--  format the columns nicely. (hint: look at the views) that is, a sample row of your result might look like this:
-- ```
-- | year | month | company_revenue | yum_trade_volume |
-- |------|-------|-----------------|------------------|
-- | 2017 |    03 |        $100,000 |      125,000,000 |
-- ```
-- 
-- * _hint:_ you don't need any `where` statements here.
--  you can get the right answer simply by changing what kind of join you do!

select t.year, t.month,
    printf('$%,d', t.total_cost) as company_revenue,
    printf('%,d', y.tot_volume) as yum_trade_volume
from trans_by_month t
left join yum_by_month y 
on t.year = y.year and t.month = y.month
order by t.year, t.month