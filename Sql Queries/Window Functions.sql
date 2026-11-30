### Topic 7: Window Functions (20 Questions)

-- 1. Rank all customers based on their credit scores using RANK().
select customer_id, 
credit_score ,
rank() over(order by credit_score desc)
from customers;

-- 2. Find the top three highest-credit-score customers in each city using DENSE_RANK().
with cte as (
select customer_id, 
city,
credit_score,
dense_rank() over(partition by city
order by credit_score desc) as rnk
from customers)

select * from cte
where rnk <= 3;


-- 3. Assign a unique row number to all accounts ordered by balance.
select
account_id,
customer_id,
balance_usd,
row_number() over(order by balance_usd desc) as row_num
from accounts;

-- 4. Rank accounts based on their balances within each account type.
select customer_id,account_id,
account_type,balance_usd, 
rank() over(partition by account_type
order by balance_usd desc) as rank
from accounts;

-- 5. Find the highest-balance account in each account type.
with ranked_accounts as (
    select
        account_id,
        customer_id,
        account_type,
        balance_usd,
        row_number() over(
            partition by account_type
            order by balance_usd desc
        ) as rnk
    from accounts
)
select *
from ranked_accounts
where rnk = 1;


-- 6. Find the second-highest balance account in each account type.
with ccte as (
select customer_id,
account_id, balance_usd,
account_type,
dense_rank() over(partition by account_type
order by balance_usd desc) as rank
from accounts
)

select * from ccte
where rank = 2;

-- 7. Calculate the cumulative account balance ordered by account opening date.
select customer_id, 
account_id,
open_date, 
balance_usd,
sum(balance_usd) over(order by open_date) as cummulative_balance
from accounts;

-- 8. Calculate the running total of loan amounts ordered by start date.
select customer_id,
loan_id, loan_amount,
sum(loan_amount) over(order by start_date) as runnung_amt
from loans


-- 9. Display each loan alongside the average loan amount for its starting year.
select
    loan_id,
    customer_id,
    start_date,
    extract(year from start_date) as loan_year,
    loan_amount,
    round(
        avg(loan_amount) over(
            partition by extract(year from start_date)
        ), 2
    ) as yearly_avg_loan
from loans;

-- 10. Calculate each customer's total account balance using SUM() OVER(PARTITION BY).
select customer_id, balance_usd,
sum(balance_usd) over(partition by customer_id
) as total_balance
from accounts;

-- 11. Display every customer alongside the average credit score of their registration year.
 select customer_id,
 credit_score,
 extract(year from created_at),
 avg(credit_score) over(partition by extract(year from created_at)
 )as yearly_avg
 from customers;

-- 12. Find customers whose credit score is higher than the average credit score of their city.
select customer_id, city, credit_score
from customers c1
where credit_score > (
select avg(credit_score)
from customers c2
where c1.city = c2.city
);

-- 13. Use LAG() to compare the number of customers registered in each year with the previous year.
with yearly_customers as (
    select
        extract(year from created_at) as registration_year,
        count(*) as total_customers
    from customers
    group by extract(year from created_at)
)
select
    registration_year,
    total_customers,
    lag(total_customers) over(
        order by registration_year
    ) as previous_year_customers
from yearly_customers;


-- 14. Use LEAD() to display the next loan amount for each customer.
select customer_id,
loan_amount,
lead(loan_amount) over(partition by customer_id
order by start_date) as next_loan
from loans;

-- 15. Calculate the difference between each account balance and the previous account balance when ordered by opening date.
select customer_id,
balance_usd,
lag(balance_usd) over(order by open_date) as previous_balance,
balance_usd - lead(balance_usd) over(order by open_date) as Difference_balance
from accounts;


-- 16. Find the top two highest loan amounts for each starting year.
with cte as (
select loan_id, 
loan_amount, 
extract(year from start_date) as year,
dense_rank() over(partition by extract(year from start_date)
order by loan_amount desc) as rank
from loans
)
select * from cte
where rank <= 2;

-- 17. Calculate the percentage contribution of each account type to the overall account balance.
select account_type, 
sum(balance_usd) as total_balance,
round(sum(balance_usd) * 100.0/
sum(sum(balance_usd)) over(), 2) as percentage_contribution
from accounts
group by account_type;

-- 18. Rank cities based on their number of merchants using window functions. 
select distinct city,
count(*) as total_merchants,
dense_rank() over(order by count(*) desc) as rank
from merchants
group by city;

-- 19. Find customers whose credit scores are higher than the previous customer's credit score when ordered by registration date.
with cte as (
select customer_id, 
credit_score,
lag(credit_score) over(order by created_at) as previous_credit
from customers
)
select customer_id, credit_score
from cte
where credit_score > previous_credit;

-- 20. Create a customer ranking based on total account balance, with ties receiving the same rank.
with cte as(
select customer_id,
sum(balance_usd) as total_balance
from accounts
group by customer_id
)
select customer_id, 
total_balance,
rank() over(order by total_balance desc) as rank
from cte;