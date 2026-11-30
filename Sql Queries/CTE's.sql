### Topic 6: CTEs (18 Questions)

-- 1. Create a CTE to calculate the average credit score and find customers above that average.
with cte as (
select avg(credit_score) as avg_credit_score
from customers
)
select customer_id, credit_score 
from customers
where credit_score > ( 
select avg_credit_score
from cte);

-- 2. Create a CTE to calculate the total balance for each customer.
with cte as (
select customer_id, sum(balance_usd)
from accounts
group by customer_id
)
select * from cte

-- 3. Find the top 10 customers based on their total account balance using a CTE.
with cte as (
select customer_id, sum(balance_usd) as total_balance
from accounts
group by customer_id
order by total_balance desc
limit 10
)
select * from cte;


-- 4. Create a CTE to calculate the total loan amount for each customer.
with cte as (
select customer_id, sum(loan_amount) as total_loan
from loans
group by customer_id
)
select * from cte;

-- 5. Find customers whose total loan amount exceeds $100,000 using a CTE.
with cte as (
select customer_id, sum(loan_amount) as total_loan
from loans
group by customer_id
having sum(loan_amount) > 100000
)
select * from cte;

-- 6. Create separate CTEs for account balances and loan amounts, then compare each customer's total balance against their total loans.
with balance as (
select customer_id, sum(balance_usd) as total_balance
from accounts
group by customer_id
),
loan as (
select customer_id, sum(loan_amount) as total_loan
from loans
group by customer_id
)
select 
b.customer_id, b.total_balance, l.total_loan
from balance b
join loan l
on b.customer_id = l.customer_id
where b.total_balance > l.total_loan;

-- 7. Find the average loan amount for each year using a CTE.
with cte as (
select extract(year from start_date) as year,
avg(loan_amount)
from loans
group by extract(year from start_date)
)

select * from cte;

-- 8. Find account types whose total balance exceeds the overall average account-type balance.
with cte as (
select account_type, sum(balance_usd) as total_balance
from accounts
group by account_type
)
select * from cte
where total_balance > (
select avg(total_balance)
from cte
);

-- 9. Find customers who have more than two accounts using a CTE.
with cte as (
select customer_id, count(*) as total_count
from accounts
group by customer_id
)
select * from cte
where total_count > 1

--10. Create a CTE to classify customers based on their credit scores and count each category.
with cte as (
select 
sum(case when credit_score < 400 then 1 else 0 end) as Low_score,
sum(case when credit_score between 400 and 600 then 1 else 0 end) as Mid_score,
sum(case when credit_score > 600 then 1 else 0 end) as High_score
from customers
)
select * from cte;

-- 11. Find the top three customers by total account balance in each city.
with cte as (
select c.city,c.customer_id, sum(a.balance_usd) as total_balance
from customers c
join accounts a
on c.customer_id = a.customer_id
group by c.city, c.customer_id
),
ranked as (
    select *,
        dense_rank() over (
            partition by city
            order by total_balance desc
        ) as rnk
    from cte
)
select *
from ranked
where rnk <= 3;

12. Create a CTE to calculate the number of accounts and cards associated with each customer.
with account_cte as (
    select
        customer_id,
        count(*) as total_accounts
    from accounts
    group by customer_id
),
card_cte as (
    select
        a.customer_id,
        count(c.card_id) as total_cards
    from accounts a
    join cards c
        on a.account_id = c.account_id
    group by a.customer_id
)
select
    a.customer_id,
    a.total_accounts,
    coalesce(c.total_cards, 0) as total_cards
from account_cte a
left join card_cte c
    on a.customer_id = c.customer_id;

-- 13. Find customers who have both a high credit score and a loan amount above the average loan amount.
with cust as (
select customer_id,credit_score
from customers
where credit_score > 600
),
loan as (
select customer_id, loan_amount
from loans
where loan_amount > (
select avg(loan_amount)
from loans)
)
select c.customer_id,
c.credit_score, l.loan_amount
from cust c
join loan l
on c.customer_id = l.customer_id;

-- 14. Find customers whose total account balance is greater than the average customer account balance.
with cet as (
select customer_id, sum(balance_usd) as total_balance
from accounts
group by customer_id
)
select * from cet
where total_balance > (
select avg(total_balance)
from cet
);

-- 15. Find the highest-interest loan in each starting year using a CTE.
with cte as (
select extract(year from start_date) as year,
max(interest_rate) as max_interest_rate
from loans
group by  extract(year from start_date) 
)
select * from cte
order by year;

-- 16. Find customers who own multiple account types using CTEs.
with cte as (
select customer_id, count(distinct account_type) as toal_account
from accounts 
group by customer_id
)
select * from cte
where toal_account > 1;

-- 17. Create multiple CTEs to calculate account count, total balance and total loan amount per customer.
with cte as (
select customer_id, count(*) as account_count
, sum(balance_usd) as total_balance
from accounts
group by customer_id
),
loan as (
select customer_id, sum(loan_amount) as total_loan_amt
from loans
group by customer_id
)
select c.customer_id,
c.account_count,
c.total_balance,
l.total_loan_amt
from cte c
join loan l
on c.customer_id = l.customer_id;

-- 18. Identify customers whose total loan amount is greater than their total account balance.
with account as (
select customer_id, sum(balance_usd) as total_balance
from accounts
group by customer_id
),
loan as (
select customer_id, sum(loan_amount) as total_loan_amt
from loans
group by customer_id
)
select a.customer_id, a.total_balance,
l.total_loan_amt
from account a
join loan l
on a.customer_id = l.customer_id
where l.total_loan_amt > a.total_balance;