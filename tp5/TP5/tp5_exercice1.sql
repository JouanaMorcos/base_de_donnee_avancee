SET AUTOCOMMIT OFF;

-- Question 1
CREATE TABLE transaction (
    idTransaction   VARCHAR2(44),
    valTransaction  NUMBER(10)
);

-- Question 2
INSERT INTO transaction VALUES ('T001', 100);
INSERT INTO transaction VALUES ('T002', 200);
INSERT INTO transaction VALUES ('T003', 300);

UPDATE transaction SET valTransaction = 999 WHERE idTransaction = 'T001';
DELETE FROM transaction WHERE idTransaction = 'T002';

ROLLBACK;

SELECT * FROM transaction;

-- Question 3
INSERT INTO transaction VALUES ('T001', 100);
INSERT INTO transaction VALUES ('T002', 200);

quit;
-- Oracle fait un ROLLBACK implicite, les donnees ne sont pas sauvegardees

-- Question 4
INSERT INTO transaction VALUES ('T010', 500);
INSERT INTO transaction VALUES ('T011', 600);

-- fermeture brutale => ROLLBACK implicite, les donnees sont perdues

-- Question 5
INSERT INTO transaction VALUES ('T020', 700);

ALTER TABLE transaction ADD val2transaction NUMBER(10);
-- le DDL provoque un COMMIT implicite avant de s'executer
-- donc les insertions sont validees, le ROLLBACK n'a aucun effet

ROLLBACK;
SELECT * FROM transaction;

-- Question 6
-- SESSION : connexion active entre un utilisateur et Oracle
--           une session peut contenir plusieurs transactions en serie
--
-- TRANSACTION : suite d'operations LMD traitee comme une unite atomique
--               commence apres le dernier COMMIT/ROLLBACK
--
-- COMMIT  : valide les modifications de facon definitive (durabilite)
-- ROLLBACK : annule toutes les modifications depuis le dernier COMMIT
