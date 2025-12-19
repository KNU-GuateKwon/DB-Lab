/*
DROP TABLE employee CASCADE CONSTRAINTS;
drop table department CASCADE CONSTRAINTS;
drop table works_on CASCADE CONSTRAINTS;
drop table dept_locations CASCADE CONSTRAINTS;
drop table dependent CASCADE CONSTRAINTS;
drop table project CASCADE CONSTRAINTS;
*/

create table employee(
    Fname VARCHAR(15) not null,
    Minit char,
    Lname varchar(15),
    Ssn CHAR(9) not null,
    Bdate DATE,
    Address varchar(30),
    Sex char,
    Salary number(10, 2),
    Super_ssn CHAR(9),
    Dno NUMBER DEFAULT 1,
    PRIMARY KEY (Ssn)
);

create table department(
    Dname varchar(30) not null,
    Dnumber number not null,
    Mgr_ssn char(9),
    Mgr_start_date DATE,
    primary key (Dnumber)
);


create table works_on(
    Essn char(9) not null,
    Pno NUMBER not null,
    Hours NUMBER(5, 1),
    primary key(Essn, Pno)
);

create table dept_locations(
    Dnumber number not null,
    Dlocation varchar(15) not null,
    primary key (Dnumber, Dlocation)
);

create table dependent(
    Essn char(9) not null,
    Dependent_name varchar(15) not null,
    Sex char,
    Bdate Date,
    Relationship char(10),
    Primary key (Essn, Dependent_name)
);

create table project(
    Pname varchar(15) not null,
    Pnumber number not null,
    Plocation varchar(15),
    Dnum number,
    primary key (Pnumber)
);


-- 제약 조건 걸기
ALTER TABLE EMPLOYEE ADD FOREIGN KEY (Dno) REFERENCES department(Dnumber) ON DELETE CASCADE;
ALTER TABLE EMPLOYEE ADD FOREIGN KEY (Super_ssn) REFERENCES EMPLOYEE(Ssn) ON DELETE SET NULL;
ALTER TABLE department ADD FOREIGN KEY (Mgr_ssn) REFERENCES EMPLOYEE(Ssn) ON DELETE CASCADE;
ALTER TABLE works_on ADD FOREIGN KEY (Essn) REFERENCES EMPLOYEE(Ssn) ON DELETE CASCADE;
ALTER TABLE works_on ADD FOREIGN KEY (Pno) REFERENCES PROJECT(Pnumber) ON DELETE CASCADE;
ALTER TABLE dept_locations ADD FOREIGN KEY (Dnumber) REFERENCES department(Dnumber) ON DELETE CASCADE;
ALTER TABLE dependent ADD FOREIGN KEY (Essn) REFERENCES employee(Ssn) ON DELETE CASCADE;
ALTER TABLE project ADD FOREIGN KEY (Dnum) REFERENCES department(Dnumber) ON DELETE CASCADE;



-- super_ssn은 null로 지정 후, ssn 등록 되면 그때 처리
INSERT INTO employee VALUES ('James', 'B', 'Smith', '123456789', TO_DATE('1965-01-19', 'yyyy-mm-dd'), '731 Fondren, Houston, TX', 'M', 30000, NULL, null);
INSERT INTO employee VALUES ('Franklin', 'T', 'Wong', '333445555', TO_DATE('1955-12-08', 'yyyy-mm-dd'), '638 Voss, Houston, TX', 'M', 40000, NULL, null);
INSERT INTO employee VALUES ('Alicia', 'J', 'Zelaya', '999887777', TO_DATE('1968-01-19', 'yyyy-mm-dd'), '3321 Castle, Spring, TX', 'F', 25000, NULL, null);
INSERT INTO employee VALUES ('Jennifer', 'S', 'Wallance', '987654321', TO_DATE('1941-06-20', 'yyyy-mm-dd'), '291 Berry, Bellaire, TX', 'F', 43000, NULL, null);
INSERT INTO employee VALUES ('Remesh', 'K', 'Narayan', '666884444', TO_DATE('1962-09-15', 'yyyy-mm-dd'), '975 Fire Oak, Humble, TX', 'M', 38000, NULL, null);
INSERT INTO employee VALUES ('Joyce', 'A', 'English', '453453453', TO_DATE('1972-07-31', 'yyyy-mm-dd'), '5631 Rice, Houston, TX', 'F', 25000, NULL, null);
INSERT INTO employee VALUES ('Ahmad', 'V', 'Jabbar', '987987987', TO_DATE('1969-03-29', 'yyyy-mm-dd'), '980 Dallas, Houston, TX', 'M', 25000, NULL, null);
INSERT INTO employee VALUES ('James', 'E', 'Borg', '888665555', TO_DATE('1937-11-10', 'yyyy-mm-dd'), '450 Stone, Houston, TX', 'M', 55000, NULL, null);

