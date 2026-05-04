CREATE DATABASE E_Sports_Management;
USE E_Sports_Management;

CREATE TABLE teams(
	id_team INT NOT NULL PRIMARY KEY,
    name_team VARCHAR(255) NOT NULL UNIQUE,
    nation VARCHAR(255) NOT NULL,
    owners VARCHAR(255) ,
    year_establishment DATE
);

CREATE TABLE players(
	id_player INT NOT NULL PRIMARY KEY,
	name_player VARCHAR(55) ,
	nick_name VARCHAR(55) NOT NULL UNIQUE,
	player_position	VARCHAR(55) NOT NULL UNIQUE,
	salary DECIMAL(20,5) CHECK(salary >= 0),
	id_team INT,
	CONSTRAINT FOREIGN KEY (id_team) REFERENCES teams(id_team)
);

CREATE TABLE matchs(
	id_match VARCHAR(6) NOT NULL PRIMARY KEY,
    time_start DATETIME DEFAULT CURRENT_TIMESTAMP,
    result VARCHAR(20) NOT NULL ,
    id_team INT,
    CONSTRAINT FOREIGN KEY (id_team) REFERENCES teams(id_team)
);

CREATE TABLE match_statistic(
	kills INT DEFAULT 0,
    deaths INT DEFAULT 0,
    assists INT DEFAULT 0,
    id_match VARCHAR(6),
    CONSTRAINT FOREIGN KEY (id_match) REFERENCES matchs(id_match)
);

ALTER TABLE matchs
ADD prize INT;

ALTER TABLE teams
CHANGE nation area_ VARCHAR(55);

DROP TABLE match_statistic;
DROP TABLE matchs;

INSERT INTO teams
VALUE(1, 'T1' , 'HAN QUOC' , NULL, '2011-5-20'),
(2, 'Gen.G' , 'HAN QUOC' , NULL, '2011-5-20'),
(3, 'GAM Esports' , 'VIET NAM' , NULL, '2011-5-20'),
(4, 'Isurus' , 'MY-LA-TINH' , NULL, '2011-5-20'),
(5, 'Clond9' , 'BAC MY' , NULL, '2011-5-20');

INSERT INTO players
VALUE(1, NULL, 'Doran', 'TOP', 100000000, 1),
(2, NULL, 'Oner', 'Jungle', 120000000, 1),
(3, NULL, 'Faker', 'Mid', 200000000, 1),
(4, NULL, 'Peyz', 'ADC', 130000000, 1),
(5, NULL, 'Keria', 'Support', 150000000, 1);

INSERT INTO matchs (id_match, result, id_team, prize)
VALUE('MS_007', '3-1', 1, 50000000 ),
('MS_002', '3-2', 2, 33000000 ),
('MS_003', '0-3', 3, 20000000 ),
('MS_004', '1-3', 4, 15000000 ),
('MS_005', '3-1', 5, 25000000 );


INSERT INTO match_statistic
VALUE( 5,2 ,3 ,'MS_007'),
( 0,2 ,3 ,'MS_007'),
( 1,0 ,3 ,'MS_007'),
( 3,2 ,0 ,'MS_007'),
( 2,3 ,3 ,'MS_007');

UPDATE players
SET salary = salary * 1.2
WHERE player_position = 'Jungler';

SET SQL_SAFE_UPDATES = 0;

DELETE FROM teams
WHERE owners IS NULL;

SELECT *
FROM players 
WHERE salary >= 50000000 AND salary <= 150000000;

SELECT *
FROM  matchs
WHERE id_match = 'MS_007';