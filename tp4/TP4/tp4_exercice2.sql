SET SERVEROUTPUT ON;

CREATE TABLE emp (
    matr    NUMBER(10)    NOT NULL,
    nom     VARCHAR2(50)  NOT NULL,
    sal     NUMBER(7,2),
    adresse VARCHAR2(96),
    dep     NUMBER(10)    NOT NULL,
    CONSTRAINT emp_pk PRIMARY KEY (matr)
);

INSERT INTO emp VALUES (1, 'Alice',  3000, '10 rue de la Paix',       92000);
INSERT INTO emp VALUES (2, 'Bob',    2200, '5 avenue Victor Hugo',     75000);
INSERT INTO emp VALUES (3, 'Claire', 2800, '8 boulevard Haussmann',    92000);
INSERT INTO emp VALUES (4, 'David',  NULL, '3 rue du Commerce',        10);
COMMIT;

-- Question 1
DECLARE
    v_employe emp%ROWTYPE;
BEGIN
    v_employe.matr    := 4;
    v_employe.nom     := 'Youcef';
    v_employe.sal     := 2500;
    v_employe.adresse := 'avenue de la Republique';
    v_employe.dep     := 92002;
    INSERT INTO emp VALUES v_employe;
END;
/

-- Question 2
DECLARE
    v_nb_lignes NUMBER;
BEGIN
    DELETE FROM emp WHERE dep = 10;
    v_nb_lignes := SQL%ROWCOUNT;
    DBMS_OUTPUT.PUT_LINE('v_nb_lignes : ' || v_nb_lignes);
END;
/

-- Question 3
DECLARE
    v_salaire emp.sal%TYPE;
    v_total   emp.sal%TYPE := 0;
    CURSOR c_salaires IS
        SELECT sal FROM emp;
BEGIN
    OPEN c_salaires;
    LOOP
        FETCH c_salaires INTO v_salaire;
        EXIT WHEN c_salaires%NOTFOUND;
        IF v_salaire IS NOT NULL THEN
            v_total := v_total + v_salaire;
        END IF;
    END LOOP;
    CLOSE c_salaires;
    DBMS_OUTPUT.PUT_LINE('total : ' || v_total);
END;
/

-- Question 4
DECLARE
    v_salaire emp.sal%TYPE;
    v_total   emp.sal%TYPE := 0;
    v_nb      NUMBER := 0;
    CURSOR c_salaires IS
        SELECT sal FROM emp;
BEGIN
    OPEN c_salaires;
    LOOP
        FETCH c_salaires INTO v_salaire;
        EXIT WHEN c_salaires%NOTFOUND;
        IF v_salaire IS NOT NULL THEN
            v_total := v_total + v_salaire;
            v_nb    := v_nb + 1;
        END IF;
    END LOOP;
    CLOSE c_salaires;
    DBMS_OUTPUT.PUT_LINE('moyenne : ' || (v_total / v_nb));
END;
/

-- Question 5 : somme avec FOR IN
DECLARE
    v_total emp.sal%TYPE := 0;
    CURSOR c_salaires IS
        SELECT sal FROM emp;
BEGIN
    FOR v_ligne IN c_salaires LOOP
        IF v_ligne.sal IS NOT NULL THEN
            v_total := v_total + v_ligne.sal;
        END IF;
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('total : ' || v_total);
END;
/

-- Question 5 : moyenne avec FOR IN
DECLARE
    v_total emp.sal%TYPE := 0;
    v_nb    NUMBER := 0;
    CURSOR c_salaires IS
        SELECT sal FROM emp;
BEGIN
    FOR v_ligne IN c_salaires LOOP
        IF v_ligne.sal IS NOT NULL THEN
            v_total := v_total + v_ligne.sal;
            v_nb    := v_nb + 1;
        END IF;
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('moyenne : ' || (v_total / v_nb));
END;
/

-- Question 6
DECLARE
    CURSOR c(p_dep emp.dep%TYPE) IS
        SELECT dep, nom FROM emp WHERE dep = p_dep;
BEGIN
    FOR v_employe IN c(92000) LOOP
        DBMS_OUTPUT.PUT_LINE('Dep 1 : ' || v_employe.nom);
    END LOOP;
    FOR v_employe IN c(75000) LOOP
        DBMS_OUTPUT.PUT_LINE('Dep 2 : ' || v_employe.nom);
    END LOOP;
END;
/
