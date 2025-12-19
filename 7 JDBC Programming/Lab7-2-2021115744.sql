CREATE OR REPLACE PROCEDURE computeMinHours (
    dnumber IN department.dnumber%TYPE,
    min_hour OUT works_on.hours%TYPE
)
IS
    v_proj_min works_on.hours%TYPE;  -- 각 프로젝트의 최소 시간
BEGIN
    DBMS_OUTPUT.PUT_LINE('received dept no: ' || dnumber);
    DBMS_OUTPUT.PUT_LINE('dept_number   project number    minimum hours');
    DBMS_OUTPUT.PUT_LINE('---------------------------------------------');
    FOR rec IN (
        SELECT w.pno, MIN(w.hours) AS proj_min
        FROM works_on w
        JOIN project p ON p.pnumber = w.pno
        WHERE p.dnum = dnumber
        GROUP BY w.pno
    ) LOOP
        DBMS_OUTPUT.PUT_LINE(dnumber || ' ' || rec.pno|| ' ' || rec.proj_min);
    END LOOP;

    -- 부서 전체 프로젝트 중 최솟값 계산
    SELECT MIN(w.hours)
    INTO min_hour
    FROM works_on w
    JOIN project p ON p.pnumber = w.pno
    WHERE p.dnum = dnumber;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        min_hour := NULL;
        DBMS_OUTPUT.PUT_LINE('No project data for department ' || dnumber);
END;
/




SET SERVEROUTPUT ON;

DECLARE
    MinHours NUMBER := 1000000;
    v_min works_on.hours%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('ComputeMinHours procedure invoked.');
    computeMinHours(1, v_min);
    DBMS_OUTPUT.PUT_LINE('calculated min hours: ' || v_min);
END;
/

DECLARE
    MinHours NUMBER := 1000000;
    v_min works_on.hours%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('ComputeMinHours procedure invoked.');
    computeMinHours(4, v_min);
    DBMS_OUTPUT.PUT_LINE('calculated min hours: ' || v_min);
END;
/

DECLARE
    MinHours NUMBER := 1000000;
    v_min works_on.hours%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('ComputeMinHours procedure invoked.');
    computeMinHours(5, v_min);
    DBMS_OUTPUT.PUT_LINE('calculated min hours: ' || v_min);
END;
/