show databases;
use college;
show tables;
CREATE TABLE students (
id INT,
name VARCHAR(50),
age INT,
marks INT,
city VARCHAR(50)
);
select * from students;
insert into students values(1,"SSS",21,88,"jsr"),(2,"AAA",22,88,"blr"),(3,"VVV",24,87,"ccu");
-- 1️⃣ Show all students who scored more than 88 marks.
select * from students where marks>=88;

-- 2️⃣ Display students who are from CCU.
select * from students where city="ccu";

-- 3️⃣ Find students whose age is less than 22.
select * from students where age<22;

-- 4️⃣ Show details of student whose name is 'SSS'.
select * from students where name= "sss";

-- 5️⃣ Display students who scored exactly 75 marks.
select * from students where marks = 88;

-- 6️⃣ Show students who are NOT from Mumbai.
select * from students where city !="mumbai";

-- 7️⃣ Display students whose marks are greater than or equal to 88.
select * from students where marks>= 88;

-- 8️⃣ Show students whose age is between 18 and 22.
select * from students where age between 18 and 22;

-- 9️⃣ Display students whose names start with letter 'A'.
select * from students where city like '%u';

select * from students where city like 'j%' or marks = 88;

-- 🔟 Show students who scored less than 50 and belong to Patna.
select * from students where marks > 87 and city="ccu";

-- 1️⃣ Update marks to 90 for the student whose name is 'Rahul'.
update students
set marks= 90 
where name = "sss";
select * from students;

update students 
set marks =  95
where name = "sss";

-- 2️⃣ Change the city to Delhi for the student with id = 5.
update students
set city = "delhi"
where id =1;

-- 3️⃣ Increase marks by 5 for all students.
update students
set marks = marks + 5;

update students 
set marks =marks - 5;

-- 4️⃣ Update age to 21 for students who live in delhi.
update students 
set age = 21
where city = "delhi";

-- 5️⃣ Change city to Patna where marks are less than 50.
update students 
set city = 'Patna'
where marks > 50;

-- 6️⃣ Update marks to 100 for students whose marks are greater than 95.
update students 
set marks = 100
where marks >90;

-- 7️⃣ Change name from Aman to Aman Kumar.
update students
set name ='aman kumar'
where name= 'aman';

-- 8️⃣ Increase age by 1 year for all students.
update students 
set age = age+ 1;

-- 9️⃣ Set marks to 0 for students whose city is Delhi.
update students
set marks = 0
where city = "delhi";

-- 🔟 Update city to Bangalore and marks to 85 for student with id = 3.
update students 
set city ="bangalore",
marks = 85
where id = 3;

-- 1️⃣ Add a new column email (VARCHAR 100) to the students table.
alter table students
add email varchar(20);

select * from students;

-- 2️⃣ Add a new column phone_number (VARCHAR 15).
alter table students
add phone_number varchar(15);

-- 3️⃣ Change the data type of marks from INT to DECIMAL(5,2)-- 
alter table students
modify marks decimal(5,2);

-- 4️⃣ Rename column name to student_name.
alter table students
rename column name TO student_name;

alter table students 
rename column marks TO mark;

-- 5️⃣ Drop (remove) the column city from the table.
alter table students 
drop column city;

-- 6️⃣ Add a NOT NULL constraint to the age column.
alter table students
add age int not null;

-- 7️⃣ Change the data type of age to SMALLINT.
alter table students
modify age smallint;

alter table students
modify age decimal(3,1);

-- 8️⃣ Add a new column admission_date (DATE).
alter table students
add admission_date int;

alter table students
add chair varchar(13);

-- 9️⃣ Rename the table from students to college_students.
alter table students
rename college_students;

select * from college_students;

-- 🔟 Add a DEFAULT value 18 to the age column.
ALTER TABLE students
MODIFY age INT DEFAULT 18;

-- Display all students sorted by marks in ascending order.
SELECT *
FROM college_students
ORDER BY mark ASC;

-- 2️⃣ Show all students sorted by marks in descending order.
select * from college_students order by mark desc;

