--University management system

Drop table if exists Department cascade;
create table Department(
 department_id int primary key,
 course_name varchar (30),
 office_location varchar (50) 
);

Drop table if exists Students cascade;
create table Students (
 student_id int primary key,
 first_name varchar (50) not null,
 last_name varchar (50) not null,
 email_address varchar (100) unique not null,
 date_of_birth date not null,
 gender varchar (15),
 phone_number varchar (20),
 department_id integer,
 foreign key (department_id) references Department (department_id)
);

Drop table if exists Course cascade;
create table Course (
 course_id int primary key,
 course_name varchar (50) not null,
 credit int,
 department_id int,
 foreign key (department_id) references Department (department_id)
);

Drop table if exists Attendance Cascade;
create table Attendance (
 attendance_id int primary key,
 student_id int,
 course_id int,
 attendance_date date not null,
 status varchar (15) check (status in ('present', 'absent')),
 foreign key (student_id) references Students (student_id),
 foreign key (course_id) references Course (course_id)
);

Drop table if exists Fees Cascade;
create table Fees (
 fees_id int primary key,
 student_id int unique,
 total_fees decimal (15,5),
 amount_paid decimal (15,5),
 payment_status varchar (20) check (payment_status in ('paid', 'pending')),
 foreign key (student_id) references Students (student_id) 
);

Insert into Department (department_id, course_name, office_location)
Values ('1', 'Database science', 'Room 1'),
('2', 'Business management', 'Room 2'),
('3', 'Mathematics', 'Room 3');

Insert into Students (student_id, first_name, last_name, email_address, 
date_of_birth, gender, phone_number,department_id)
Values ('1', 'Modupe', 'Olaleye', 'modupeola@gmail.com', '2003-12-19', 
'Female','273935', '1'),
('2','Sam', 'Smith', 'samsimth@gmail.com', '1997-01-04', 'Male', '900765', '3'),
('3', 'Mike', 'Edward', 'mikeed@gmail.com', '2002-11-06', 'Male', '675321', '2'),
('4', 'Rose', 'Mary', 'rosemary@gmail.com', ' 1999-04-22', 'Female','112478', '3');

Insert into Course (course_id, course_name, credit,department_id)
Values ('1', 'Python programming', '4', '2'),
('2', 'Marketing', '3','1'),
('3', 'Statistics','4','3' );

Insert into Attendance  (attendance_id, student_id, course_id, attendance_date, status)
Values ('1', '1', '1', '2026-05-21', 'present'),
('2', '2', '2', '2026-02-19', 'absent'),
('3', '3', '3', '2026-05-24', 'present'),
('4', '4', '2', '2026-01-10', 'absent');

Insert into Fees (fees_id, student_id, total_fees, amount_paid, payment_status)
Values ('1', '1','6000', '6000', 'paid'),
('2', '2', '8000', '4000', 'pending'),
('3', '3', '8000', '8000', 'paid');