create database session02;
use session02;
create table customer (
    customer_id int primary key,
    full_name nvarchar(100) not null,
    identity_card varchar(20) not null unique, 
    phone varchar(10) not null unique        
);

create table account (
    account_number varchar(20) primary key,
    balance decimal(18, 2) check (balance >0),
    customer_id int references customer(customer_id)
);

create table partner (
    partner_id int primary key,
    partner_name varchar(100) not null
);


create table tuition_bill (
    bill_id int primary key,
    student_name nvarchar(100),
    amount decimal(18, 2) check (amount > 0),
    status varchar(50) default 'pending',
    partner_id int references partner(partner_id)
);

create table transaction_history (
    transaction_id int primary key,
    account_number varchar(20) references account(account_number),
    amount decimal(18, 2) check (amount > 0),
    created_at datetime
);