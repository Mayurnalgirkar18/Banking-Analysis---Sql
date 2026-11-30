### Topic 8: EXISTS, NOT EXISTS, ANY & ALL (20 Questions)

-- 1. Find customers who have at least one account using EXISTS.
select customer_id, first_name, last_name
from customers c
where exists(
select 1
from accounts a
where c.customer_id = a.customer_id
);

-- 2. Find customers who don't have any accounts using NOT EXISTS.
select customer_id, first_name, last_name
from customers c
where not exists(
select 1
from accounts a
where c.customer_id = a.customer_id
);

-- 3. Find customers who have at least one loan using EXISTS.
select customer_id, first_name, last_name
from customers c
where exists(
select 1
from loans l
where c.customer_id = l.customer_id
);

-- 4. Find customers who have neither accounts nor loans.
select customer_id, first_name, last_name
from customers c
where not exists(
select 1 
from accounts a
where c.customer_id = a.customer_id
)
and not exists (
select 1
from loans l
where c.customer_id = l.customer_id
);

-- 5. Find accounts that have at least one associated card.
select customer_id, 
account_id
from accounts a
where exists (
select 1
from cards c
where a.account_id= c.account_id
);

-- 6. Find accounts that don't have any associated cards.
select customer_id, 
account_id
from accounts a
where not exists (
select 1
from cards c
where a.account_id= c.account_id
);

-- 7. Find customers who have accounts with balances greater than $100,000.
select customer_id, first_name, last_name
from customers c
where exists (
select 1
from accounts a
where c.customer_id = a.customer_id
and a.balance_usd > 100000
);

-- 8. Find customers who have loans with interest rates above 10%.
select customer_id, first_name, last_name
from customers c
where exists(
select 1
from loans l
where c.customer_id = l.customer_id
and l.interest_rate > 10
);


-- 9. Find customers whose credit scores are greater than ANY credit score of customers from a particular city is Bennettport.
select customer_id, first_name,last_name,
city, credit_score
from customers 
where credit_score > any(
select credit_score
from customers
where city = 'Bennettport'
);

-- 10. Find accounts whose balance is greater than ALL Savings account balances.
select * from accounts
where balance_usd > all(
select balance_usd
from accounts
where account_type = 'Savings'
);

-- 11. Find loans whose interest rate is greater than ANY loan interest rate from 2024.
select * 
from loans
where interest_rate > any (
select interest_rate
from loans
where extract(year from start_date) = '2024'
);

-- 12. Find loans whose amount is greater than ALL loans issued in 2023.
select * 
from loans
where loan_amount > all (
select loan_amount
from loans
where extract(year from start_date) = 2023
);

-- 13. Find customers whose credit scores are greater than ALL customers who registered in 2020.
select * 
from customers
where Credit_score > all (
select Credit_score
from customers
where extract(year from created_at) = 2020
);

-- 14. Find customers who have both Checking and Business accounts using EXISTS.
select * 
from customers c
where exists (
select 1
from accounts a
where c.customer_id = a.customer_id
and a.account_type in ('Checking', 'Business')
);

-- 15. Find customers who have a loan but no account using EXISTS and NOT EXISTS.
select customer_id,
first_name,last_name
from customers c
where not exists(
select 1
from accounts a
where c.customer_id = a.customer_id
)
and exists(
select 1
from loans l
where c.customer_id = l.customer_id
);

-- 16. Find accounts that have at least two cards using a correlated EXISTS query.
select customer_id, account_id
from accounts a
where exists (
select 1
from cards c
where a.account_id = c.account_id
group by c.account_id
    having count(*) >= 2
);

--17. Find customers whose total account balance is greater than the balance of ALL individual Savings accounts.
select customer_id, sum(balance_usd) as total_balance
from accounts
group by customer_id
having sum(balance_usd) > all (
select balance_usd
from accounts 
where account_type = 'Savings'
);

-- 18. Find customers who have a loan with an interest rate higher than ANY loan taken by customers from a particular city West Laura.
select c.customer_id, c.first_name,
c.last_name, l.interest_rate
from customers c
join loans l
on c.customer_id = l.customer_id
where l.interest_rate > any (
    select l2.interest_rate
    from loans l2
    join customers c2
    on l2.customer_id = c2.customer_id
    where c2.city = 'West Laura'
);

-- 19. Find customers who have multiple loans using EXISTS.
select customer_id, first_name, last_name
from customers c
where exists ( 
select 1 from loans l
where c.customer_id = l.customer_id
group by l.customer_id
having count(*) > 1
);

-- 20. Find customers who have at least one account and at least one loan, but no Credit cards.
select customer_id, first_name, last_name
from customers c
where exists(
select 1
from loans l
where c.customer_id = l.customer_id
)
and not exists (
select 1
from accounts a
join cards cd
on a.account_id = cd.account_id
where a.customer_id = c.customer_id
and cd.card_type = 'Credit'
);


