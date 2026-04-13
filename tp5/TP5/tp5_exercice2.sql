-- Creation des tables
CREATE TABLE vol (
    idVol                 VARCHAR2(44),
    capaciteVol           NUMBER(10),
    nbrPlacesReserveesVol NUMBER(10)
);

CREATE TABLE client (
    idClient                 VARCHAR2(44),
    prenomClient             VARCHAR2(11),
    nbrPlacesReserveesCleint NUMBER(10)
);

-- Insertion des donnees initiales
INSERT INTO vol    VALUES ('V001', 10, 0);
INSERT INTO client VALUES ('C001', 'Alice', 0);
INSERT INTO client VALUES ('C002', 'Bob',   0);
COMMIT;

-- Question 1 : isolation
-- S1/T1 : on fait une reservation sans commiter
UPDATE vol    SET nbrPlacesReserveesVol     = nbrPlacesReserveesVol     + 2 WHERE idVol    = 'V001';
UPDATE client SET nbrPlacesReserveesCleint = nbrPlacesReserveesCleint + 2 WHERE idClient = 'C001';

-- S2/T2 : les modifs de T1 sont invisibles
SELECT * FROM vol;
SELECT * FROM client;

-- Question 2 : COMMIT et ROLLBACK
-- S1/T1 : on annule
ROLLBACK;

-- S1/T1 : on refait et on commite
UPDATE vol    SET nbrPlacesReserveesVol     = nbrPlacesReserveesVol     + 2 WHERE idVol    = 'V001';
UPDATE client SET nbrPlacesReserveesCleint = nbrPlacesReserveesCleint + 2 WHERE idClient = 'C001';
COMMIT;

-- apres le commit, T2 voit les modifications => READ COMMITTED
SELECT * FROM vol;
SELECT * FROM client;

-- Question 3 : mises a jour perdues (READ COMMITTED)
UPDATE vol    SET nbrPlacesReserveesVol     = 0 WHERE idVol    = 'V001';
UPDATE client SET nbrPlacesReserveesCleint = 0 WHERE idClient = 'C001';
UPDATE client SET nbrPlacesReserveesCleint = 0 WHERE idClient = 'C002';
COMMIT;

-- S1/T1 : lecture puis mise a jour de 2 billets
SELECT nbrPlacesReserveesVol FROM vol WHERE idVol = 'V001';       -- lit 0
UPDATE vol    SET nbrPlacesReserveesVol     = 0 + 2 WHERE idVol    = 'V001';
UPDATE client SET nbrPlacesReserveesCleint = 0 + 2 WHERE idClient = 'C001';
COMMIT;

-- S2/T2 : avait lu 0 avant le commit de T1, ecrase donc la valeur
UPDATE vol    SET nbrPlacesReserveesVol     = 0 + 3 WHERE idVol    = 'V001';
UPDATE client SET nbrPlacesReserveesCleint = 0 + 3 WHERE idClient = 'C002';
COMMIT;

-- le vol affiche 3 au lieu de 5 => mise a jour perdue
SELECT * FROM vol;
SELECT * FROM client;

-- Question 4 : mode SERIALIZABLE
UPDATE vol    SET nbrPlacesReserveesVol     = 0 WHERE idVol    = 'V001';
UPDATE client SET nbrPlacesReserveesCleint = 0 WHERE idClient = 'C001';
UPDATE client SET nbrPlacesReserveesCleint = 0 WHERE idClient = 'C002';
COMMIT;

SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;

-- S1/T1
SELECT nbrPlacesReserveesVol FROM vol WHERE idVol = 'V001';
UPDATE vol    SET nbrPlacesReserveesVol     = 0 + 2 WHERE idVol    = 'V001';
UPDATE client SET nbrPlacesReserveesCleint = 0 + 2 WHERE idClient = 'C001';
COMMIT;

-- S2/T2 : Oracle rejette cette transaction => ORA-08177
UPDATE vol    SET nbrPlacesReserveesVol     = 0 + 3 WHERE idVol    = 'V001';
UPDATE client SET nbrPlacesReserveesCleint = 0 + 3 WHERE idClient = 'C002';
COMMIT;

-- Question 5 : execution concurrente du cours r1(d) w2(d) w2(d') C2 w1(d') C1
UPDATE vol SET nbrPlacesReserveesVol = 0 WHERE idVol = 'V001';
COMMIT;

-- S1/T1 : r1(d)
SELECT nbrPlacesReserveesVol FROM vol WHERE idVol = 'V001';

-- S2/T2 : w2(d) puis w2(d') puis C2
UPDATE vol SET nbrPlacesReserveesVol = 5 WHERE idVol = 'V001';
UPDATE vol SET nbrPlacesReserveesVol = 8 WHERE idVol = 'V001';
COMMIT;

-- S1/T1 : w1(d') puis C1 => ecrase le commit de T2
UPDATE vol SET nbrPlacesReserveesVol = 3 WHERE idVol = 'V001';
COMMIT;

SELECT * FROM vol;
-- resultat : 3, la valeur 8 de T2 a ete ecrasee

-- Conclusion : Oracle utilise MVCC et non le verrouillage a deux phases (2PL) du cours.
-- En READ COMMITTED les lecteurs et ecrivains ne se bloquent pas => mises a jour perdues possibles.
-- En SERIALIZABLE Oracle rejette les transactions en conflit plutot que de les bloquer.
