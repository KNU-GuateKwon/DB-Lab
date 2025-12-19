SELECT d.Dname, COUNT(*) AS nemps
FROM employee e
JOIN department d ON e.Dno = d.Dnumber
GROUP BY d.Dnumber, d.Dname
HAVING MAX(e.Salary) BETWEEN 30000 AND 50000
ORDER BY nemps DESC;

select d.dnumber, d.dname, count(*) as femalenum
from employee e left join department d on e.dno = d.dnumber
where e.salary > 50000
and e.sex = 'F'
group by d.dnumber, d.dname
order by d.dname asc;


select e.fname, e.lname, e.salary
from employee e
where e.sex = 'M' and not exists (
(select p.pnumber
from project p
where dnum = 1)
minus
(select w.pno
from works_on w
where e.ssn = w.essn))
order by e.salary asc;


select e.dno, e.fname, e.lname
from employee e join employee e2 on e.ssn = e2.super_ssn
where not exists 
(select 1
from dependent d where e.ssn = d.essn);


select d.dname, e.fname, e.lname, e.salary
from employee e 
join department d on e.dno = d.dnumber
where e.dno in (
    select dno
    from employee
    where salary = (
        select max(salary)
        from employee
    )
);


select e.lname, e.fname
from employee e
where e.sex = 'M'
and e.super_ssn in (
select ssn
from employee
where super_ssn = '888665555'
);


select e.lname, e.fname, e.address, e.salary
from employee e
where e.salary >= 2000
or e.salary > (
select avg(salary)
from employee);


create view dept_summary(d, c, mn_s, mx_s, avg_s, STD_s, total_s) as
select dno, count(*) as nemps, min(salary), max(salary),
round(avg(salary), 2), round(stddev(salary), 1), sum(salary)
from employee
group by dno
order by nemps;

select *
from dept_summary
where d = 4;
/*
d   c   mn_s    mx_s    avg_s   STD_s   total_s
4	3	25000	43000	31000	10392.3	93000
*/

select d, c, avg_s
from dept_summary
where avg_s between 10000 and 40000;
/*
d   c   avg_s
4	3	31000
5	4	33250
*/

select d, mn_s, avg_s mx_s
from dept_summary
where avg_s > (select avg_s from dept_summary where d = 4)
order by avg_s desc;
/*
d   mn_s    avg_s
1	55000	55000
5	25000	33250
*/

update dept_summary
set d = 4
where d = 5;
/*
명령의 101 행에서 시작하는 중 오류 발생 -
update dept_summary
set d = 4
where d = 5
오류 발생 명령행: 101 열: 8
오류 보고 -
SQL 오류: ORA-01732: 뷰에 대한 데이터 조작이 부적합합니다

https://docs.oracle.com/error-help/db/ora-01732/01732. 00000 -  "data manipulation operation not legal on this view"
*Cause:    An attempt was made to use an UPDATE, INSERT, or DELETE
           statement on a view that contains expressions or functions or
           was derived from more than one table. If a join operation was
           used to create the view or the view contains virtual columns
           derived from functions or expressions, then the view may only
           be queried.
*Action:   UPDATE, INSERT, or DELETE rows in the base tables
           instead and restrict the operations on the view to queries.

More Details :
https://docs.oracle.com/error-help/db/ora-01732/
*/

delete from dept_summary
where c between 1 and 5;
/*
명령의 127 행에서 시작하는 중 오류 발생 -
delete from dept_summary
where c between 1 and 5
오류 발생 명령행: 127 열: 13
오류 보고 -
SQL 오류: ORA-01732: 뷰에 대한 데이터 조작이 부적합합니다

https://docs.oracle.com/error-help/db/ora-01732/01732. 00000 -  "data manipulation operation not legal on this view"
*Cause:    An attempt was made to use an UPDATE, INSERT, or DELETE
           statement on a view that contains expressions or functions or
           was derived from more than one table. If a join operation was
           used to create the view or the view contains virtual columns
           derived from functions or expressions, then the view may only
           be queried.
*Action:   UPDATE, INSERT, or DELETE rows in the base tables
           instead and restrict the operations on the view to queries.

More Details :
https://docs.oracle.com/error-help/db/ora-01732/
*/

SET SERVEROUTPUT ON;

CREATE OR REPLACE TRIGGER salary_violation
BEFORE INSERT OR UPDATE OF salary ON employee
FOR EACH ROW
WHEN (new.salary > 200000) -- WHEN 절에서는 콜론(:)이 없습니다.
DECLARE
  v_error_message VARCHAR2(200);
BEGIN
  v_error_message :=
      'Old salary: ' || NVL(:old.salary, 0) || CHR(10) ||
      '[ALERT] New salary: ' || :new.salary || CHR(10) ||
      'Salary difference: ' || (:new.salary - NVL(:old.salary, 0));

  dbms_output.put_line(v_error_message);
  
  raise_application_error(-20001, v_error_message);
END;
/
     
ALTER TRIGGER salary_violation ENABLE;

UPDATE employee
SET salary = Salary * 3
WHERE ssn = '888665555';