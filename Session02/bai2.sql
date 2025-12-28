create database session02;
use session02;
create table student (
    student_id varchar(20) primary key,
    full_name varchar(100)
);

create table subject (
    subject_id varchar(20) primary key,
    subject_name varchar(100),
    credits int check (credits > 0) 
);