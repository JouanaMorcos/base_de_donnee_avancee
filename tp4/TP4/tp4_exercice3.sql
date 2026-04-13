SET SERVEROUTPUT ON;

-- specification du package
CREATE OR REPLACE PACKAGE gestion_clients AS
    PROCEDURE ajouterClient(p_matr IN emp.matr%TYPE,
                            p_nom  IN emp.nom%TYPE,
                            p_sal  IN emp.sal%TYPE,
                            p_adr  IN emp.adresse%TYPE,
                            p_dep  IN emp.dep%TYPE);

    PROCEDURE ajouterClient(p_employe IN emp%ROWTYPE);
END gestion_clients;
/

-- implementation du package
CREATE OR REPLACE PACKAGE BODY gestion_clients AS

    PROCEDURE ajouterClient(p_matr IN emp.matr%TYPE,
                            p_nom  IN emp.nom%TYPE,
                            p_sal  IN emp.sal%TYPE,
                            p_adr  IN emp.adresse%TYPE,
                            p_dep  IN emp.dep%TYPE) IS
    BEGIN
        INSERT INTO emp(matr, nom, sal, adresse, dep)
        VALUES (p_matr, p_nom, p_sal, p_adr, p_dep);
        DBMS_OUTPUT.PUT_LINE('Client ' || p_nom || ' ajoute.');
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            DBMS_OUTPUT.PUT_LINE('Erreur : le matricule ' || p_matr || ' existe deja.');
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erreur inattendue : ' || SQLERRM);
    END ajouterClient;

    PROCEDURE ajouterClient(p_employe IN emp%ROWTYPE) IS
    BEGIN
        INSERT INTO emp VALUES p_employe;
        DBMS_OUTPUT.PUT_LINE('Client ' || p_employe.nom || ' ajoute.');
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            DBMS_OUTPUT.PUT_LINE('Erreur : le matricule ' || p_employe.matr || ' existe deja.');
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erreur inattendue : ' || SQLERRM);
    END ajouterClient;

END gestion_clients;
/

-- tests
BEGIN
    gestion_clients.ajouterClient(10, 'Marie', 3200, '12 rue Voltaire', 75000);
END;
/

DECLARE
    v_emp emp%ROWTYPE;
BEGIN
    v_emp.matr    := 11;
    v_emp.nom     := 'Paul';
    v_emp.sal     := 2900;
    v_emp.adresse := '7 avenue Foch';
    v_emp.dep     := 92000;
    gestion_clients.ajouterClient(v_emp);
END;
/

-- test avec un matricule deja existant => exception DUP_VAL_ON_INDEX
BEGIN
    gestion_clients.ajouterClient(10, 'Doublon', 1000, 'quelque part', 75000);
END;
/

SELECT * FROM emp;
