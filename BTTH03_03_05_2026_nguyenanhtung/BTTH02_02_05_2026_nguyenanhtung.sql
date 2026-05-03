CREATE DATABASE BTTH02_02_05_2026;
USE BTTH02_02_05_2026;
-- tạo bảng 
-- bảng giáo viên
CREATE TABLE teachers (
	id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(50) NOT NULL,
    salary DECIMAL(12,2) NOT NULL
);
-- bảng khóa học
CREATE TABLE courses (
	id VARCHAR(5) PRIMARY KEY,
    course_name VARCHAR(50) NOT NULL,
    teacher_id VARCHAR(5),
    credits TEXT NOT NULL,
    tuition_fee DECIMAL(12,2) NOT NULL,
    FOREIGN KEY (teacher_id) REFERENCES teachers(id)
);
-- bảng học sinh
CREATE TABLE students (
	id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(50) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender VARCHAR(10) CHECK (gender IN ('Male', 'Female'))
);
-- bảng nghỉ hưu
CREATE TABLE enrollments (
	id VARCHAR(5) PRIMARY KEY,
    student_id VARCHAR(5) NOT NULL,
    course_id VARCHAR(5) NOT NULL,
    UNIQUE (student_id, course_id),
    date DATE NOT NULL,
    score INT NULL CHECK(score BETWEEN 0 AND 10),
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);
-- Tạo dữ liệu
INSERT INTO teachers 
VALUES
('T01', 'Nguyen Van A', 15000000),
('T02', 'Tran Thi B', 14000000),
('T03', 'Le Van C', 16000000);
INSERT INTO courses 
VALUES
('C01', 'SQL Co Ban', 'T01', 3, 1000000),
('C02', 'Java Co Ban', 'T02', 4, 1200000),
('C03', 'Python Nang Cao', 'T01', 3, 1500000),
('C04', 'Web Development', 'T03', 4, 2000000),
('C05', 'Data Analysis', 'T02', 3, 1800000),
('C06', 'AI Nhap Mon', NULL, 3, 2500000);
INSERT INTO students 
VALUES
('S01', 'Pham Van D', '2000-01-01', 'Male'),
('S02', 'Nguyen Thi E', '2001-02-02', 'Female'),
('S03', 'Tran Van F', '2000-03-03', 'Male'),
('S04', 'Le Thi G', '2001-04-04', 'Female'),
('S05', 'Hoang Van H', '2000-05-05', 'Male'),
('S06', 'Pham Thi I', '2001-06-06', 'Female'),
('S07', 'Nguyen Van J', '2000-07-07', 'Male'),
('S08', 'Tran Thi K', '2001-08-08', 'Female'),
('S09', 'Le Van L', '2000-09-09', 'Male'),
('S10', 'Hoang Thi M', '2001-10-10', 'Female');
INSERT INTO enrollments 
VALUES
('E01', 'S01', 'C01', '2024-01-10', 8),
('E02', 'S02', 'C01', '2024-01-11', 7),
('E03', 'S03', 'C02', '2024-01-12', 9),
('E04', 'S04', 'C02', '2024-01-13', 6),
('E05', 'S05', 'C03', '2024-01-14', 8),
('E06', 'S06', 'C03', '2024-01-15', 7),
('E07', 'S07', 'C04', '2024-01-16', 9),
('E08', 'S08', 'C04', '2024-01-17', 5),
('E09', 'S09', 'C05', '2024-01-18', 8),
('E10', 'S10', 'C05', '2024-01-19', 7),
('E11', 'S01', 'C06', '2024-01-20', NULL), 
('E12', 'S02', 'C06', '2024-01-21', NULL), 
('E13', 'S03', 'C01', '2024-01-22', 6),
('E14', 'S04', 'C03', '2024-01-23', 7),
('E15', 'S05', 'C04', '2024-01-24', 9);

