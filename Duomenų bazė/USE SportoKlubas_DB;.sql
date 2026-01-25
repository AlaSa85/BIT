USE SportoKlubas_DB;

CREATE DATABASE SportoKlubas_DB;

-- Klubo narių informacija--

CREATE TABLE Nariai ( narys_id INT PRIMARY KEY auto_increment,
  vardas VARCHAR(50) NOT NULL,
  pavarde VARCHAR(50) NOT NULL,
  gimimo_data DATE NOT NULL,
  telefonas VARCHAR(15) NOT NULL,
  
  -- Svetimas raktas į NarystesTipai 
  narystes_tipas_id INT NOT NULL,
FOREIGN KEY (narystes_tipas_id) 
REFERENCES NarystesTipai(tipas_id),

  -- Svetimas raktas į Treneriai
  treneris_id INT,
FOREIGN KEY (treneris_id)
REFERENCES Treneriai(treneris_id) );


CREATE TABLE NarystesTipai
  (tipas_id INT PRIMARY KEY AUTO_INCREMENT, 
  pavadinimas VARCHAR(50) NOT NULL,
  kaina DECIMAL(6, 2) NOT NULL );
  
  
CREATE TABLE Treneriai 
  (treneris_id INT PRIMARY KEY
AUTO_INCREMENT,
  vardas VARCHAR(50) NOT NULL,
  pavarde VARCHAR(50) NOT NULL,
  valandinis_ikainis DECIMAL(5, 2) );


CREATE TABLE uzsiemimai
   (uzsiemimas_id INT PRIMARY KEY AUTO_INCREMENT,
   pavadinimas VARCHAR(50) NOT NULL,
   data_laikas DATETIME NOT NULL,
   
   -- Svetimas raktas į Treneriai
   treneris_id INT NOT NULL,
FOREIGN KEY (treneris_id)
REFERENCES Treneriai(treneris_id) );  
  
  
DROP TABLE IF EXISTS Registracija;

CREATE TABLE Registracija


   (narys_id INT NOT NULL,
   uzsiemimas_id INT NOT NULL,
   
 -- Sudėtinis pirminis raktas
PRIMARY KEY (narys_id, uzsiemimas_id),
   
 -- Svetimieji raktai 
FOREIGN KEY (narys_id)
REFERENCES Nariai(narys_id),
FOREIGN KEY (uzsiemimas_id)
REFERENCES Uzsiemimai(uzsiemimas_id) );


INSERT INTO NarystesTipai (pavadinimas, kaina)
VALUES
  ('Auksinė', 49.99 ),
  ('Sidabrinė', 29.99),
  ('Bronzinė', 19.99),
  ('Vienkartinė', 5.00);


SELECT * FROM NarystesTipai;

DELETE FROM NarystesTipai
WHERE tipas_id = 2;


INSERT INTO Treneriai
  (vardas, pavarde, valandinis_ikainis)
VALUES
  ('Jonas', 'Jonaitis', 25.50),
  ('Petras', 'Petraitis', 30.00);

SELECT * FROM Treneriai;

DELETE FROM Treneriai
WHERE treneris_id > 2;


INSERT INTO Nariai
  (vardas, pavarde, gimimo_data, telefonas, narystes_tipas_id)
VALUES
  ('Antanas', 'Antanaitis', '1990-01-01', '860000001', 1),
  ('Lina', 'Linaitė', '1995-05-05', '860000002', 3);

SELECT * FROM nariai;

INSERT INTO uzsiemimai (pavadinimas, data_laikas, treneris_id)
VALUES ('Joga', '2025-12-17 18:00:00', 1);

USE sportoklubas_db;

ALTER TABLE uzsiemimai 
ADD COLUMN trukme_min INT DEFAULT 60;
SELECT * FROM uzsiemimai;

INSERT INTO uzsiemimai (pavadinimas, data_laikas, treneris_id, trukme_min)
VALUES ('Joga', '2025-12-17 18:00:00', 1, 90);
INSERT INTO registracija (narys_id, uzsiemimas_id)
VALUES (1, 1);


SELECT
  nariai.vardas,
  uzsiemimai.pavadinimas AS uzsiemimas
FROM registracija
JOIN nariai
ON registracija.narys_id = nariai.narys_id
JOIN uzsiemimai
ON registracija.uzsiemimas_id = uzsiemimai.uzsiemimas_id;

-- 1. Sutvarkome abonementų galiojimą (pataisytas ID pavadinimas)
UPDATE narystėstipai SET galiojimas_menesiais = 1 WHERE narystės_tipas_id = 1;
UPDATE narystėstipai SET galiojimas_menesiais = 12 WHERE narystės_tipas_id = 2;

-- 2. Sutvarkome narių amžių (uždėjome duomenis visiems 5 nariams)
UPDATE nariai SET amzius = 25 WHERE narys_id = 1;
UPDATE nariai SET amzius = 34 WHERE narys_id = 2;
UPDATE nariai SET amzius = 21 WHERE narys_id = 3;
UPDATE nariai SET amzius = 45 WHERE narys_id = 4;
UPDATE nariai SET amzius = 29 WHERE narys_id = 5;

-- 3. Sutvarkome mokėjimų suvestinę (pataisyta 'm.suma' ir lentelė 'mokėjimai')
CREATE OR REPLACE VIEW nariu_mokejimai_suvestine AS
SELECT n.vardas, n.pavarde, m.suma, m.mokejimo_data
FROM nariai n
JOIN mokėjimai m ON n.narys_id = m.narys_id;

-- 4. Patikriname, ar viskas užsipildė
SELECT * FROM nariu_mokejimai_suvestine;


UPDATE uzsiemimai SET trukme_min = 45 WHERE pavadinimas = 'Pilaatės';
UPDATE uzsiemimai SET trukme_min = 60 WHERE pavadinimas = 'Krepšinis';


SELECT
  nariai.vardas,
  uzsiemimai.pavadinimas AS uzsiemimas
FROM registracija
JOIN nariai
ON registracija.narys_id = nariai.narys_id
JOIN uzsiemimai
ON registracija.uzsiemimas_id = uzsiemimai.uzsiemimas_id;

CREATE TABLE mokėjimai ( mokejimas_id
INT PRIMARY KEY AUTO_INCREMENT,
  narys_id INT NOT NULL,
  suma DECIMAL(7, 2) NOT NULL,
  mokejimo_data DATETIME DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY (narys_id) REFERENCES
Nariai(narys_id) );

-- Bandomieji duomenys( Aantanui ir Linai)
INSERT INTO mokėjimai (narys_id, suma)
VALUES (1, 49.99);

CREATE OR REPLACE VIEW nariu_mokejimai_suvestine AS
SELECT n.vardas, n.pavarde, m.suma, m.mokejimo_data
FROM nariai n
JOIN mokėjimai m ON n.narys_id = m.narys_id;

USE sportoklubas_db;

-- 1. Pridedame amžiaus stulpelį į narių lentelę
ALTER TABLE nariai 
ADD COLUMN amzius INT;

-- 1. Užpildome amžių visiems nariams (pataisytas kodas)
UPDATE nariai SET amzius = 25 WHERE narys_id = 1;
UPDATE nariai SET amzius = 34 WHERE narys_id = 2;
UPDATE nariai SET amzius = 21 WHERE narys_id = 3;
UPDATE nariai SET amzius = 45 WHERE narys_id = 4;
UPDATE nariai SET amzius = 29 WHERE narys_id = 5;


-- 2. Pridedame abonemento galiojimo datą į narystės lentelę
ALTER TABLE narystestipai 
ADD COLUMN galiojimas_menesiais INT;




