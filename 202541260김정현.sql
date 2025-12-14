/* ============================================================
   프로젝트명: 대학 학사 관리 시스템 데이터베이스 구축
   작성자: 김정현
   학  번: 202541260
   제출일: 2025년 12월 16일
   설  명: 테이블 생성(DDL) 및 데이터 조작(DML) 포함 스크립트
   ============================================================ */

/* ------------------------------------------------------------
   1. 초기화 (기존 테이블 삭제)
   - 외래키 참조 관계 때문에 자식 테이블부터 삭제해야 에러가 안 납니다.
   ------------------------------------------------------------ */
DROP TABLE Enrollment CASCADE CONSTRAINTS;
DROP TABLE Course CASCADE CONSTRAINTS;
DROP TABLE Professor CASCADE CONSTRAINTS;
DROP TABLE Student CASCADE CONSTRAINTS;
DROP TABLE Department CASCADE CONSTRAINTS;

/* ------------------------------------------------------------
   2. 테이블 생성 (DDL)
   ------------------------------------------------------------ */
-- 1. 학과 (Department)
CREATE TABLE Department (
    dept_id     VARCHAR2(10) PRIMARY KEY,
    dept_name   VARCHAR2(50) NOT NULL,
    office_loc  VARCHAR2(50),
    phone       VARCHAR2(20)
);

-- 2. 학생 (Student)
CREATE TABLE Student (
    stu_id      VARCHAR2(10) PRIMARY KEY,
    name        VARCHAR2(20) NOT NULL,
    grade       NUMBER       NOT NULL,
    jumin       VARCHAR2(14) NOT NULL,
    dept_id     VARCHAR2(10) NOT NULL,
    CONSTRAINT fk_stu_dept FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
);

-- 3. 교수 (Professor)
CREATE TABLE Professor (
    prof_id     VARCHAR2(10) PRIMARY KEY,
    name        VARCHAR2(20) NOT NULL,
    office      VARCHAR2(50),
    email       VARCHAR2(50),
    dept_id     VARCHAR2(10) NOT NULL,
    CONSTRAINT fk_prof_dept FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
);

-- 4. 강좌 (Course)
CREATE TABLE Course (
    course_id   VARCHAR2(10) PRIMARY KEY,
    course_name VARCHAR2(50) NOT NULL,
    credit      NUMBER       NOT NULL,
    room        VARCHAR2(20),
    prof_id     VARCHAR2(10) NOT NULL,
    CONSTRAINT fk_course_prof FOREIGN KEY (prof_id) REFERENCES Professor(prof_id)
);

