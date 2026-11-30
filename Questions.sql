
# BANKING SQL ANALYTICS PROJECT

### Database Tables
1. customers
2. accounts
3. branches
4. cards
5. loans
6. merchants

### Topic 1: Banking Analytics – SQL Practice Questions
Level 1: Basic Business Analysis
1. Find the total number of customers.
2. Find the total number of bank accounts.
3. Find the total number of loans issued.
4. Find the total number of credit cards issued.
5. Calculate the total account balance across all customers.
6. Calculate the total loan amount issued by the bank.
7. Find the average account balance.
8. Find the average loan amount.
9. Find the highest and lowest account balance.
10. Find the average credit score of all customers.
11. Count customers based on gender and calculate their percentage contribution to total customers.
12. Find the top 10 cities with the highest number of customers.
13. Find customers whose credit score is greater than the overall average credit score.
14. Find customers who have more than one bank account.
15. Calculate the total account balance for each account type.
16. Find the top 10 customers based on their total loan amount.
17. Calculate the number of loans issued for each loan type.
18. Calculate the banks Loan-to-Deposit Ratio (LDR).
19. Identify customers whose total account balance is greater than their total loan amount. Display customer name, credit score, total account balance, total loan amount and financial position.
20. Calculate the percentage of customers who have both bank accounts and loans.

### Topic 2: Filtering, Sorting & Conditional Logic (20 Questions)

1. Find customers whose credit score is greater than 700 and who registered after 2022.
2. Display customers whose credit score falls between 600 and 750, sorted from highest to lowest.
3. Find customers whose first name starts with 'A' and last name ends with 'n'.
4. Find all customers who belong to cities containing the word 'Lake'.
5. Display the top 10 customers with the highest credit scores.
6. Find accounts with balances greater than $100,000 and account type either Checking or Savings.
7. Find accounts opened between 2020 and 2023.
8. Display accounts whose balance is below the overall average account balance.
9. Find customers whose credit scores are outside the range of 500–750.
10. Find loans with interest rates greater than 8% and loan amounts exceeding $50,000.
11. Display loans issued during 2024 and 2025.
12. Find cards expiring before 2030.
13. Find customers who registered in the first quarter of any year.
14. Display the five oldest accounts based on their opening dates.
15. Find customers whose email addresses belong to the '.org' domain.
16. Find accounts with balances between $50,000 and $150,000, excluding Business accounts.
17. Display distinct cities from the customers and merchants tables separately.
18. Find customers who registered during the last 12 months of the available dataset.
19. Find the top five highest-value loans.
20. Find customers whose credit score is above the 75th percentile of all customer credit scores.

### Topic 3: Aggregate Functions & GROUP BY (20 Questions)

1. Find the total number of customers in each city.
2. Calculate the average credit score for all customers.
3. Find the minimum and maximum credit score in the customer database.
4. Calculate the total account balance for each account type.
5. Find the average account balance for each account type.
6. Display account types having more than 100 accounts.
7. Find the total loan amount issued for each customer.
8. Calculate the average interest rate for all loans.
9. Find loan records grouped by their starting year, displaying total loans and total loan amounts.
10. Find customers who have more than one account.
11. Find the top 10 cities with the highest number of customers.
12. Calculate the total loan amount and average loan amount for each year.
13. Find account types whose average balance exceeds the overall average balance.
14. Calculate the total number of Debit and Credit cards.
15. Find the number of cards associated with each account.
16. Find customers whose total loan amount exceeds $100,000.
17. Calculate the average credit score for customers registered in each year.
18. Find merchants grouped by city and display the merchant count in each city.
19. Find the account type with the highest total balance.
20. Find years in which the number of new customers exceeded the average yearly customer registrations.

### Topic 4: SQL Joins (20 Questions)

1. Display customer names alongside their account IDs and account types.
2. Find all customers who have at least one account.
3. Display customers who don't have any accounts.
4. Find customers who have taken loans, displaying their loan amount and interest rate.
5. Display all accounts along with their associated card details.
6. Find accounts that don't have any cards.
7. Display customer names, account types and account balances.
8. Display customer names alongside their total loan amounts.
9. Find customers who have both accounts and loans.
10. Find customers who have accounts but no loans.
11. Find customers who have loans but no accounts.
12. Display customer names, account IDs, card IDs and card types.
13. Find customers who have multiple accounts and multiple cards.
14. Display customer names with their account balance and loan amount.
15. Find customers who have both Checking and Savings accounts.
16. Display all customers and their associated loan information, including customers without loans.
17. Display all accounts and their associated customer information, including accounts without matching customers.
18. Find customers whose account balance is greater than their loan amount.
19. Find customers who have at least one Credit card and one Debit card across their accounts.
20. Find customers whose combined account balance is greater than their total loan amount.

