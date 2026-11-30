### Topic 3: SQL Joins (20 Questions)

-- 1. Display customer names alongside their account IDs and account types.
select concat(c.first_name, ' ', c.last_name) as name, 
a.account_id, a.account_type
from customers c
join accounts a
on c.customer_id = a.customer_id;

-- 2. Find all customers who have at least one account.
select distinct c.customer_id, c.first_name, c.last_name
from customers c
inner join accounts a
on c.customer_id = a.customer_id;

-- 3. Display customers who don't have any accounts.
select distinct c.customer_id, c.first_name, c.last_name
from customers c
left join accounts a
on c.customer_id = a.customer_id
where a.account_id is null;

-- 4. Find customers who have taken loans, displaying their loan amount and interest rate.
select c.customer_id, concat(c.first_name, ' ', c.last_name) as name,
l.loan_id, l.loan_amount, l.interest_rate
from customers c
join loans l
on c.customer_id = l.customer_id;

--5. Display all accounts along with their associated card details.
select a.account_id, c.card_id, c.card_type,c.expiration_date
from accounts a
join cards c
on a.account_id = c.account_id;

-- 6. Find accounts that don't have any cards.
select a.account_id, c.card_id, c.card_type,c.expiration_date
from accounts a
left join cards c
on a.account_id = c.account_id;

-- 7. Display customer names, account types and account balances.
select concat(c.first_name, ' ', c.last_name) as name,
a.account_type, a.balance_usd
from customers c
join accounts a
on c.customer_id = a.customer_id;


-- 8. Display customer names alongside their total loan amounts.
select concat(c.first_name, ' ', c.last_name) as name,
sum(l.loan_amount) as total_loan_amt
from customers c
join loans l
on c.customer_id = l.customer_id
group by concat(c.first_name, ' ', c.last_name);


-- 9. Find customers who have both accounts and loans.
select c.customer_id, a.account_id,l.loan_id
from customers c
join accounts a
on c.customer_id = a.customer_id
join loans l
on c.customer_id = l.customer_id;


-- 10. Find customers who have accounts but no loans.
select c.customer_id, a.account_id
from customers c
join accounts a
on c.customer_id = a.customer_id
left join loans l
on c.customer_id = l.customer_id
where l.loan_id is null;

-- 11. Find customers who have loans but no accounts.
select c.customer_id, l.loan_id
from customers c
join loans l
on c.customer_id = l.customer_id
left join accounts a
on c.customer_id = a.customer_id
where a.account_id is null;

-- 12. Display customer names, account IDs, card IDs and card types.
select c.first_name,c.last_name, a.account_id, ca.card_id, ca.card_type
from customers c
join accounts a
on c.customer_id = a.customer_id
join cards ca
on a.account_id = ca.account_id;

-- 13. Find customers who have multiple accounts and multiple cards.
select c.customer_id,
       count(distinct a.account_id) as total_accounts,
       count(distinct ca.card_id) as total_cards
from customers c
join accounts a
on c.customer_id = a.customer_id
join cards ca
on a.account_id = ca.account_id
group by c.customer_id
having count(distinct a.account_id) > 1
and count(distinct ca.card_id) > 1;

-- 14. Display customer names with their account balance and loan amount.
select c.first_name, c.last_name, a.balance_usd, l.loan_amount
from customers c
join accounts a
on c.customer_id = a.customer_id
join loans l
on c.customer_id = l.customer_id;

-- 15. Find customers who have both Checking and Savings accounts.
select c.customer_id, c.first_name, c.last_name
from customers c
join accounts a
on c.customer_id = a.customer_id
where a.account_type in ('Savings', 'Checking')
group by c.customer_id, c.first_name, c.last_name
having count(distinct a.account_type) = 2;

-- 16. Display all customers and their associated loan information, including customers without loans.
select c.customer_id, c.first_name, c.last_name, 
l.loan_id,l.loan_amount, l.interest_rate, l.start_date
from customers c
left join loans l
on c.customer_id = l.customer_id;


-- 17. Display all accounts and their associated customer information, including accounts without matching customers.
select a.account_id,c.customer_id, 
c.first_name, c.last_name,
c.email, c.city, c.credit_score , c.created_at
from accounts a
left join customers c
on a.customer_id = c.customer_id;

-- 18. Find customers whose account balance is greater than their loan amount.
select c.customer_id, c.first_name, c.last_name
from customers c
join accounts a
on c.customer_id = a.customer_id
join loans l
on a.customer_id = l.customer_id
where a.balance_usd > l.loan_amount;

-- 19. Find customers who have at least one Credit card and one Debit card across their accounts.
select c.customer_id, c.first_name, c.last_name
from customers c
join accounts a
on c.customer_id = a.customer_id
join cards t
on a.account_id = t.account_id
where t.card_type in ('Credit', 'Debit')
group by c.customer_id, c.first_name, c.last_name
having count(distinct t.card_type) = 2;


-- 20. Find customers whose combined account balance is greater than their total loan amount.
with account_totals as (
    select customer_id,
           sum(balance_usd) as total_balance
    from accounts
    group by customer_id
),
loan_totals as (
    select customer_id,
           sum(loan_amount) as total_loan
    from loans
    group by customer_id
)
select c.customer_id,
       c.first_name,
       c.last_name,
       a.total_balance,
       l.total_loan
from customers c
join account_totals a
on c.customer_id = a.customer_id
join loan_totals l
on c.customer_id = l.customer_id
where a.total_balance > l.total_loan;