-- fk는 null로 넣고 나중에 업데이트 하자
INSERT INTO department VALUES ('Research', 5, null, TO_DATE('1988-05-22', 'yyyy-mm-dd'));
INSERT INTO department VALUES ('Administration', 4, null, TO_DATE('1995-01-01', 'yyyy-mm-dd'));
INSERT INTO department VALUES ('Headquarters', 1, null, TO_DATE('1981-06-19', 'yyyy-mm-dd'));

-- employee의 super_ssn 업데이트
update employee e set e.super_ssn = '333445555' where e.ssn = '123456789';
update employee e set e.super_ssn = '888665555' where e.ssn = '333445555';
update employee e set e.super_ssn = '987654321' where e.ssn = '999887777';
update employee e set e.super_ssn = '888665555' where e.ssn = '987654321';
update employee e set e.super_ssn = '333445555' where e.ssn = '666884444';
update employee e set e.super_ssn = '333445555' where e.ssn = '453453453';
update employee e set e.super_ssn = '987654321' where e.ssn = '987987987';
-- employee의 dno 업데이트
update employee e set e.dno = 5 where e.ssn = '123456789';
update employee e set e.dno = 5 where e.ssn = '333445555';
update employee e set e.dno = 4 where e.ssn = '999887777';
update employee e set e.dno = 4 where e.ssn = '987654321';
update employee e set e.dno = 5 where e.ssn = '666884444';
update employee e set e.dno = 5 where e.ssn = '453453453';
update employee e set e.dno = 4 where e.ssn = '987987987';
update employee e set e.dno = 1 where e.ssn = '888665555';


-- Mgr_ssn 값 삽입 -> ssn 들어왔으니까
update department d set d.mgr_ssn = '333445555' where d.dnumber = 5;
update department d set d.mgr_ssn = '987654321' where d.dnumber = 4;
update department d set d.mgr_ssn = '888665555' where d.dnumber = 1;

-- project는 p.dnum이 department의 dnumber를 referencing 하고 있고, works_on이 pnumber를 referencing하고 있으니까 works_on 앞에 들어올 수 있음
INSERT INTO project VALUES ('ProductX', 1, 'Bellaire', 5);
INSERT INTO project VALUES ('ProductY', 2, 'Sugarland', 5);
INSERT INTO project VALUES ('ProductZ', 3, 'Houston', 5);
INSERT INTO project VALUES ('Computerization', 10, 'Bellaire', 4);
INSERT INTO project VALUES ('Reorganization', 20, 'Bellaire', 1);
INSERT INTO project VALUES ('Newbenefits', 30, 'Bellaire', 4);

-- fk인 dnumber가 department의 dname을 referencing 하고 있으니까, 이젠 insert 가능 
INSERT INTO dept_locations VALUES (1, 'Houston');
INSERT INTO dept_locations VALUES (4, 'Stafford');
INSERT INTO dept_locations VALUES (5, 'Bellaire');
INSERT INTO dept_locations VALUES (5, 'Sugarland');
INSERT INTO dept_locations VALUES (5, 'Houston');