### Topic 5: CASE Statements (20 Questions)

1. Classify customers into credit score categories: Excellent (750+), Good (700–749), Average (600–699), Poor (below 600).
2. Classify accounts based on their balances: High (above $150,000), Medium ($75,000–$150,000), Low (below $75,000).
3. Classify customers based on their registration year as New, Recent or Existing customers.
4. Categorize loans based on loan amounts into Small, Medium and Large.
5. Categorize loans based on interest rates into Low, Moderate and High interest.
6. Identify cards as Expired, Expiring Soon or Active.
7. Classify customers based on the number of accounts they own.
8. Display account types along with a balance classification.
9. Count customers belonging to each credit score category using conditional aggregation.
10. Calculate the total balance of Checking, Savings and Business accounts using conditional aggregation.
11. Calculate the total number of Debit and Credit cards using conditional aggregation.
12. Find the total loan amount for low-interest and high-interest loans separately.
13. Categorize customers based on the number of years since registration.
14. Identify customers whose credit score is below 600 and whose total loan amount exceeds $50,000.
15. Create a risk classification using credit scores and loan amounts.
16. Classify accounts as High Risk, Medium Risk or Low Risk based on balance thresholds.
17. Display customer names and classify them based on whether they have an account, loan or both.
18. Find the number of customers in each registration-year category using conditional aggregation.
19. Calculate the total number of loans and their amounts for each interest-rate category.
20. Create a customer financial profile based on total account balance and total loan amount.

### Topic 6: Subqueries (20 Questions)

1. Find customers whose credit score is greater than the average credit score.
2. Find accounts whose balance is greater than the average account balance.
3. Find the second-highest account balance using a subquery.
4. Find customers whose credit score is higher than the credit score of Kevin Young.
5. Find loans whose amount is greater than the average loan amount.
6. Find customers who have at least one account with a balance exceeding $100,000.
7. Find customers who have never taken a loan.
8. Find accounts belonging to customers whose credit score is above 700.
9. Find customers whose total loan amount is greater than the average total loan amount per customer.
10. Find the customer with the highest total account balance.
11. Find customers who have more accounts than the average number of accounts per customer.
12. Find loans with interest rates higher than the average interest rate of loans started in the same year.
13. Find accounts whose balances are greater than the balance of every Checking account.
14. Find customers who have taken loans greater than the average loan amount of all loans.
15. Find customers who have both accounts and loans using subqueries.
16. Find customers whose total account balance exceeds the average total account balance per customer.
17. Find customers whose credit scores are among the top 10% of all customers.
18. Find the customer with the second-highest total loan amount.
19. Find account types whose total balance is greater than the average total balance across account types.
20. Find customers whose credit score is higher than the average credit score of customers who registered in the same year.

### Topic 7: CTEs (20 Questions)

1. Create a CTE to calculate the average credit score and find customers above that average.
2. Create a CTE to calculate the total balance for each customer.
3. Find the top 10 customers based on their total account balance using a CTE.
4. Create a CTE to calculate the total loan amount for each customer.
5. Find customers whose total loan amount exceeds $100,000 using a CTE.
6. Create separate CTEs for account balances and loan amounts, then compare each customers total balance against their total loans.
7. Find the average loan amount for each year using a CTE.
8. Find account types whose total balance exceeds the overall average account-type balance.
9. Find customers who have more than two accounts using a CTE.
10. Create a CTE to classify customers based on their credit scores and count each category.
11. Find the top three customers by total account balance in each city.
12. Create a CTE to calculate the number of accounts and cards associated with each customer.
13. Find customers who have both a high credit score and a loan amount above the average loan amount.
14. Calculate the yearly customer registration growth percentage using CTEs.
15. Find customers whose total account balance is greater than the average customer account balance.
16. Find the highest-interest loan in each starting year using a CTE.
17. Find customers who own multiple account types using CTEs.
18. Create multiple CTEs to calculate account count, total balance and total loan amount per customer.
19. Identify customers whose total loan amount is greater than their total account balance.
20. Build a customer financial summary using multiple CTEs, displaying customer name, credit score, total accounts, total balance, total loans and financial position.

