create database session02;
use session02;
create table class (
    class_id varchar(20) primary key,
    class_name varchar(100),
    school_year int
);

create table student (
    student_id varchar(20) primary key,
    full_name varchar(100),
    birth_date date,
    class_id varchar(20),
    foreign key (class_id) references class(class_id)
);