create database student_database;
use student_database;
show tables;
create table Student(
Id int auto_increment primary key,
Roll_no int,
First_name varchar(50),
Middle_name varchar(50),
Last_name varchar(50),
DOB date,
Gender varchar(10),
Admission_date date
);

create table contact_details(
Id int auto_increment primary key,
Student_id int,
Mobile_no varchar(15),
Email varchar(50),
Permanent_Address varchar(100),
Current_Address varchar(100),
City varchar(20),
Pincode int
);

create table Courses(
Id int auto_increment primary key,
Course_name varchar(50),
Course_code varchar(10),
Duration int 
);

-- Subjects FIRST
create table Subjects(
Id int auto_increment primary key,
Subject_name varchar(40) not null,
Subject_code varchar(10),
Department varchar(50)
);

-- Exams SECOND
create table Exams(
Id int auto_increment primary key,
Exam_name varchar(100),
Exam_date Date,
Academic_Year varchar(10),
Max_marks int
);

-- Grades LAST
create table Grades(
Id int auto_increment primary key,
Student_id int not null,
Subjects_id int not null,
Exams_id int not null,
marks_obtained decimal(5,2),
Grade enum('A+', 'A', 'B+', 'B', 'C', 'D', 'F'),
Academic_Year varchar(20),
FOREIGN KEY (Student_Id) REFERENCES Student(Id),
FOREIGN KEY (Subjects_Id) REFERENCES Subjects(Id),
FOREIGN KEY (Exams_Id) REFERENCES Exams(Id)
);

drop table exams;
drop table student;
drop table grades;
drop table Subjects;
drop table Courses;
drop table contact_details;


select*from student;
select*from contact_details;
select*from Courses;
select*from Exams;
select*from Subjects;
select*from grades;


insert into Student
(Roll_no, First_name, Middle_name, Last_name, DOB, Gender, Admission_date)
values
(101, 'Rahul', 'Sunil', 'Patil', '2003-05-12', 'Male', '2023-06-15'),
(102, 'Priya', 'Mahesh', 'Desai', '2004-09-08', 'Female', '2023-06-15'),
(103, 'Rohan', 'Suresh', 'Jadhav', '2002-11-25', 'Male', '2023-06-16'),
(104, 'Neha', 'Prakash', 'Shinde', '2003-02-14', 'Female', '2023-06-16'),
(105, 'Omkar', 'Vinod', 'Mane', '2004-01-30', 'Male', '2023-06-17');


insert into contact_details
(Student_id, Mobile_no, Email, Permanent_Address, Current_Address, City, Pincode)
values
(1, '9876543210', 'rahul.patil@gmail.com', 'At Post: Gaganbavda, Kolhapur', 'Karve Nagar, Pune', 'Pune', 411052),
(2, '9823456789', 'priya.desai@gmail.com', 'Rajarampuri, Kolhapur', 'Rajarampuri, Kolhapur', 'Kolhapur', 416008),
(3, '9765432109', 'rohan.jadhav@yahoo.com', 'Islampur, Sangli', 'Kothrud, Pune', 'Pune', 411038),
(4, '9987654321', 'neha.shinde@gmail.com', 'Ichalkaranji, Kolhapur', 'Hinjewadi, Pune', 'Pune', 411057),
(5, '9865321409', 'omkar.mane@gmail.com', 'Karad, Satara', 'Hadapsar, Pune', 'Pune', 411028);


insert into Courses
(Course_name, Course_code, Duration)
values
('Bachelor of Computer Applications', 'BCA', 3),
('Master of Computer Applications', 'MCA', 2),
('Bachelor of Commerce', 'BCOM', 3),
('Bachelor of Science', 'BSC', 3);

DESC Courses;
ALTER TABLE Courses MODIFY Id INT NOT NULL AUTO_INCREMENT;

insert into Subjects
(Subject_name, Subject_code, Department)
values
('Database Management System', 'DBMS101', 'Computer Science'),
('Operating System', 'OS102', 'Computer Science'),
('Object Oriented Programming', 'OOP103', 'Computer Science'),
('Data Structures', 'DS104', 'Computer Science'),
('Business Accounting', 'BA105', 'Commerce'),
('Financial Management', 'FM106', 'Commerce');


insert into Exams
(Exam_name, Exam_date, Academic_Year, Max_marks)
values
('Mid Term Examination', '2025-02-15', '2024-25', 100),
('Final Semester Exam', '2025-05-25', '2024-25', 100),
('Internal Assessment Test', '2025-03-10', '2024-25', 50),
('Practical Examination', '2025-04-05', '2024-25', 50);

insert into Grades
(Student_id, Subjects_id, Exams_id, marks_obtained, Grade, Academic_Year)
values
(1, 1, 1, 88.50, 'A',  '2023-2024'),
(1, 2, 1, 92.00, 'A+', '2023-2024'),
(2, 1, 1, 76.00, 'B+', '2023-2024'),
(3, 3, 1, 45.25, 'D',  '2023-2024');




---Basic Query Questions---- 
1)Display all student full names (first, middle, last).
  select first_name,middle_name,last_name from student; 
  
2)Show all students who live in Pune.
   select*
   from contact_details
   where city = 'pune';
   
3)Count how many students are Female.
   select count(*) from student
   where gender='female';

4)Find the oldest student (based on DOB).
  SELECT *
  FROM student
  ORDER BY dob ASC
  LIMIT 1;

  
5)Show student name and mobile number together.
   SELECT s.First_Name, s.Last_Name, c.Mobile_no
   FROM student s
   JOIN contact_details c
   ON s.Id = c.Student_id;



6)Show student details whose Pincode = 411052.
   select*from contact_details
   where pincode = 411052;
   
----Intermediate Query Questions----
1)For each student, find how many exams he/she has given (use Grades table).
2)Show list of students who got Grade = 'A+'.
3)For each subject, calculate average marks (use Grades table).
4)Show complete result sheet → Student Name + Subject Name + Exam Name + Marks + Grade
(You need to join Student + Subjects + Exams + Grades)

----Harder Questions (Practice level)----
1)Show list of students who live in Kolhapur city and have email ending with @gmail.com.
2)Show highest marks obtained in every exam.
3)Show number of students in each gender category (Male, Female count separate).
4)Show subject name which has maximum marks scored by any student.