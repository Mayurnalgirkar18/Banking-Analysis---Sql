-- ==========================================
-- BANKING TRANSACTION PROJECT
-- CREATE TABLES
-- ==========================================
drop table if exists cards cascade;
drop table if exists loans cascade;
drop table if exists accounts cascade;
drop table if exists customers cascade;
drop table if exists branches cascade;
drop table if exists merchants cascade;
-- 1. customers
create table customers (
    customer_id varchar(20) primary key,
    first_name varchar(50),
    last_name varchar(50),
    email varchar(100),
    city varchar(100),
    credit_score integer,
    created_at date
);


-- 2. accounts
create table accounts (
    account_id varchar(20) primary key,
    customer_id varchar(20),
    account_type varchar(30),
    balance_usd numeric(15,2),
    open_date date
);


-- 3. branches
create table branches (
    branch_id varchar(20) primary key,
    branch_name varchar(100),
    manager_name varchar(100)
);


-- 4. cards
create table cards (
    card_id varchar(20) primary key,
    account_id varchar(20),
    card_type varchar(30),
    expiration_date date
);


-- 5. loans
create table loans (
    loan_id varchar(20) primary key,
    customer_id varchar(20),
    loan_amount numeric(15,2),
    interest_rate numeric(5,2),
    start_date date
);


-- 6. merchants
create table merchants (
    merchant_id varchar(20) primary key,
    merchant_name varchar(150),
    city varchar(100)
);


-- ==========================================
-- FOREIGN KEY RELATIONSHIPS
-- ==========================================

-- customers -> accounts
alter table accounts
add constraint fk_accounts_customers
foreign key (customer_id)
references customers(customer_id);


-- accounts -> cards
alter table cards
add constraint fk_cards_accounts
foreign key (account_id)
references accounts(account_id);


-- customers -> loans
alter table loans
add constraint fk_loans_customers
foreign key (customer_id)
references customers(customer_id);


-- ==========================================
-- VERIFY TABLES
-- ==========================================

select * from customers;
select * from accounts;
select * from branches;
select * from cards;
select * from loans;
select * from merchants;