INSERT INTO works_on VALUES ('123456789', 1, 32.5);
INSERT INTO works_on VALUES ('123456789', 2, 7.5);
INSERT INTO works_on VALUES ('666884444', 3, 40.0);
INSERT INTO works_on VALUES ('453453453', 1, 20.0);
INSERT INTO works_on VALUES ('453453453', 2, 20.0);
INSERT INTO works_on VALUES ('333445555', 2, 10.0);
INSERT INTO works_on VALUES ('333445555', 3, 10.0);
INSERT INTO works_on VALUES ('333445555', 10, 10.0);
INSERT INTO works_on VALUES ('333445555', 20, 10.0);
INSERT INTO works_on VALUES ('999887777', 30, 30.0);
INSERT INTO works_on VALUES ('999887777', 10, 10.0);
INSERT INTO works_on VALUES ('987987987', 10, 35.0);
INSERT INTO works_on VALUES ('987987987', 30, 5.0);
INSERT INTO works_on VALUES ('987654321', 30, 20.0);
INSERT INTO works_on VALUES ('987654321', 20, 15.0);
INSERT INTO works_on VALUES ('888665555', 20, NULL);

-- fk인 Essn이 employee의 ssn을 referencing 하고 있으니까, 이젠 insert 가능 
INSERT INTO dependent VALUES ('333445555', 'Alice', 'F', TO_DATE('1986-04-05', 'yyyy-mm-dd'), 'Daughter');
INSERT INTO dependent VALUES ('333445555', 'Theodore', 'F', TO_DATE('1983-10-25', 'yyyy-mm-dd'), 'Son');
INSERT INTO dependent VALUES ('333445555', 'Joy', 'F', TO_DATE('1958-05-03', 'yyyy-mm-dd'), 'Spouse');
INSERT INTO dependent VALUES ('987654321', 'Abner', 'F', TO_DATE('1942-02-28', 'yyyy-mm-dd'), 'Spouse');
INSERT INTO dependent VALUES ('123456789', 'Michael', 'F', TO_DATE('1988-01-04', 'yyyy-mm-dd'), 'Son');
INSERT INTO dependent VALUES ('123456789', 'Alice', 'F', TO_DATE('1988-12-30', 'yyyy-mm-dd'), 'Daughter');
INSERT INTO dependent VALUES ('123456789', 'Elizabeth', 'F', TO_DATE('1967-05-05', 'yyyy-mm-dd'), 'Spouse');



commit;


SELECT e.Lname, e.Fname, e.salary
FROM employee e, department d, works_on w, project p
where e.dno = d.dnumber
and d.dnumber = 5
and e.salary <= 30000
and e.ssn = w.essn
and w.pno = p.pnumber
and p.pname = 'ProductY'
order by e.salary asc;


select e.lname, e.fname, e.ssn, d.dname
from employee e
join department d on e.dno = d.dnumber
and e.address like '%TX%'
and d.mgr_ssn = '333445555';


select e.lname, e.fname, w.hours
from employee e
join works_on w on e.ssn = w.essn
join project p on w.pno = p.pnumber
where hours < 30
and p.pname = 'ProductX'
order by w.hours desc;


select distinct d.dname, e.fname, e.salary
from employee e
join department d on e.dno = d.dnumber
join works_on w on e.ssn = w.essn
join project p on w.pno = p.pnumber
where p.pname like 'Product%'
and w.hours > 5
order by e.salary asc;


select e.lname, e.fname, d.dependent_name, dp.dname
from employee e
join department dp on e.dno = dp.dnumber
join dependent d on e.ssn = d.essn
where e.super_ssn = '333445555'
and d.relationship = 'Son';


delete from dependent
where essn = '333445555'
and relationship = 'Spouse';

select * from dependent;
-- 1개 행 삭제
rollback;


