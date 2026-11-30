### Topic 4: CASE Statements (20 Questions)

-- 1. Classify customers into credit score categories: Excellent (750+), Good (700–749), Average (600–699), Poor (below 600).
select customer_id, credit_score,
case 
when credit_score >= 750 then 'Exellent'
when credit_score between 700 and 749 then 'Good'
when credit_score between 600 and 699 then 'Average'
else 'Poor' end as credit_score_categories
from customers;

-- 2. Classify accounts based on their balances: High (above $150,000), Medium ($75,000–$150,000), Low (below $75,000).
select account_id, balance_usd,
case 
when balance_usd >= 150000 then 'High'
when balance_usd between 75000 and 150000 then 'Medium'
else 'low' end as balance_categories
from accounts;

-- 3. Classify customers based on their registration year as New, Recent or Existing customers.
select customer_id,
       created_at,
       case
           when extract(year from created_at) = (
               select max(extract(year from created_at))
               from customers
           ) then 'New'
 
           when extract(year from created_at) = (
               select max(extract(year from created_at)) - 1
               from customers
           ) then 'Recent'

           else 'Existing'
       end as registration_type
from customers;

-- 4. Categorize loans based on loan amounts into less than 10000 Small, Medium(10000-50000) and Large.
select loan_id,
       loan_amount,
       case
           when loan_amount < 10000 then 'Small'
           when loan_amount between 10000 and 50000 then 'Medium'
           else 'Large'
       end as loan_category
from loans;

-- 5. Categorize loans based on interest rates into Low, Moderate and High interest.
select loan_id,
interest_rate,
case
when interest_rate < 5 then 'Low'
when interest_rate between 5 and 10 then 'Moderate'
else 'High'
end as interest_category
from loans;

-- 6. Identify cards as Expired, Expiring Soon or Active.
select
card_id,
card_type,
expiration_date,
case
when expiration_date < current_date then 'Expired'
when expiration_date <= current_date + interval '30 days' then 'Expiring Soon'
else 'Active'
end as card_status
from cards;

-- 7. Classify customers based on the number of accounts they own.
select customer_id,count(account_id) as total_count,
case when count(account_id) = 1 then 'Single account'
when count(account_id) between 2 and 3 then 'Multiple account'
else 'Premium account' end as account_counts
from accounts
group by customer_id;

-- 8. Display account types along with a balance classification.
select max(balance_usd) from accounts;
select account_id, account_type,
case when balance_usd < 10000 then 'Low Balance'
when balance_usd between 10000 and 50000 then 'Medium Balance'
else 'High Balance' end as balance_status
from accounts;


-- 9. Count customers belonging to each credit score category using conditional aggregation.
select
    sum(case when credit_score < 580 then 1 else 0 end) as poor,
    sum(case when credit_score between 580 and 669 then 1 else 0 end) as fair,
    sum(case when credit_score between 670 and 739 then 1 else 0 end) as good,
    sum(case when credit_score between 740 and 850 then 1 else 0 end) as excellent
from customers;

-- 10. Calculate the total balance of Checking, Savings and Business accounts using conditional aggregation.
select * from accounts;

select 
sum(case when account_type = 'Checking' then balance_usd else 0 end) as checking_balance,
sum(case when account_type = 'Savings' then balance_usd else 0 end) as Saving_balance,
sum(case when account_type = 'Business' then balance_usd else 0 end) as Business_balance
from accounts;

-- 11. Calculate the total number of Debit and Credit cards using conditional aggregation.
select
sum(case when card_type = 'Debit' then 1 else 0 end) as debit_cards,
sum(case when card_type= 'Credit' then 1 else 0 end) as Credit_cards
from cards;

-- 12. Find the total loan amount for low-interest and high-interest loans separately.
select
sum(case when interest_rate < 6 then loan_amount else 0 end) as low_interest,
sum(case when interest_rate > 6 then loan_amount else 0 end) as high_interest
from loans;

