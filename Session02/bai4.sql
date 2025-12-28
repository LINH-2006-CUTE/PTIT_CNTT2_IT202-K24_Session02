create database session02;
use session02;
create table teacher (
    teacher_id varchar(10) primary key,
    full_name varchar(100),
    email varchar(100) unique
);

create table subject (
    subject_id varchar(20) primary key,
    subject_name varchar(100),
    credit int check (credit > 0),
    teacher_id varchar(20),
    foreign key (teacher_id) references teacher(teacher_id)
);