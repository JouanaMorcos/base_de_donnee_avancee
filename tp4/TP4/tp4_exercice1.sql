SET SERVEROUTPUT ON;

-- Question 1
DECLARE
    v_a NUMBER;
    v_b NUMBER;
BEGIN
    v_a := &a;
    v_b := &b;
    DBMS_OUTPUT.PUT_LINE('Somme : ' || (v_a + v_b));
END;
/

-- Question 2
DECLARE
    v_n NUMBER;
BEGIN
    v_n := &n;
    FOR i IN 1..10 LOOP
        DBMS_OUTPUT.PUT_LINE(v_n || ' x ' || i || ' = ' || (v_n * i));
    END LOOP;
END;
/

-- Question 3
CREATE OR REPLACE FUNCTION puissance(x IN NUMBER, n IN NUMBER) RETURN NUMBER IS
BEGIN
    IF n = 0 THEN
        RETURN 1;
    ELSE
        RETURN x * puissance(x, n - 1);
    END IF;
END;
/

BEGIN
    DBMS_OUTPUT.PUT_LINE('2^10 = ' || puissance(2, 10));
END;
/

-- Question 4
CREATE TABLE resultatFactoriel (
    nombre     NUMBER(10),
    factoriel  NUMBER(20)
);

DECLARE
    v_n      NUMBER;
    v_result NUMBER := 1;
BEGIN
    v_n := &n;
    FOR i IN 1..v_n LOOP
        v_result := v_result * i;
    END LOOP;
    INSERT INTO resultatFactoriel VALUES (v_n, v_result);
    DBMS_OUTPUT.PUT_LINE(v_n || '! = ' || v_result);
END;
/

-- Question 5
CREATE TABLE resultatsFactoriels (
    nombre     NUMBER(10),
    factoriel  NUMBER(20)
);

DECLARE
    v_result NUMBER;
BEGIN
    FOR n IN 1..20 LOOP
        v_result := 1;
        FOR i IN 1..n LOOP
            v_result := v_result * i;
        END LOOP;
        INSERT INTO resultatsFactoriels VALUES (n, v_result);
        DBMS_OUTPUT.PUT_LINE(n || '! = ' || v_result);
    END LOOP;
END;
/

SELECT * FROM resultatsFactoriels;