-- 13. Categorize customers based on the number of years since registration.
select
    customer_id,
    created_at,
    case
        when created_at > current_date - interval '2 years'
            then 'New Customers'

        when created_at >= current_date - interval '5 years'
            then 'Regular Customers'

        else 'Old Customers'
    end as customer_status
from customers;

-- 14. Identify customers whose credit score is below 600 and whose total loan amount exceeds $50,000.
select 
    c.customer_id,
    c.credit_score,
    sum(l.loan_amount) as total_loan_amount
from customers c
join loans l
    on c.customer_id = l.customer_id
where c.credit_score < 600
group by c.customer_id, c.credit_score
having sum(l.loan_amount) > 50000;


-- 15. Create a risk classification using credit scores and loan amounts.
select c.credit_score, l.loan_amount,
case when c.credit_score < 300 and l.loan_amount < 50000 then 'Low Risk'
when c.credit_score between 300 and 600  or l.loan_amount between  50000 and 100000 then 'Medium risk'
else 'High Risk' end as Risk_classification
from customers c
join loans l
on c.customer_id = l.customer_id;

-- 16. Classify accounts as High Risk, Medium Risk or Low Risk based on balance thresholds.
select account_id, balance_usd,
case when balance_usd< 50000 then 'High risk'
when balance_usd < 150000 then 'Medium risk'
else 'Low risk' end as balance_threshold
from accounts;

-- 17. Display customer names and classify them based on whether they have an account, loan or both.
select
    c.first_name,
    c.last_name,
    case
        when a.account_id is not null and l.loan_id is not null
            then 'Both Account and Loan'
        when a.account_id is not null
            then 'Has Account'
        when l.loan_id is not null
            then 'Has Loan'
        else 'Neither Account nor Loan'
    end as customer_category
from customers c
left join accounts a
    on c.customer_id = a.customer_id
left join loans l
    on c.customer_id = l.customer_id;


-- 18. Find the number of customers in each registration-year category using conditional aggregation.
select
count(case when extract(year from created_at) = 2019 then 1 end) as count_2019,
count(case when extract(year from created_at) = 2020 then 1 end) as count_2020,
count(case when extract(year from created_at) = 2021 then 1 end) as count_2021,
count(case when extract(year from created_at) = 2022 then 1 end) as count_2022,
count(case when extract(year from created_at) = 2023 then 1 end) as count_2023,
count(case when extract(year from created_at) = 2024 then 1 end) as count_2024,
count(case when extract(year from created_at) = 2025 then 1 end) as count_2025
from customers;

select * from loans
-- 19. Calculate the total number of loans and their amounts for each interest-rate category.
select
    case
        when interest_rate < 5 then 'Low'
        when interest_rate <= 10 then 'Medium'
        else 'High'
    end as interest_category,
    count(*) as total_loans,
    sum(loan_amount) as total_loan_amount
from loans
group by
    case
        when interest_rate < 5 then 'Low'
        when interest_rate <= 10 then 'Medium'
        else 'High'
    end;


-- 20. Create a customer financial profile based on total account balance and total loan amount.
with customer_profile as (
    select
        c.customer_id,
        c.first_name,
        c.last_name,
        coalesce(sum(distinct a.balance_usd), 0) as total_balance,
        coalesce(sum(distinct l.loan_amount), 0) as total_loan_amount
    from customers c
    left join accounts a
        on c.customer_id = a.customer_id
    left join loans l
        on c.customer_id = l.customer_id
    group by c.customer_id, c.first_name, c.last_name
)
select *,
    case
        when total_balance > 100000 and total_loan_amount < 50000
            then 'Strong Financial Profile'
        when total_balance >= 50000 and total_loan_amount <= 100000
            then 'Moderate Financial Profile'
        else 'Weak Financial Profile'
    end as financial_profile
from customer_profile;