delete from department
where dnumber = 5;
/*

모든 제약 조건은 CASCADE로 작성함.

1. DEPARTMENT table의 attributes가 Dnumber = 5인 tuple이 삭제가 됨.
그러나 ALTER TABLE EMPLOYEE ADD FOREIGN KEY (Dno) REFERENCES department(Dnumber) ON DELETE CASCADE; 라는 제약 조건을 걸었기 때문에,
EMPLOYEE table의 Dno 속성의 값이 5인 tuple들이 함께 사라진다. CASCADE 이니까.

2. Ssn = 123456789, 333445555, 666884444, 453453453인 튜플이 함께 사라짐. 
2번과 같은 일이 일어나게 되면, employee의 ssn을 참조하고 있던, 튜플들도 함께 사라진다.
2.1. department에서는 이미 Mgr_ssn = 333445555인 튜플, 즉. Dnumber = 5인 튜플이 해당 명령에 의해 삭제가 되었기 때문에 아무런 작용도 일어나지 않는다.
2.2. works_on table에서는 ssn = 123456789, 333445555, 666884444, 453453453을 참조하고 있는 fk를 가진 tuple이 모두 삭제됨.
(Essn, Pno) = 
(123456789, 1), (123456789, 2), (666884444, 3), 
(453453453, 1), (453453453, 2), (333445555, 2),
(333445555, 3), (333445555, 10), (333445555, 10),
튜플이 모두 삭제됨.
2.3 employee table의 super_ssn attribute도 같은 테이블의 ssn attribute를 참조하고 있지만, 지워진 행의 값을 참조 하고 있는 super_ssn이 없어서 지워지지 않음.
2.4 dependent table의 Essn(fk) attribute 속성 또한  employee table의 ssn 속성을 참조하고 있다. 따라서,
(Essn, Dependent_name) = (333445555, Theodore),(333445555, Joy),(333445555, Alice),(123456789, Michael),(123456789, Alice),(123456789, Elizabeth) 행이 모두 delete 됨.

3. Dept_locations table에서는 Dnumber(fk) = 5에 해당하는 튜플이 모두 사라진다.
즉, 여기선, (5, Bellaire), (5, Sugarland), (5, Houston) 행이 삭제가 됨.

4. Project table에서는 Dnum attribute이 Department table의 Dnumber attribute를 참조하고 있기 때문에, Dnum = 5에 해당하는 튜플이 모두 삭제됨.
여기선, Pnumber = 1, 2, 3에 해당하는 튜플이 모두 삭제됨.
해당 행들이 삭제되는 바람에, Pnumber 속성을 참조하고 있던 works_on의 Pno이 지워진 행의 값과 동일한 값을 가지고 있는 행도 모두 삭제됨.
따라서, (Essn, Pno) = (333445555, 2), (333445555, 3) 행이 모두 삭제되어야 하지만, 이미 2.2. 에서 지워져서 변화는 없음.

*/
-- 제대로 삭제되었는지 (연쇄 작용을 일으키며) 확인
select * from employee;
select * from department;
select * from dependent;
select * from works_on;
select * from dept_locations;
select * from project;
rollback;


delete from works_on w
where w.pno = 20
and hours <= 30;

select * from works_on;
select * from works_on w where w.pno = 20 and hours <= 30;
-- 두개의 행 삭제

rollback;


update project p set p.plocation = 'Seoul' where p.dnum = 4;
select * from project where dnum = 4;

rollback;


update employee e set e.super_ssn = '334455667' where e.dno = 5;
/*
부모키가 없다. 
super_ssn(상사)은 ssn을 참조하고 있음(fk). 그래서 해당 구문은 ssn = '334455667' 인 직원이 없기 때문에 integrity constraint 위반임.
*/


update department d set d.dname = 'Administration' where d.dnumber = 1;
-- 1 행 업데이트
-- department의 dnumber 속성의 값이 1인 행의 dname의 값이 'Administration'으로 업데이트 된다. 

select * from department;

rollback;


