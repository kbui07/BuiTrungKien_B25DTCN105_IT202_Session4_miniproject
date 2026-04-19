create database elearning;
use elearning;

-- STUDENT
create table student (
    student_id int auto_increment primary key,
    fullname varchar(100) not null,
    dob date not null,
    email varchar(50) unique
);

-- TEACHER
create table teacher (
    teacher_id int auto_increment primary key,
    teacher_name varchar(100) not null,
    email varchar(50) unique
);

-- COURSE
create table course (
    course_id int auto_increment primary key,
    course_name varchar(100) not null,
    description varchar(150),
    session int check (session > 0),
    teacher_id int,
    foreign key (teacher_id) references teacher(teacher_id)
);

-- ENROLLMENT
create table enrollment (
    enrollment_id int auto_increment primary key,
    course_id int,
    student_id int,
    regis_date date default (current_date),
    unique(student_id, course_id),
    foreign key (course_id) references course(course_id),
    foreign key (student_id) references student(student_id)
);

-- SCORE
create table score (
    score_id int auto_increment primary key,
    student_id int,
    course_id int,
    midterm decimal(4,2) check (midterm between 0 and 10),
    final decimal(4,2) check (final between 0 and 10),
    unique(student_id, course_id),
    foreign key (student_id) references student(student_id),
    foreign key (course_id) references course(course_id)
);

-- STUDENT
insert into student (fullname, dob, email) values
('Nguyen Van A','2003-01-01','a@gmail.com'),
('Tran Thi B','2003-02-02','b@gmail.com'),
('Le Van C','2003-03-03','c@gmail.com'),
('Pham Thi D','2003-04-04','d@gmail.com'),
('Hoang Van E','2003-05-05','e@gmail.com');

-- TEACHER
insert into teacher (teacher_name, email) values
('Thay An','an@gmail.com'),
('Co Binh','binh@gmail.com'),
('Thay Cuong','cuong@gmail.com'),
('Co Dung','dung@gmail.com'),
('Thay Em','em@gmail.com');

-- COURSE
insert into course (course_name, description, session, teacher_id) values
('SQL','Co ban',10,1),
('Java','OOP',12,2),
('Python','Beginner',8,3),
('Web','Frontend',15,4),
('AI','Machine Learning',20,5);

-- ENROLLMENT
insert into enrollment (student_id, course_id) values
(1,1),
(1,2),
(2,1),
(3,3),
(4,4);

-- SCORE
insert into score (student_id, course_id, midterm, final) values
(1,1,7.5,8.0),
(1,2,6.5,7.0),
(2,1,8.5,9.0),
(3,3,5.0,6.5),
(4,4,9.0,9.5);

-- UPDATE
update student
set email = 'new@gmail.com'
where student_id = 1;

update course
set description = 'SQL nang cao'
where course_id = 1;

update score
set final = 9.5
where student_id = 1 and course_id = 1;


-- DELETE
delete from enrollment
where student_id = 4 and course_id = 4;

delete from score
where student_id = 4 and course_id = 4;

select * from student;
select * from teacher;
select * from course;
select * from enrollment;
select * from score;