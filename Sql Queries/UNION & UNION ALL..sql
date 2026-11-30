### Topic 9: Set Operations (20 Questions)

-- 1. Display a combined list of customer cities and merchant cities using UNION.
select city from customers
union
select city from merchants;


-- 2. Display all customer cities and merchant cities, including duplicates, using UNION ALL.
select city from customers
union all
select city from merchants;

-- 3. Find cities that exist in both customers and merchants tables using INTERSECT.
select city from customers
intersect
select city from merchants;

-- 4. Find cities that exist in customers but not in merchants using EXCEPT.
select city from customers
except
select city from merchants;

-- 5. Find cities that exist in merchants but not in customers using EXCEPT.
select city from merchants
except 
select city from customers;

-- 6. Combine customer first names and merchant names into one result using UNION.
select first_name from customers
union 
select merchant_name from merchants

-- 7. Find customers who have both accounts and loans using INTERSECT.
select customer_id from accounts
intersect 
select customer_id from loans

-- 8. Find customers who have accounts but no loans using EXCEPT.
select customer_id from accounts
except
select customer_id from loans;

-- 9. Find customers who have loans but no accounts using EXCEPT.
select customer_id from loans
except 
select customer_id from accounts

-- 10. Combine all account IDs and card IDs into one list using UNION ALL.
select account_id from accounts
union all
select card_id from cards;

-- 11. Combine all customer IDs appearing in accounts and loans.
select customer_id from accounts
union
select customer_id from loans;

-- 12. Find customer IDs appearing in both accounts and loans.
select customer_id from accounts
intersect 
select customer_id from loans;

-- 13. Find customer IDs appearing in accounts but not in loans.
select customer_id from accounts
except
select customer_id from loans;

-- 14. Find customer IDs appearing in loans but not in accounts. 
select customer_id from loans
except 
select customer_id from accounts;

-- 15. Combine customers with credit scores above 750 and customers with loans above $100,000 using UNION.
select customer_id from customers
where credit_score > 750 
union 
select customer_id from loans
where loan_amount > 100000

-- 16. Combine customers with Checking accounts and customers with Business accounts using UNION.
select customer_id, account_type from accounts
where account_type = 'Checking'
union 
select customer_id, account_type from accounts
where account_type = 'Business'

-- 17. Find customers who have both Checking and Savings accounts using INTERSECT.
select customer_id from accounts
where account_type = 'Checking'

intersect

select customer_id from accounts
where account_type = 'Savings'

-- 18. Find account types that exist in accounts but are not represented by accounts with cards.
select distinct account_type 
from accounts a
where not exists (
    select 1
    from cards c
    where c.account_id = a.account_id
);

-- 19. Find customers with Credit cards but without Debit cards using EXCEPT.
select distinct a.customer_id
from accounts a
join cards cs
on a.account_id = cs.account_id
where cs.card_type = 'Credit'

except

select distinct a.customer_id
from accounts a
join cards cs
on a.account_id = cs.account_id
where cs.card_type = 'Debit';

-- 20. Build a combined list of high-credit-score customers and high-loan-value customers without duplicate customer IDs.
select customer_id from customers
where credit_score > 700 

union 

select customer_id from loans
where loan_amount > 100000;