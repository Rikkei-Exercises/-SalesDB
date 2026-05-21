create database UniversityDB;

-- tạo schema --
create schema university;

-- Tạo bảng --
create table university.Students(
    student_id serial primary key ,
    first_name varchar(50) not null ,
    last_name varchar(50) not null ,
    birth_date date,
    email varchar(100) not null unique
);

create table university.Courses(
    courses_id serial primary key ,
    course_name varchar(100) not null ,
    credits int
);

create table university.Enrollments (
    enrollment_id serial primary key ,
    student_id int,
    foreign key (student_id) references university.students(student_id),
    course_id int,
    foreign key (course_id ) references university.courses(courses_id),
    enroll_date date
);

-- Thêm ràng buộc birth_date trong bảng students yêu cầu sinh viên phải lớn hơn 18 tuổi --
alter table university.students
add constraint chk_age
    check ((extract(year from current_date) - extract(year from birth_date)) > 18 );

-- Xóa bảng --
drop table  university.Enrollments;
drop table university.Courses;
drop table university.Students