CREATE DATABASE online_learning;
USE online_learning;

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    birth_date DATE,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Teacher (
    teacher_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Course (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    description VARCHAR(255),
    total_sessions INT CHECK (total_sessions > 0),
    teacher_id INT,
    FOREIGN KEY (teacher_id) REFERENCES Teacher(teacher_id)
);

CREATE TABLE Enrollment (
    student_id INT,
    course_id INT,
    enroll_date DATE NOT NULL,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

CREATE TABLE Score (
    student_id INT,
    course_id INT,
    mid_score DECIMAL(4,2) CHECK (mid_score BETWEEN 0 AND 10),
    final_score DECIMAL(4,2) CHECK (final_score BETWEEN 0 AND 10),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

INSERT INTO Student (student_id, full_name, birth_date, email) VALUES
(1, 'Nguyen Van A', '2002-05-10', 'a@gmail.com'),
(2, 'Tran Thi B', '2001-08-22', 'b@gmail.com'),
(3, 'Le Van C', '2002-01-15', 'c@gmail.com'),
(4, 'Pham Thi D', '2001-09-30', 'd@gmail.com'),
(5, 'Hoang Van E', '2002-12-05', 'e@gmail.com');

INSERT INTO Teacher (teacher_id, full_name, email) VALUES
(1, 'Nguyen Van Thay', 'thay1@gmail.com'),
(2, 'Tran Thi Co', 'co2@gmail.com'),
(3, 'Le Van Giao', 'giao3@gmail.com'),
(4, 'Pham Thi Day', 'day4@gmail.com'),
(5, 'Hoang Van Huong', 'huong5@gmail.com');

INSERT INTO Course (course_id, course_name, description, total_sessions, teacher_id) VALUES
(101, 'SQL Co Ban', 'Hoc SQL tu co ban', 15, 1),
(102, 'Lap trinh Web', 'HTML CSS JavaScript', 20, 2),
(103, 'Java Co Ban', 'Lap trinh Java can ban', 18, 3),
(104, 'Python Co Ban', 'Lap trinh Python', 16, 4),
(105, 'CSDL Nang Cao', 'Thiet ke va toi uu CSDL', 22, 5);

INSERT INTO Enrollment (student_id, course_id, enroll_date) VALUES
(1, 101, '2025-01-10'),
(1, 102, '2025-01-12'),
(2, 101, '2025-01-11'),
(3, 103, '2025-01-13'),
(4, 104, '2025-01-14');

INSERT INTO Score (student_id, course_id, mid_score, final_score) VALUES
(1, 101, 7.5, 8.0),
(1, 102, 8.0, 8.5),
(2, 101, 6.5, 7.0),
(3, 103, 7.0, 7.5),
(4, 104, 8.5, 9.0);

SELECT * FROM Student;
SELECT * FROM Course;
SELECT * FROM Teacher;
SELECT * FROM Enrollment;
SELECT * FROM Score
WHERE student_id = 1;

UPDATE Student
SET email = 'a_new@gmail.com'
WHERE student_id = 1;

UPDATE Score
SET final_score = 9.0
WHERE student_id = 1 AND course_id = 101;

DELETE FROM Enrollment
WHERE student_id = 2 AND course_id = 101;

DELETE FROM Score
WHERE student_id = 2 AND course_id = 101;
