- ============================================================
-- Student Information System (SIS) - MySQL Setup Script
-- ============================================================

-- Tạo database (nếu chưa có)
CREATE DATABASE IF NOT EXISTS sis
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE sis;

-- ============================================================
-- Bảng student_t
-- ============================================================
CREATE TABLE IF NOT EXISTS student_t (
    student_id   BIGINT AUTO_INCREMENT PRIMARY KEY,
    student_code VARCHAR(20)  NOT NULL UNIQUE,
    full_name    VARCHAR(100) NOT NULL,
    address      VARCHAR(255)
);

-- ============================================================
-- Bảng subject_t
-- ============================================================
CREATE TABLE IF NOT EXISTS subject_t (
    subject_id   BIGINT AUTO_INCREMENT PRIMARY KEY,
    subject_code VARCHAR(20)  NOT NULL UNIQUE,
    subject_name VARCHAR(100) NOT NULL,
    credit       INT          NOT NULL
);

-- ============================================================
-- Bảng student_score_t
-- ============================================================
CREATE TABLE IF NOT EXISTS student_score_t (
    student_score_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    student_id       BIGINT NOT NULL,
    subject_id       BIGINT NOT NULL,
    score1           DOUBLE NOT NULL,
    score2           DOUBLE NOT NULL,
    CONSTRAINT fk_score_student FOREIGN KEY (student_id) REFERENCES student_t(student_id),
    CONSTRAINT fk_score_subject FOREIGN KEY (subject_id) REFERENCES subject_t(subject_id)
);

-- ============================================================
-- Dữ liệu mẫu - Subjects
-- ============================================================
INSERT IGNORE INTO subject_t (subject_code, subject_name, credit) VALUES
('MATH101', 'Mathematics',              3),
('OOP202',  'Object Oriented Programming', 3),
('DB303',   'Database Management',     3),
('WEB404',  'Web Development',         3),
('ENG101',  'English Communication',   2);

-- ============================================================
-- Dữ liệu mẫu - Students
-- ============================================================
INSERT IGNORE INTO student_t (student_code, full_name, address) VALUES
('SV001', 'Nguyen Van An',   'Ha Noi'),
('SV002', 'Tran Thi Binh',   'Ho Chi Minh'),
('SV003', 'Le Van Cuong',    'Da Nang'),
('SV004', 'Pham Thi Dung',   'Can Tho'),
('SV005', 'Hoang Van Etan',  'Hue');

-- ============================================================
-- Kiểm tra kết quả
-- ============================================================
SELECT 'Students:' AS info; SELECT * FROM student_t;
SELECT 'Subjects:' AS info; SELECT * FROM subject_t;

