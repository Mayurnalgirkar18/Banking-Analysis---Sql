### Topic 2: Aggregate Functions & GROUP BY (20 Questions)

--1. Find the total number of customers in each city.
select city, count(*) as total_customers
from customers 
group by city;

-- 2. Calculate the average credit score for all customers.
select customer_id, avg(credit_score) 
from customers
group by customer_id;

-- 3. Find the minimum and maximum credit score in the customer database.
select min(credit_score), max(credit_score)
from customers;

-- 4. Calculate the total account balance for each account type.
select account_type ,sum(balance_usd)
from accounts 
group by account_type;

-- 5. Find the average account balance for each account type.
select account_type, avg(balance_usd)
from accounts
group by account_type;

-- 6. Display account types having more than 100 accounts.
select account_type, count(*) as total_accounts
from accounts
group by account_type
having count(*) > 100;


-- 7. Find the total loan amount issued for each customer.
select customer_id, sum(loan_amount)
from loans
group by customer_id;

-- 8. Calculate the average interest rate for all loans.
select loan_id, avg(interest_rate)
from loans
group by loan_id;


-- 9. Find loan records grouped by their starting year, displaying total loans and total loan amounts.
select extract(year from start_date), count(*) as total_loans, sum(loan_amount) as total_loan_amount
from loans
group by extract(year from start_date);

-- 10. Find customers who have more than one account.
select customer_id, count(*)
from accounts
group by customer_id
having count(*) > 1;


-- 11. Find the top 10 cities with the highest number of customers.
select city, count(*) as highest_customers
from customers
group by city
order by highest_customers desc
limit 10;

-- 12. Calculate the total loan amount and average loan amount for each year.
select extract(year from start_date), sum(loan_amount) as total_loan_amt, avg(loan_amount) as avg_loan_amt
from loans
group by start_date;

-- 13. Find account types whose average balance exceeds the overall average balance.
select account_type, avg(balance_usd)
from accounts
group by account_type
having avg(balance_usd) > (
select avg(balance_usd)
from accounts
);

select * from cards
-- 14. Calculate the total number of Debit and Credit cards.
select
    count(case when card_type = 'Debit' then 1 end) as debit_cards,
    count(case when card_type = 'Credit' then 1 end) as credit_cards
from cards;

-- 15. Find the number of cards associated with each account.
select
    account_id,
    count(*) as total_cards
from cards
group by account_id
order by account_id;

-- 16. Find customers whose total loan amount exceeds $100,000.
select customer_id, sum(loan_amount) as total_loan_amount
from loans
group by customer_id
having sum(loan_amount) > 100000;

-- 17. Calculate the average credit score for customers registered in each year.
select extract(year from created_at), avg(credit_score)
from customers
group by created_at;

-- 18. Find merchants grouped by city and display the merchant count in each city
select  city, count(*) as merchant_count
from merchants
group by city
order by merchant_count desc; 

-- 19. Find the account type with the highest total balance.
select account_type, max(balance_usd) as highest_total_balance
from accounts
group by account_type
order by highest_total_balance desc
limit 1;

-- 20. Find years in which the number of new customers exceeded the average yearly customer registrations.
with yearly_customers as (
    select
        extract(year from created_at) as registration_year,
        count(*) as total_customers
    from customers
    group by extract(year from created_at)
)
select
    registration_year,
    total_customers
from yearly_customers
where total_customers > (
    select avg(total_customers)
    from yearly_customers
)
order by registration_year;