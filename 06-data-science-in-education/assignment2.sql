 # Question 1
 
# (i) Create a database called Enrolment. #

CREATE DATABASE Enrolment;
SHOW DATABASES;

 # Write the SQL command to create a new table called Students.#
 
USE Enrolment;
CREATE TABLE Students(Student_Num INT, Student_LName VARCHAR (30), 
Student_FName VARCHAR (30), Enrollment_Date DATE , Age INT);

# (ii) Describe the Table [1 mark] #

USE Enrolment;
DESCRIBE Students;

# (iii) Write SQL statements to insert the following data into the Students table. #


USE Enrolment;
INSERT INTO Students(Student_Num, Student_LName, Student_FName, Enrollment_Date, Age)
VALUES(201,'Dewa','Thulani','2022-05-23',24);
INSERT INTO Students(Student_Num, Student_LName, Student_FName, Enrollment_Date, Age)
VALUES(202,'Mpungose','Senzo','2020-08-13',23);
INSERT INTO Students(Student_Num, Student_LName, Student_FName, Enrollment_Date, Age)
VALUES(203,'Naidoo','Zahir','2021-11-08',22);
INSERT INTO Students(Student_Num, Student_LName, Student_FName, Enrollment_Date, Age)
VALUES(204,'Smith','Trump','2023-04-12',21);
INSERT INTO Students(Student_Num, Student_LName, Student_FName, Enrollment_Date, Age)
VALUES(205,'Motsepe','Nthabiseng','2023-06-22',23);
INSERT INTO Students(Student_Num, Student_LName, Student_FName, Enrollment_Date, Age)
VALUES(206,'Muhammad','Mustafa','2022-07-31',22);
INSERT INTO Students(Student_Num, Student_LName, Student_FName, Enrollment_Date, Age)
VALUES(207,'Maluleke','Nyiko','2021-01-12',23);
INSERT INTO Students(Student_Num, Student_LName, Student_FName, Enrollment_Date, Age)
VALUES(208,'Ndou','Lufuno','2020-09-01',21);
 
 # (iv) Write the SQL command to insert two new rows of data with the following details. #
 
USE Enrolment;
INSERT INTO Students(Student_Num, Student_LName, Student_FName, Enrollment_Date, Age)
VALUES(210,'Jonathan', 'Biden', '2021-01-20', 24);
INSERT INTO Students(Student_Num, Student_LName, Student_FName, Enrollment_Date, Age)
VALUES(212,'Vukosi', '', '2021-09-09', 25);

select *
 from students
 
 where Student_Num in (210,212);
 
 
# (v) Write the SQL command to view all the data in the Students table. [2 marks]#

USE Enrolment;
 select *
 from students;
 
 # (vi) Write the SQL command to view only the Student_Num and Age columns of all students [3 marks]
 
 USE Enrolment;
 select Student_Num , Age
 from students;
 
# (vii) Write the SQL command to update the first name (Student_FName) of the student with Student_Num 204 to Alton. [3 marks]

USE Enrolment;
UPDATE students
SET Student_FName = 'Alton'
WHERE Student_Num = 204;

#(viii) Write the SQL command to Student_Num, Enrollment_Date and Age, where the age is greater 
# than or equal to 23 and order by Student_Num in descending order. [5 marks]

 USE Enrolment;
 select Student_Num, Enrollment_Date , Age
 from students
 where Age >= 23
 ORDER BY Student_Num DESC;
 
 # (ix) Write the SQL command to delete all the rows of data in table Students. 
 # Note that you are not to delete the table itself, only delete the data in the table. 
 # Write the SQL command to show the table. [3 marks]
 
 # Deleting the table
 
 USE Enrolment;
 DELETE FROM students;
 
# Showing the table
 select *
 from students;
 
 # or 
 TRUNCATE TABLE students;
 
 # Showing the table
 
 select *
 from students;
 
 
 #############################################################################################################################################################################
 
 # Question 2
 
 USE DepartmentOfEducation;
 drop table limpopo_data; 
 
 #i.Create a database called DepartmentOfEducation. [1 marks]
 
 CREATE DATABASE DepartmentOfEducation;
 show databases;
 
#ii.Import a file called DataSetDoE and rename it to Limpopo_Data. [3 marks]

 

#iii.Ensure that the datatype for each attribute matches the spreadsheet. [3 marks]

# I have renamed Age group & no. of learners Passed comlumns. 
# Each attribute matches the spreadsheet

#iv.Describe the table structure. [1 marks]

USE DepartmentOfEducation;
describe limpopo_data;

# v.Select the first 10 records from the table Limpopo_Data. [3 marks]

USE DepartmentOfEducation;
 
 select *
 from limpopo_data
 limit 10;
 
# vi. Write the SQL command to show the number of records in the table. [2 marks]

USE DepartmentOfEducation;
SELECT COUNT(*) As "Number of records in the table"
FROM limpopo_data;

# vii. Write the SQL command to show all learners in Mopani District whose age is greater than 18 years. [3 marks]



select Student_ID, District, AGE_GROUP
 from limpopo_data
 where District ="Mopani" and AGE_GROUP IN ("21+",'18-20');

# viii. Write the SQL command to show all learners with Level 7 from Capricorn and Sekhukhune. [2 marks]

select Student_ID, District, Level7
 from limpopo_data
 where Level7 > 0 and District IN ("Capricon",'Sekhukhune');

# ix. Modify the table Limpopo_Data by adding a column called %Learners_Pass and populate the column rounded to 2 decimal places. 
# Write the SQL command to show the top 10 records. [8 marks]


ALTER TABLE limpopo_data
ADD COLUMN Learners_Pass_Percetage INT AFTER No_of_Learners_Passed;

 
UPDATE limpopo_data
SET Learners_Pass_Percetage = ROUND((No_of_Learners_Passed/Wrote)*100,2);

select *
from limpopo_data 
Order by Learners_Pass_Percetage desc
limit 10;