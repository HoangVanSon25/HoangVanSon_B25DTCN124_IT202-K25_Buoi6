create database EDU_PRO;
use EDU_PRO;

-- teacher
create table teachers(
	id varchar(20) primary key,
	full_name varchar(100) not null,
	salary decimal(10, 2) not null
);

create table courses(
	 id varchar(20) primary key,
	 course_name varchar(100) not null,
	 teacher_id varchar(20) default null,
	 credits int not null, 
	 tuition_fee decimal(10, 2) not null,
	 foreign key (teacher_id) references teachers(id)
);

create table students(
	id varchar(20) primary key,
	full_name varchar(100) not null,
	date_of_birth date not null,
	gender enum('Nam', 'Nữ') 
);
create table enrollments (
	id varchar(20) primary key, 
	student_id varchar(20) not null, 
	course_id varchar(20) not null, 
	`date` datetime not null, 
	score float default null,
	foreign key (student_id) references students(id),
	foreign key (course_id) references courses(id)
);

INSERT INTO teachers (id, full_name, salary) VALUES
('T001', 'Nguyễn Văn An', 15000000),
('T002', 'Trần Thị Bình', 18000000),
('T003', 'Lê Văn Cường', 20000000);

-- ===== 2. THÊM 6 KHÓA HỌC (1 khóa chưa phân công giảng viên) =====
INSERT INTO courses (id, course_name, teacher_id, credits, tuition_fee) VALUES
('IT101', 'Lập trình C', 'T001', 3, 1200000),
('IT102', 'Cơ sở dữ liệu', 'T002', 4, 1500000),
('IT103', 'Lập trình Web', 'T003', 3, 1400000),
('IT104', 'Mạng máy tính', 'T001', 3, 1300000),
('IT105', 'Trí tuệ nhân tạo', 'T002', 4, 2000000),
('IT106', 'An ninh mạng', NULL, 3, 1800000);  -- Chưa phân công giảng viên

-- ===== 3. THÊM 10 SINH VIÊN =====
INSERT INTO students (id, full_name, date_of_birth, gender) VALUES
('SV001', 'Phạm Minh Tuấn', '2000-05-12', 'Nam'),
('SV002', 'Nguyễn Thị Lan', '2001-08-23', 'Nữ'),
('SV003', 'Trần Văn Hùng', '2000-11-02', 'Nam'),
('SV004', 'Lê Thị Hoa', '2001-03-17', 'Nữ'),
('SV005', 'Đỗ Minh Quân', '1999-12-30', 'Nam'),
('SV006', 'Vũ Thị Ngọc', '2000-07-19', 'Nữ'),
('SV007', 'Hoàng Văn Tâm', '2001-01-25', 'Nam'),
('SV008', 'Bùi Thị Mai', '2000-09-14', 'Nữ'),
('SV009', 'Đặng Quang Huy', '2000-04-08', 'Nam'),
('SV010', 'Ngô Thị Thu', '2001-06-21', 'Nữ');

-- ===== 4. THÊM 15 LƯỢT ĐĂNG KÝ (2 lượt chưa có điểm) =====
INSERT INTO enrollments (id, student_id, course_id, `date`, score) VALUES
-- 13 lượt có điểm
('E001', 'SV001', 'IT101', '2024-01-15 08:30:00', 8.5),
('E002', 'SV002', 'IT101', '2024-01-15 09:00:00', 7.0),
('E003', 'SV003', 'IT102', '2024-01-16 10:00:00', 9.0),
('E004', 'SV004', 'IT102', '2024-01-16 10:30:00', 6.5),
('E005', 'SV005', 'IT103', '2024-01-17 13:00:00', 8.0),
('E006', 'SV006', 'IT103', '2024-01-17 13:30:00', 7.5),
('E007', 'SV007', 'IT104', '2024-01-18 14:00:00', 9.5),
('E008', 'SV008', 'IT104', '2024-01-18 14:30:00', 5.5),
('E009', 'SV009', 'IT105', '2024-01-19 15:00:00', 8.8),
('E010', 'SV010', 'IT105', '2024-01-19 15:30:00', 6.0),
('E011', 'SV001', 'IT102', '2024-02-01 08:00:00', 7.2),
('E012', 'SV003', 'IT103', '2024-02-02 09:00:00', 8.3),
('E013', 'SV005', 'IT104', '2024-02-03 10:00:00', 6.8),

-- 2 lượt chưa có điểm (score = NULL)
('E014', 'SV002', 'IT103', '2024-02-10 08:00:00', NULL),
('E015', 'SV008', 'IT105', '2024-02-11 09:30:00', NULL);

-- 1 
SELECT *
FROM students
WHERE date_of_birth > (
    SELECT date_of_birth 
    FROM students 
    WHERE id = 'SV001'
);

-- 2
SELECT 
    s.full_name AS 'Tên', 
    s.id AS 'Mã SV', 
    e.score AS 'Điểm'
FROM students s
JOIN enrollments e ON s.id = e.student_id
JOIN courses c ON e.course_id = c.id
WHERE c.course_name = 'Tiếng Anh Giao Tiếp'
  AND e.score = (

      SELECT MAX(e2.score)
      FROM enrollments e2
      JOIN courses c2 ON e2.course_id = c2.id
      WHERE c2.course_name = 'Tiếng Anh Giao Tiếp'
  );
  
  -- 3 
  SELECT * 
FROM students 
WHERE id NOT IN (
    SELECT DISTINCT student_id 
    FROM enrollments
);

-- 4
DELETE FROM enrollments
WHERE course_id = (
    SELECT id 
    FROM courses 
    WHERE course_name = 'Triết học'
);

DELETE FROM courses
WHERE course_name = 'Triết học';