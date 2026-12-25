CREATE DATABASE db_posyandu;
USE db_posyandu;

CREATE TABLE balita (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nama VARCHAR(100) NOT NULL,
  tgl_lahir DATE NOT NULL,
  jk ENUM('L','P') NOT NULL,
  nama_ibu VARCHAR(100) NOT NULL
);

CREATE TABLE kader (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nama VARCHAR(100) NOT NULL,
  no_hp VARCHAR(20) NOT NULL
);

CREATE TABLE penimbangan (
  id INT AUTO_INCREMENT PRIMARY KEY,
  id_balita INT NOT NULL,
  id_kader INT NOT NULL,
  tanggal DATE NOT NULL,
  berat DECIMAL(5,2) NOT NULL,
  tinggi DECIMAL(5,2) NOT NULL,
  FOREIGN KEY (id_balita) REFERENCES balita(id),
  FOREIGN KEY (id_kader) REFERENCES kader(id)
);

CREATE TABLE imunisasi (
  id INT AUTO_INCREMENT PRIMARY KEY,
  id_balita INT NOT NULL,
  vaksin VARCHAR(50) NOT NULL,
  tanggal DATE NOT NULL,
  FOREIGN KEY (id_balita) REFERENCES balita(id)
);

CREATE USER 'posyandu'@'localhost' IDENTIFIED BY 'posyandu123';
GRANT ALL PRIVILEGES ON db_posyandu.* TO 'posyandu'@'localhost';