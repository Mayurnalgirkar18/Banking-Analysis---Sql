### Topic 1: Filtering, Sorting & Conditional Logic (20 Questions)

-- 1. Find customers whose credit score is greater than 700 and who registered after 2022.
select credit_score, extract(year from created_at) from customers
where credit_score > 700 
and extract(year from created_at) > 2022;

-- 2. Display customers whose credit score falls between 600 and 750, sorted from highest to lowest.
select customer_id, credit_score from customers
where credit_score between 600 and 750
order by credit_score desc;

-- 3. Find customers whose first name starts with 'A' and last name ends with 'n'.
select first_name, last_name from customers 
where first_name like 'A%'
and last_name like '%n';

-- 4. Find all customers who belong to cities containing the word 'Lake'.
select customer_id, city from customers
where city  like '%lake%';


-- 5. Display the top 10 customers with the highest credit scores.
select customer_id, credit_score from customers
order by credit_score desc
limit 10;


-- 6. Find accounts with balances greater than $100,000 and account type either Checking or Savings.
select account_id, balance_usd, account_type from accounts 
where balance_usd > 100000
and account_type in ('Checking','Savings');


-- 7. Find accounts opened between 2020 and 2023.
select account_id, extract(year from open_date) 
from accounts 
where  extract(year from open_date) between 2020 and 2023;

-- 8. Display accounts whose balance is below the overall average account balance.
select account_id, balance_usd
from accounts
where balance_usd < (
select avg(balance_usd)
from accounts
);


-- 9. Find customers whose credit scores are outside the range of 500–750.
select customer_id, credit_score 
from customers
where credit_score < 500 
Or credit_score > 750;

-- 10. Find loans with interest rates greater than 8% and loan amounts exceeding $50,000.
select * from loans 
where interest_rate > 8
and loan_amount > 50000;

-- 11. Display loans issued during 2024 and 2025.
select loan_id, extract(year from start_date)
from loans
where extract(year from start_date) between 2024 and 2025;

-- 12. Find cards expiring before 2030.
select * from cards 
where extract(year from expiration_date) < 2030;

-- 13. Find customers who registered in the first quarter of any year.
select * from customers
where extract(quarter from created_at) =1;

-- 14. Display the five oldest accounts based on their opening dates.
select account_id, customer_id, min(open_date)
from accounts
group by account_id, customer_id
order by open_date desc
limit 5;

-- 15. Find customers whose email addresses belong to the '.org' domain.
select * from customers
where email like '%.org';


-- 16. Find accounts with balances between $50,000 and $150,000, excluding Business accounts.
select * from accounts
where balance_usd between 50000 and 150000
and account_type <> 'Business';

-- 17. Display distinct cities from the customers and merchants tables separately.
select distinct city from customers;
select distinct city from merchants;

-- 18. Find customers who registered during the last 12 months of the available dataset.
select customer_id, created_at
from customers
where created_at >= (
    select max(created_at) - interval '12 months'
    from customers
);

-- 19. Find the top five highest-value loans.
select loan_id, max(loan_amount) as higest_value_loans from loans
group by loan_id
order by higest_value_loans desc 
limit 5;

-- 20. Find customers whose credit score is above the 75th percentile of all customer credit scores.
select customer_id, credit_score 
from customers 
where credit_score > (
select percentile_cont(0.75)
    within group (order by credit_score)
    from customers
);



