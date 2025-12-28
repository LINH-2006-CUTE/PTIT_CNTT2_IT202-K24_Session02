create database session02;
use session02;
create table enrollment (
    studentId int not null,
    subjectId int not null,
    registrationDate date,

    foreign key (studentId) references student(studentId),
    foreign key (subjectId) references subject(subjectId),

    primary key (studentId, subjectId)
);