
CREATE DATABASE IF NOT EXISTS lakoga_db CHARACTER SET utf8mb4 COLLATE utf8mb4_romanian_ci;
USE lakoga_db;

CREATE TABLE IF NOT EXISTS rezervari (
  id              INT AUTO_INCREMENT PRIMARY KEY,
  nume            VARCHAR(100) NOT NULL,
  telefon         VARCHAR(20)  NOT NULL,
  email           VARCHAR(150) DEFAULT NULL,
  data_rezervare  DATE         NOT NULL,
  ora             VARCHAR(10)  NOT NULL,
  nr_persoane     VARCHAR(20)  NOT NULL,
  zona            VARCHAR(50)  DEFAULT 'orice',
  mentiuni        TEXT         DEFAULT NULL,
  status          ENUM('in_asteptare','confirmata','anulata') DEFAULT 'in_asteptare',
  data_creare     DATETIME     DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS mesaje_contact (
  id             INT AUTO_INCREMENT PRIMARY KEY,
  nume           VARCHAR(100) NOT NULL,
  email          VARCHAR(150) NOT NULL,
  subiect        VARCHAR(100) DEFAULT 'general',
  mesaj          TEXT         NOT NULL,
  citit          TINYINT(1)   DEFAULT 0,
  data_trimitere DATETIME     DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


INSERT INTO rezervari (nume, telefon, email, data_rezervare, ora, nr_persoane, zona)
VALUES
  ('Maria Ionescu',  '0721111111', 'maria@test.ro', CURDATE() + INTERVAL 1 DAY, '19:00', '2', 'terasa'),
  ('Andrei Popa',    '0732222222', NULL,            CURDATE() + INTERVAL 2 DAY, '13:00', '4', 'interior'),
  ('Elena Dumitrescu','0743333333','elena@test.ro', CURDATE() + INTERVAL 3 DAY, '20:00', '6', 'privat');