### Topic 8: Window Functions (20 Questions)

1. Rank all customers based on their credit scores using RANK().
2. Find the top three highest-credit-score customers in each city using DENSE_RANK().
3. Assign a unique row number to all accounts ordered by balance.
4. Rank accounts based on their balances within each account type.
5. Find the highest-balance account in each account type.
6. Find the second-highest balance account in each account type.
7. Calculate the cumulative account balance ordered by account opening date.
8. Calculate the running total of loan amounts ordered by start date.
9. Display each loan alongside the average loan amount for its starting year.
10. Calculate each customers total account balance using SUM() OVER(PARTITION BY).
11. Display every customer alongside the average credit score of their registration year.
12. Find customers whose credit score is higher than the average credit score of their city.
13. Use LAG() to compare the number of customers registered in each year with the previous year.
14. Use LEAD() to display the next loan amount for each customer.
15. Calculate the difference between each account balance and the previous account balance when ordered by opening date.
16. Find the top two highest loan amounts for each starting year.
17. Calculate the percentage contribution of each account type to the overall account balance.
18. Rank cities based on their number of merchants using window functions.
19. Find customers whose credit scores are higher than the previous customers credit score when ordered by registration date.
20. Create a customer ranking based on total account balance, with ties receiving the same rank.

### Topic 9: EXISTS, NOT EXISTS, ANY & ALL (20 Questions)

1. Find customers who have at least one account using EXISTS.
2. Find customers who don't have any accounts using NOT EXISTS.
3. Find customers who have at least one loan using EXISTS.
4. Find customers who have neither accounts nor loans.
5. Find accounts that have at least one associated card.
6. Find accounts that don't have any associated cards.
7. Find customers who have accounts with balances greater than $100,000.
8. Find customers who have loans with interest rates above 10%.
9. Find customers whose credit scores are greater than ANY credit score of customers from a particular city.
10. Find accounts whose balance is greater than ALL Savings account balances.
11. Find loans whose interest rate is greater than ANY loan interest rate from 2024.
12. Find loans whose amount is greater than ALL loans issued in 2023.
13. Find customers whose credit scores are greater than ALL customers who registered in 2020.
14. Find customers who have both Checking and Business accounts using EXISTS.
15. Find customers who have a loan but no account using EXISTS and NOT EXISTS.
16. Find accounts that have at least two cards using a correlated EXISTS query.
17. Find customers whose total account balance is greater than the balance of ALL individual Savings accounts.
18. Find customers who have a loan with an interest rate higher than ANY loan taken by customers from a particular city.
19. Find customers who have multiple loans using EXISTS.
20. Find customers who have at least one account and at least one loan, but no Credit cards.

### Topic 10: Set Operations (20 Questions)

1. Display a combined list of customer cities and merchant cities using UNION.
2. Display all customer cities and merchant cities, including duplicates, using UNION ALL.
3. Find cities that exist in both customers and merchants tables using INTERSECT.
4. Find cities that exist in customers but not in merchants using EXCEPT.
5. Find cities that exist in merchants but not in customers using EXCEPT.
6. Combine customer first names and merchant names into one result using UNION.
7. Find customers who have both accounts and loans using INTERSECT.
8. Find customers who have accounts but no loans using EXCEPT.
9. Find customers who have loans but no accounts using EXCEPT.
10. Combine all account IDs and card IDs into one list using UNION ALL.
11. Combine all customer IDs appearing in accounts and loans.
12. Find customer IDs appearing in both accounts and loans.
13. Find customer IDs appearing in accounts but not in loans.
14. Find customer IDs appearing in loans but not in accounts.
15. Combine customers with credit scores above 750 and customers with loans above $100,000 using UNION.
16. Combine customers with Checking accounts and customers with Business accounts using UNION.
17. Find customers who have both Checking and Savings accounts using INTERSECT.
18. Find account types that exist in accounts but are not represented by accounts with cards.
19. Find customers with Credit cards but without Debit cards using EXCEPT.
20. Build a combined list of high-credit-score customers and high-loan-value customers without duplicate customer IDs.