-- 3️⃣ Display students sorted by name alphabetically (A to Z).
select * from college_students 
order by student_name asc;

-- 4️⃣ Show students sorted by age from highest to lowest.
select * from college_students
order by age desc;

-- 5️⃣ Display students sorted by city in ascending order.
select * from college_students;
order by id asc;

-- 6️⃣ Show students sorted by marks (highest first) and then age (lowest first).
select * from college_students
order by  mark DESC, age ASC;

-- 7️⃣ Display students sorted by name in descending order.
select * from college_students
order by student_name desc;

-- 8️⃣ Show students sorted by age in ascending order and marks in descending order.
select * from college_students
order by age asc, mark desc;

-- 9️⃣ Display only student name and marks sorted by marks (low to high)
select * from college_students;
order by student_name asc, mark asc;

-- 🔟 Show students from Delhi sorted by marks in descending order.
select * from college_students;
where id =2
order by mark asc;

update college_students 
set mark=100
where id=2;


-- 1️⃣ Count how many students are there in each city.
select mark, count(*) as total_students
from college_students
group by mark;

-- 2️⃣ Find the average marks of students in each city.

select mark, average(mark) as total_students
from college_students
group by mark;

-- 3️⃣ Display the total marks of students city-wise.
select mark, sum(mark) as total_marks
from college_students
group by mark;

-- 4️⃣ Show the maximum marks scored in each city.
select mark, max(mark) as maximum_marks
from college_students
group by mark;

-- 5️⃣ Show the minimum age of students in each city.
select mark, min(mark) as minimum_marks
from college_students
group by mark;

-- 6️⃣ Count how many students have the same marks.
select mark, count(mark) as total
from college_students
group by mark;

-- 7️⃣ Find the average age of students based on their marks.
select mark, avg(age) as average
from college_students
group by mark;

-- 8️⃣ Display the number of students in each age group.
select age, count(*) as total_students
from college_students
group by age;

-- 9️⃣ Show total marks of students grouped by age.
select age, sum(mark) as total_marks
from college_students
group by age;

-- 🔟 Find the highest marks for each age group.
select mark, max(mark) as maximum
from college_students
group by mark;

-- 1️⃣ Show cities where number of students is greater than 5.
select mark, age as total_cities
from college_students
group by mark
having age <22;

-- 1️⃣ INNER JOIN

-- Display student names with their marks and subject.

CREATE TABLE students (
id INT PRIMARY KEY,
name VARCHAR(50),
age INT,
city VARCHAR(50)
);

CREATE TABLE marks (
student_id INT,
subject VARCHAR(50),
marks INT
);
INSERT INTO students VALUES
(1, 'Aman', 20, 'Delhi'),
(2, 'Riya', 21, 'Mumbai'),
(3, 'Rahul', 19, 'Patna'),
(4, 'Sneha', 22, 'Delhi'),
(5, 'Arjun', 20, 'Kolkata'),
(6, 'Priya', 21, 'Mumbai'),
(7, 'Karan', 23, 'Delhi'),
(8, 'Neha', 20, 'Patna'),
(9, 'Vikram', 22, 'Kolkata'),
(10, 'Anjali', 19, 'Delhi');


INSERT INTO marks VALUES
(1, 'Math', 85),
(1, 'Science', 78),
(2, 'Math', 92),
(3, 'Science', 67),
(4, 'Math', 95),
(5, 'English', 88),
(6, 'Math', 73),
(7, 'Science', 81),
(8, 'English', 69),
(10, 'Math', 90);
select * from students;
select * from marks;

-- 1️⃣ INNER JOIN
 
-- Display student names with their marks and subject.
select students.name, marks.marks, marks.subject
from students
inner join marks ṁk
on students.id= marks.student_id;

-- 2️⃣ INNER JOIN

-- Show only students who have marks greater than 80.
SELECT students.name,marks.subject, marks.marks
FROM students
INNER JOIN marks
ON students.id = marks.student_id
WHERE marks.marks > 80;




