create database session02;
use session02;
create table score (
    student_id varchar(20),
    subject_id varchar(20),
    process_score float check (process_score >= 0 and process_score <= 10),
    final_score float check (final_score >= 0 and final_score <= 10),

    primary key (student_id, subject_id),
    foreign key (student_id) references student(student_id),
    foreign key (subject_id) references subject(subject_id)

   
);