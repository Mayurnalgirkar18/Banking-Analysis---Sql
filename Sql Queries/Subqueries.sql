### Topic 5: Subqueries (20 Questions)

-- 1. Find customers whose credit score is greater than the average credit score.
select customer_id, credit_score
from customers 
where credit_score > (
select avg(credit_score)
from customers
);

-- 2. Find accounts whose balance is greater than the average account balance.
select customer_id, balance_usd
from accounts 
where balance_usd > (
select avg(balance_usd)
from accounts
);

-- 3. Find the second-highest account balance using a subquery.
select  max(balance_usd) 
from accounts 
where balance_usd <(
select max(balance_usd)
from accounts
);

--4. Find customers whose credit score is higher than the credit score of Kevin Young.
select concat(first_name, ' ', last_name) as name,
       credit_score
from customers
where credit_score > (
    select max(credit_score)
    from customers
    where concat(first_name, ' ', last_name) = 'Kevin Young'
);


-- 5. Find loans whose amount is greater than the average loan amount.
select loan_id, loan_amount 
from loans 
where loan_amount > (
select avg(loan_amount)
from loans
);

-- 6. Find customers who have at least one account with a balance exceeding $100,000.
select customer_id
from customers c
where exists (
select 1
from accounts a
where a.customer_id = c.customer_id
and a.balance_usd > 100000
);

-- 7. Find customers who have never taken a loan.
--1.
select c.customer_id from customers c
left join loans l
on c.customer_id = l.customer_id
where l.loan_id is null;
--2.
select c.customer_id
from customers c
where not exists (
    select 1
    from loans l
    where l.customer_id = c.customer_id
);

-- 8. Find accounts belonging to customers whose credit score is above 700.
SELECT c.customer_id, c.credit_score, a.account_id
from customers c
join accounts a
on c.customer_id = a.customer_id
where c.credit_score > 700;
-- and 
select account_id, customer_id
from accounts
where customer_id in (
    select customer_id
    from customers
    where credit_score > 700
);

-- 9. Find customers whose total loan amount is greater than the average total loan amount per customer.
select customer_id, sum(loan_amount) as total_loan
from loans
group by customer_id
having sum(loan_amount) > (
    select avg(total_loan)
    from (
        select customer_id, sum(loan_amount) as total_loan
        from loans
        group by customer_id
    ) as t
);


-- 10. Find the customer with the highest total account balance.
select customer_id, sum(balance_usd) as total_balance
from accounts
group by customer_id
having sum(balance_usd) = (
select max(total_balance)
    from (
        select customer_id, sum(balance_usd) as total_balance
        from accounts
        group by customer_id
    ) as t
);

-- 11. Find customers who have more accounts than the average number of accounts per customer.
select customer_id, count(*) as total_count
from accounts
group by customer_id
having count(*) > (
select avg(total_count) 
from (
select customer_id, count(*) as total_count
from accounts
group by customer_id
) as t
);


-- 12. Find loans with interest rates higher than the average interest rate of loans started in the same year.
select extract(year from start_date) as year, 
loan_id, interest_rate
from loans
where interest_rate > (
select avg(interest_rate)
from loans
);

-- 13. Find accounts whose balances are greater than the balance of every Checking account.
select account_id, balance_usd
from accounts
where balance_usd > all(
select balance_usd
from accounts
where account_type = 'Checking'
);

--14. Find customers who have taken loans greater than the average loan amount of all loans.
select customer_id, loan_amount
from loans
where loan_amount > (
select avg(loan_amount)
from loans
);

-- 15. Find customers who have both accounts and loans using subqueries.
select customer_id
from customers 
where customer_id in (
select customer_id 
from loans
)
and customer_id in(
select customer_id
from accounts
);


-- 16. Find customers whose total account balance exceeds the average total account balance per customer.
select customer_id, sum(balance_usd) as total_balance
from accounts
group by customer_id
having sum(balance_usd) > (
select avg(total_balance)
from (
select customer_id, sum(balance_usd) as total_balance
from accounts
group by customer_id
) as customer_balance
);

-- 17. Find customers whose credit scores are among the top 10% of all customers.
select customer_id, credit_score
from customers
where credit_score >= (
    select percentile_cont(0.90) within group (order by credit_score)
    from customers
);


-- 18. Find account types whose total balance is greater than the average total balance across account types.
select account_type, sum(balance_usd) as total_balance
from accounts
group by account_type
having sum(balance_usd)> (
select avg(total_balance)
from (
select account_type, 
sum(balance_usd) as total_balance
from accounts
group by account_type
) as a
);
