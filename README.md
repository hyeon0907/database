# 🎓 대학 학사 관리 시스템 (University Academic Management System)

> **관계형 데이터베이스(RDBMS)를 활용한 대학 학사 행정 데이터 모델링 및 SQL 구현 프로젝트**

![Oracle](https://img.shields.io/badge/Oracle-F80000?style=flat-square&logo=oracle&logoColor=white) ![SQL](https://img.shields.io/badge/SQL-4479A1?style=flat-square&logo=mysql&logoColor=white) ![Generic Badge](https://img.shields.io/badge/Project-Database-green.svg)

## 📖 1. 프로젝트 개요
본 프로젝트는 대학 내에서 발생하는 다양한 학사 행정 정보(학생, 교수, 강좌, 수강신청 등)를 효율적으로 관리하기 위해 구축된 **관계형 데이터베이스 시스템**입니다. 
데이터의 중복을 최소화하기 위해 **제3정규형(3NF)**을 준수하여 설계를 수행하였으며, 실제 운영 환경을 고려하여 참조 무결성(Foreign Key) 제약조건을 완벽하게 적용하였습니다.

### 🎯 프로젝트 목표
* 현실 세계의 학사 업무를 **ERD(Entity Relationship Diagram)**로 모델링
* **DDL(Data Definition Language)**을 통한 테이블 및 제약조건 구축
* **DML(Data Manipulation Language)**을 활용한 30가지 이상의 실무 데이터 처리 시나리오 구현

---

## 🛠 2. 개발 환경 (Tech Stack)
* **DBMS:** Oracle Database 11g / 19c XE
* **Query Tool:** Oracle SQL Developer
* **Modeling Tool:** ERDCloud / Draw.io
* **Language:** SQL (Structured Query Language)

---

## 📊 3. 데이터베이스 설계 (ERD)
본 시스템은 총 5개의 핵심 엔터티로 구성되어 있습니다.

| 엔터티 (Entity) | 물리명 (Table) | 설명 |
| :--- | :--- | :--- |
| **학과** | `DEPARTMENT` | 대학의 기본 행정 조직 단위 (PK: 학과코드) |
| **학생** | `STUDENT` | 학과에 소속된 재학생 정보 (PK: 학번, FK: 학과코드) |
| **교수** | `PROFESSOR` | 학과에 소속된 교원 정보 (PK: 교번, FK: 학과코드) |
| **강좌** | `COURSE` | 학기별 개설 강의 정보 (PK: 강좌번호, FK: 담당교수) |
| **수강내역** | `ENROLLMENT` | 학생과 강좌 간의 N:M 관계를 해소하는 교차 엔터티 |

> *※ 상세한 ERD 다이어그램은 보고서 내 `[4. 개념적 설계]` 항목을 참고해주십시오.*

---

## 🚀 4. 설치 및 실행 방법 (Installation & Usage)
본 프로젝트는 **단 하나의 SQL 스크립트 파일** 실행만으로 데이터베이스 구축부터 데이터 조회까지 완료되도록 설계되었습니다.

### 1️⃣ 사전 준비
* Oracle Database가 설치되어 있어야 합니다.
* SQL Developer 또는 SQL Plus 등 클라이언트 도구가 필요합니다.
* 사용할 사용자 계정(Schema)으로 로그인되어 있어야 합니다.

### 2️⃣ 스크립트 실행
1. 저장소의 `202xxxx_이름.sql` 파일을 다운로드합니다.
2. SQL Developer에서 해당 파일을 엽니다.
3. **스크립트 실행 (단축키: F5)** 버튼을 클릭합니다.

### 3️⃣ 실행 프로세스
스크립트는 다음 순서대로 자동 실행됩니다.
1. **Initialization:** 기존 테이블이 존재할 경우 삭제 (`DROP` with `CASCADE CONSTRAINTS`)
2. **Creation:** 5개의 테이블 및 제약조건 생성 (`CREATE`)
3. **Insertion:** 테스트를 위한 더미 데이터 적재 (`INSERT`)
4. **Transaction:** 데이터 확정 (`COMMIT`)
5. **Operation:** 30개의 SQL 문제 풀이 및 결과 조회 (`SELECT`, `UPDATE`, `DELETE`)

---

## 📝 5. 주요 구현 기능 (SQL Scenarios)
총 30개 이상의 SQL 문항을 통해 다음과 같은 기능을 구현했습니다.

### ✅ 데이터 조회 (Basic & Join)
* 특정 학과의 학생/교수 목록 조회
* 학생별 수강 신청 내역 및 담당 교수 조회 (3-way Join)
* 수강생이 없는 강좌 혹은 성적이 없는 수강생 조회 (Outer Join, IS NULL)

### ✅ 통계 및 집계 (Aggregation)
* 학과별 소속 학생 수 및 교수 수 카운트 (`COUNT`, `GROUP BY`)
* 과목별/학생별 평균 성적 산출 (`AVG`)
* 최고 점수 및 최저 점수 조회 (`MAX`, `MIN`)

### ✅ 데이터 조작 (DML Transaction)
* 학생의 학년 진급 처리 (`UPDATE`)
* 강의실 변경 및 성적 정정 (`UPDATE`)
* 자퇴생 혹은 수강 취소 내역 삭제 처리 (`DELETE`)
    * *참조 무결성 위배 방지를 위해 자식 레코드(수강내역) 우선 삭제 로직 구현*

---

## 💡 6. 트러블 슈팅 (Troubleshooting)
개발 과정에서 발생한 주요 이슈와 해결 내역입니다.

### 🔴 ORA-00942: 테이블 또는 뷰가 존재하지 않습니다.
* **원인:** 스크립트 최상단의 `DROP TABLE` 구문이 최초 실행 시(삭제할 테이블이 없을 때) 발생함.
* **해결:** 이는 초기화 과정의 정상적인 현상이므로 무시하고 진행. 2회차 실행부터는 발생하지 않음.

### 🔴 ORA-02292: 무결성 제약조건 위배 (자식 레코드 발견)
* **원인:** `DELETE FROM Student` 실행 시, 해당 학생의 수강 내역(`Enrollment`)이 남아있어 삭제가 거부됨.
* **해결:** 데이터 무결성을 위해 **[수강내역 삭제 -> 학생 삭제]** 순서로 트랜잭션을 처리하도록 SQL 로직을 수정함.

---

## 👤 작성자 (Author)
* **Name:** [김정현]
* **Student ID:** [202541260]
* **Department:** [컴퓨터소프트웨어과]

---
Copyright © 2025. All Rights Reserved.
