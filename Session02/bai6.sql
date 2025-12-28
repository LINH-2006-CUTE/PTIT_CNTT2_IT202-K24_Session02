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
create table student (
    student_id varchar(20) primary key,
    full_name varchar(100)
);

create table subject (
    subject_id varchar(20) primary key,
    subject_name varchar(100),
    credits int check (credits > 0) 
);
create table enrollment (
    studentId int not null,
    subjectId int not null,
    registrationDate date,

    foreign key (studentId) references student(studentId),
    foreign key (subjectId) references subject(subjectId),

    primary key (studentId, subjectId)
);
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
create table score (
    student_id varchar(20),
    subject_id varchar(20),
    process_score float check (process_score >= 0 and process_score <= 10),
    final_score float check (final_score >= 0 and final_score <= 10),

    primary key (student_id, subject_id),
    foreign key (student_id) references student(student_id),
    foreign key (subject_id) references subject(subject_id)

   
);