-- 3.Các giảng viên môn 'IT' vừa được duyệt tăng lương cơ bản thêm 10%. Hãy viết lệnh để tăng lương trong hệ thống. 
SET SQL_SAFE_UPDATES = 0;
UPDATE teachers
SET salary = salary * 1.1;
-- In ra danh sách tất cả khóa học kèm theo tên giảng viên dạy khóa đó.(đảm bảo khóa học chưa có giảng viên phải xuất hiện thông báo trong báo cáo.
SELECT c.id, c.course_name, 
CASE 
	WHEN t.full_name IS NULL THEN 'Chưa có giảng viên'
	ELSE t.full_name
END AS 'Giảng viên'
FROM courses c
LEFT JOIN teachers t
ON c.teacher_id = t.id;
-- Tìm danh sách sinh viên năm 2005
SELECT *
FROM students s 
WHERE date_of_birth >= '2005-01-01' AND date_of_birth < '2006-01-01';
-- In ra bảng điểm của riêng môn "Lập trình Web" (Gồm: Tên SV, Mã SV, Điểm thi). Sắp xếp điểm từ cao xuống thấp.
SELECT s.full_name, s.id AS student_id, e.score
FROM students s
JOIN enrollments e 
ON s.id = e.student_id
JOIN courses c 
ON e.course_id = c.id
WHERE c.course_name = 'Lập trình Web'
ORDER BY e.score DESC;
-- In ra 1 báo cáo tổng hợp toàn trung tâm gồm: Tên Sinh Viên, Tên Khóa Học, và Tên Giảng Viên phụ trách khóa đó. 
SELECT s.full_name, c.course_name, t.full_name
FROM students s
JOIN enrollments e 
ON s.id = e.student_id
JOIN courses c 
ON e.course_id = c.id
JOIN teachers t
ON t.id = c.teacher_id;
-- Thống kê xem mỗi giảng viên đang phụ trách bao nhiêu khóa học? (Hiển thị: Tên GV, Số lượng khóa học).
SELECT t.full_name, COUNT(c.id)
FROM teachers t
LEFT JOIN courses c 
ON t.id = c.teacher_id
GROUP BY t.id ,  t.full_name;
-- Tính tổng doanh thu của mỗi khóa học mang lại? 
SELECT c.id, c.course_name, COUNT(e.id) * c.tuition_fee AS 'doanh thu'
FROM courses c
LEFT JOIN enrollments e
ON c.id = e.course_id
GROUP BY c.id, c.course_name, c.tuition_fee;
-- Tìm những sinh viên đăng ký từ 3 khóa học trở lên trong cùng một kỳ. In ra Tên sinh viên và Số lượng môn học.
SELECT s.id , s.full_name, COUNT(e.course_id)
FROM students s
JOIN enrollments e
ON s.id = e.student_id
GROUP BY s.id , s.full_name
HAVING COUNT(e.course_id) > 3;
-- Đánh giá chất lượng: Liệt kê các Khóa học có Điểm trung bình của sinh viên < 5.0.
SELECT c.id, c.course_name, AVG(e.score)
FROM courses c
JOIN enrollments e
ON c.id = e.course_id
GROUP BY c.id, c.course_name
HAVING AVG(e.score) < 5.0;  
-- Tìm những sinh viên có độ tuổi trẻ hơn sinh viên có mã "SV001". 
SELECT *
FROM students
WHERE date_of_birth < (SELECT date_of_birth FROM students WHERE id = 'S01');
-- Phòng học vụ cần trao học bổng. Hãy tìm ra thông tin (Tên, Mã SV, Điểm) của thủ khoa môn "Tiếng Anh Giao Tiếp". (Lưu ý: Nếu nhiều sinh viên cùng điểm cao nhất thì phải hiện tất cả).
SELECT s.id, s.full_name, e.score
FROM students s
JOIN enrollments e 
    ON s.id = e.student_id
JOIN courses c 
    ON e.course_id = c.id
WHERE c.course_name = 'Tiếng Anh Giao Tiếp'
AND e.score = (
    SELECT MAX(e2.score)
    FROM enrollments e2
    JOIN courses c2 
        ON e2.course_id = c2.id
    WHERE c2.course_name = 'Tiếng Anh Giao Tiếp'
);
-- Tìm những Sinh viên chưa đăng ký bất kỳ khóa học nào.
SELECT *
FROM students s 
WHERE NOT EXISTS  (SELECT e.student_id FROM enrollments e WHERE e.student_id = s.id);
-- Nhà trường quyết định hủy khóa học "Triết học". Tuy nhiên, nếu dùng lệnh DELETE xóa khóa học này ngay lập tức, MySQL sẽ báo lỗi vì đang có sinh viên đăng ký môn này. Viết 2 câu lệnh DELETE theo đúng thứ tự để xóa hoàn toàn khóa học này khỏi hệ thống mà không bị lỗi. 
DELETE FROM enrollments
WHERE course_id = (
    SELECT id 
    FROM courses 
    WHERE course_name = 'Triết học'
);
SET SQL_SAFE_UPDATES = 0;
DELETE FROM courses
WHERE course_name = 'Triết học';