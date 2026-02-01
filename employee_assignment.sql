CREATE DATABASE company_db;
USE company_db;

CREATE TABLE Department (
    Deptno INT PRIMARY KEY,
    Dname VARCHAR(15) NOT NULL
);

INSERT INTO Department VALUES (10,'RESEARCH');
INSERT INTO Department VALUES (20,'ACCOUNTING');
INSERT INTO Department VALUES (30,'SALES');
INSERT INTO Department VALUES (40,'OPERATIONS');

CREATE TABLE Employee (
    Empno INT PRIMARY KEY,
    Ename VARCHAR(20),
    Job VARCHAR(20),
    Mgr INT,
    Hiredate DATE,didn't getting save as option
    Sal INT,
    Comm INT,
    Deptno INT,
    FOREIGN KEY (Deptno) REFERENCES Department(Deptno)
);

INSERT INTO Employee VALUES
(7369,'SMITH','CLERK',7902,'1980-12-17',800,NULL,20);

CREATE TABLE Employee_Master AS SELECT * FROM Employee;

DELETE FROM Employee_Master WHERE Deptno = 10;

UPDATE Employee_Master
SET Sal = Sal + (Sal * 0.10)
WHERE Deptno = 20;

ALTER TABLE Employee_Master MODIFY Sal DECIMAL(10,2);

DROP TABLE Employee_Master;