-- 5. 수강내역 (Enrollment)
CREATE TABLE Enrollment (
    enroll_id   NUMBER PRIMARY KEY,
    stu_id      VARCHAR2(10) NOT NULL,
    course_id   VARCHAR2(10) NOT NULL,
    reg_date    DATE DEFAULT SYSDATE,
    score       NUMBER,
    CONSTRAINT fk_enr_stu FOREIGN KEY (stu_id) REFERENCES Student(stu_id),
    CONSTRAINT fk_enr_course FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

/* ------------------------------------------------------------
   3. 데이터 입력 (INSERT)
   ------------------------------------------------------------ */
-- 학과 데이터
INSERT INTO Department VALUES ('CS', '컴퓨터소프트웨어과', '공학관 301호', '051-123-4567');
INSERT INTO Department VALUES ('AI', '인공지능과', '공학관 401호', '051-123-4568');

-- 학생 데이터
INSERT INTO Student VALUES ('2023001', '김철수', 1, '040101-3000000', 'CS');
INSERT INTO Student VALUES ('2023002', '이영희', 2, '030505-4000000', 'CS');
INSERT INTO Student VALUES ('2023003', '박민수', 1, '040202-3000000', 'AI');

-- 교수 데이터
INSERT INTO Professor VALUES ('P001', '김진숙', '연구동 501호', 'kim@dit.ac.kr', 'CS');
INSERT INTO Professor VALUES ('P002', '이명박', '연구동 502호', 'lee@dit.ac.kr', 'AI');

-- 강좌 데이터
INSERT INTO Course VALUES ('C001', '데이터베이스', 3, 'D305', 'P001');
INSERT INTO Course VALUES ('C002', '자바프로그래밍', 3, 'D306', 'P001');
INSERT INTO Course VALUES ('C003', '인공지능기초', 2, 'D401', 'P002');

-- 수강내역 데이터
INSERT INTO Enrollment VALUES (1, '2023001', 'C001', '2025-03-02', 95);
INSERT INTO Enrollment VALUES (2, '2023001', 'C002', '2025-03-02', 88);
INSERT INTO Enrollment VALUES (3, '2023002', 'C001', '2025-03-03', 70);
INSERT INTO Enrollment VALUES (4, '2023003', 'C003', '2025-03-03', NULL);

-- 데이터 확정
COMMIT;

/* ------------------------------------------------------------
   4. SQL 문제 풀이 (30문제)
   ------------------------------------------------------------ */
-- (1) 모든 학생의 학번과 이름을 조회하시오.
SELECT stu_id, name FROM Student;

-- (2) '컴퓨터소프트웨어과(CS)'에 소속된 학생을 조회하시오.
SELECT * FROM Student WHERE dept_id = 'CS';

-- (3) 2학년인 학생만 조회하시오.
SELECT * FROM Student WHERE grade = 2;

-- (4) 학점이 3학점인 강좌의 이름을 조회하시오.
SELECT course_name FROM Course WHERE credit = 3;

-- (5) 김씨 성을 가진 학생을 조회하시오.
SELECT * FROM Student WHERE name LIKE '김%';

-- (6) 성적이 입력되지 않은 수강 내역을 조회하시오.
SELECT * FROM Enrollment WHERE score IS NULL;

-- (7) 학생을 학번 순서대로 내림차순 정렬하여 조회하시오.
SELECT * FROM Student ORDER BY stu_id DESC;

-- (8) 모든 교수의 이름과 이메일을 조회하시오.
SELECT name, email FROM Professor;

-- (9) 연구실이 배정되지 않은 교수를 조회하시오.
SELECT * FROM Professor WHERE office IS NULL;

-- (10) 성적이 90점 이상인 우수 수강생 내역을 조회하시오.
SELECT * FROM Enrollment WHERE score >= 90;

-- (11) 학생의 이름과 소속 학과명을 함께 조회하시오.
SELECT s.name, d.dept_name 
FROM Student s JOIN Department d ON s.dept_id = d.dept_id;

-- (12) '김진숙' 교수가 강의하는 강좌명을 모두 조회하시오.
SELECT c.course_name 
FROM Course c JOIN Professor p ON c.prof_id = p.prof_id 
WHERE p.name = '김진숙';

-- (13) '데이터베이스' 강좌를 수강신청한 학생들의 이름을 조회하시오.
SELECT s.name 
FROM Student s 
JOIN Enrollment e ON s.stu_id = e.stu_id 
JOIN Course c ON e.course_id = c.course_id 
WHERE c.course_name = '데이터베이스';

-- (14) 학생별로 수강 신청한 강좌의 이름과 취득 점수를 조회하시오.
SELECT s.name, c.course_name, e.score 
FROM Student s 
JOIN Enrollment e ON s.stu_id = e.stu_id 
JOIN Course c ON e.course_id = c.course_id;

-- (15) 각 학과에 소속된 교수의 이름과 학과명을 조회하시오.
SELECT p.name, d.dept_name 
FROM Professor p JOIN Department d ON p.dept_id = d.dept_id;

-- (16) 수강신청을 한 적이 있는 모든 학생의 목록을 중복 없이 조회하시오.
SELECT DISTINCT s.name 
FROM Student s JOIN Enrollment e ON s.stu_id = e.stu_id;

-- (17) 'D305' 강의실에서 수업하는 교수님의 이름을 조회하시오.
SELECT p.name 
FROM Professor p JOIN Course c ON p.prof_id = c.prof_id 
WHERE c.room = 'D305';

-- (18) 점수가 80점 이상인 학생의 이름과 강좌명, 점수를 조회하시오.
SELECT s.name, c.course_name, e.score 
FROM Enrollment e 
JOIN Student s ON e.stu_id = s.stu_id 
JOIN Course c ON e.course_id = c.course_id 
WHERE e.score >= 80;

-- (19) 모든 강좌에 대해 담당 교수명이 함께 나오도록 조회하시오 (교수가 없어도 강좌는 나오게).
SELECT c.course_name, p.name 
FROM Course c LEFT JOIN Professor p ON c.prof_id = p.prof_id;

-- (20) 학과별로 소속된 학생들의 목록을 학과명으로 오름차순 정렬하여 조회하시오.
SELECT d.dept_name, s.name 
FROM Department d JOIN Student s ON d.dept_id = s.dept_id 
ORDER BY d.dept_name;

-- (21) 전체 학생의 수를 구하시오.
SELECT COUNT(*) FROM Student;

-- (22) 강좌별로 수강 신청한 학생 수를 조회하시오.
SELECT course_id, COUNT(*) FROM Enrollment GROUP BY course_id;

-- (23) '2023001' 학생의 평균 성적을 구하시오.
SELECT AVG(score) FROM Enrollment WHERE stu_id = '2023001';

-- (24) 학과별 소속 교수님 수를 조회하시오.
SELECT dept_id, COUNT(*) FROM Professor GROUP BY dept_id;

-- (25) 가장 높은 성적을 받은 점수는 몇 점인지 조회하시오.
SELECT MAX(score) FROM Enrollment;

-- (26) '김철수' 학생의 학년을 2학년으로 진급시키시오.
UPDATE Student SET grade = 2 WHERE name = '김철수';

-- (27) '데이터베이스' 강좌의 강의실을 'D309'로 변경하시오.
UPDATE Course SET room = 'D309' WHERE course_name = '데이터베이스';

-- (28) '2023003' 학생의 수강 내역 중 성적을 85점으로 수정하시오.
UPDATE Enrollment SET score = 85 WHERE stu_id = '2023003' AND score IS NULL;

-- (29) 수강 취소를 요청한 수강번호 4번 내역을 삭제하시오.
DELETE FROM Enrollment WHERE enroll_id = 4;

-- (30) 이름이 '이영희'인 학생의 정보를 삭제하시오.
-- 1단계: 이영희 학생의 수강내역 먼저 삭제
DELETE FROM Enrollment 
WHERE stu_id = (SELECT stu_id FROM Student WHERE name = '이영희');

-- 2단계: 그 다음 학생 정보 삭제
DELETE FROM Student 
WHERE name = '이영희';

-- 최종 결과 확인용 (변경 후 데이터 조회)
COMMIT;
SELECT * FROM Student;
SELECT * FROM Enrollment;