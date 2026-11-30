### Topic 1: Banking Analytics – SQL Practice Questions

1. Find the total number of customers.
select count(*) as total_customers
from customers

2. Find the total number of bank accounts.
select count(*) as total_bank_accouts
from accounts;

3. Find the total number of loans issued.
select count(*) as total_loans
from loans;

4. Find the total number of credit cards issued.
select count(*) as total_Credit_cards
from cards;

5. Calculate the total account balance across all customers.
select sum(balance_usd) as total_balance
from accounts;

6. Calculate the total loan amount issued by the bank.
select sum(loan_amount) as total_loan_amount
from loans;

7. Find the average account balance.
select avg(balance_usd) as avg_balance
from accounts;

8. Find the average loan amount.
select avg(loan_amount) as avg_loan_amount
from loans;

9. Find the highest and lowest account balance.
select max(balance_usd) as highest_balance,
min(balance_usd)as lowest_balance
from accounts;

10. Find the average credit score of all customers.
select round(avg(credit_score),2) as avg_credit_score
from customers;

11. Find customers who have more than one bank account.
select customer_id,count(*) as total_acount
from accounts
group by customer_id
having count(*) > 1;

12. Find the top 10 cities with the highest number of customers.
select city,count(*) as total_customers
from customers
group by city
order by total_customers desc
limit 10;

13. Find customers whose credit score is greater than the overall average credit score.
select customer_id,credit_score 
from customers
where credit_score > (
select avg(credit_score)
from customers
);

14. Find customers who have more than 5 bank account.
select customer_id,count(*) as total_acount
from accounts
group by customer_id
having count(*) > 5;


15. Calculate the total account balance for each account type.
select account_type, sum(balance_usd) as total_balance
from accounts 
group by account_type
order by total_balance desc;

16. Find the top 10 customers based on their total loan amount.
select customer_id, sum(loan_amount) as total_loan_amount
from loans
group by customer_id
order by total_loan_amount desc
limit 10;

17. Calculate the number of loans issued for each account type.
select account_type, count(*) as total_loans
from accounts a
join loans l
on a.customer_id = l.customer_id
group by account_type;


18. Calculate the banks Loan-to-Deposit Ratio (LDR).
with loan_cte as (
    select sum(loan_amount) as total_loans
    from loans
),

deposit_cte as (
    select sum(balance_usd) as total_deposits
    from accounts
)

select
    total_loans,
    total_deposits,
    round(
        total_loans * 100.0 / nullif(total_deposits, 0),
        2
    ) as loan_to_deposit_ratio
from loan_cte
cross join deposit_cte;

19. Identify customers whose total account balance is greater than their total loan amount. 
Display customer name, credit score, total account balance, total loan amount and financial position.
with account_cte as (
    select
        customer_id,
        sum(balance_usd) as total_balance
    from accounts
    group by customer_id
),

loan_cte as (
    select
        customer_id,
        sum(loan_amount) as total_loan_amount
    from loans
    group by customer_id
)

select
    concat(c.first_name, ' ', c.last_name) as customer_name,
    c.credit_score,
    a.total_balance,
    l.total_loan_amount,
    case
        when a.total_balance > l.total_loan_amount
            then 'Healthy Financial Position'
        else 'Other Financial Position'
    end as financial_position
from customers c
join account_cte a
    on c.customer_id = a.customer_id
join loan_cte l
    on c.customer_id = l.customer_id
where a.total_balance > l.total_loan_amount
order by a.total_balance desc;


20. Calculate the percentage of customers who have both bank accounts and loans.
with customer_cte as (
    select count(*) as total_customers
    from customers
),

account_loan_cte as (
    select count(*) as customers_with_both
    from customers c
    where exists (
        select 1
        from accounts a
        where a.customer_id = c.customer_id
    )
    and exists (
        select 1
        from loans l
        where l.customer_id = c.customer_id
    )
)

select
    total_customers,
    customers_with_both,
    round(
        customers_with_both * 100.0 /
        nullif(total_customers, 0), 2
    ) as percentage
from customer_cte
cross join account_loan_cte;
