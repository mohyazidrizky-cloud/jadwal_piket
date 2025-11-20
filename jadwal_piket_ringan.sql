-- Database: jadwal_piket_ringan
CREATE DATABASE IF NOT EXISTS jadwal_piket_ringan DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE jadwal_piket_ringan;

-- tabel siswa
CREATE TABLE IF NOT EXISTS siswa (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nama VARCHAR(255) NOT NULL,
  nis VARCHAR(50),
  kelas_id INT DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- tabel kelas
CREATE TABLE IF NOT EXISTS kelas (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nama VARCHAR(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- tabel jadwal_piket
CREATE TABLE IF NOT EXISTS jadwal_piket (
  id INT AUTO_INCREMENT PRIMARY KEY,
  hari VARCHAR(50) NOT NULL,
  nama_siswa1 VARCHAR(255),
  nama_siswa2 VARCHAR(255),
  nama_siswa3 VARCHAR(255),
  nama_siswa4 VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- contoh data
INSERT INTO kelas (nama) VALUES ('X-1'),('X-2'),('XI-1');
INSERT INTO siswa (nama, nis, kelas_id) VALUES 
('Ani','1001',1),
('Budi','1002',1),
('Cici','1003',2),
('Dedi','1004',3);

INSERT INTO jadwal_piket (hari, nama_siswa1, nama_siswa2, nama_siswa3, nama_siswa4) VALUES
('Senin','Ani','Budi','Cici','Dedi'),
('Selasa','','','',''),
('Rabu','','','','');

-- Tabel kelompok
CREATE TABLE IF NOT EXISTS kelompok (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nama VARCHAR(255) NOT NULL,
  deskripsi TEXT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabel kelompok_siswa (tabel perantara untuk relasi many-to-many antara kelompok dan siswa)
CREATE TABLE IF NOT EXISTS kelompok_siswa (
  kelompok_id INT NOT NULL,
  siswa_id INT NOT NULL,
  PRIMARY KEY (kelompok_id, siswa_id),
  FOREIGN KEY (kelompok_id) REFERENCES kelompok(id) ON DELETE CASCADE,
  FOREIGN KEY (siswa_id) REFERENCES siswa(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Contoh data untuk tabel kelompok
INSERT INTO kelompok (nama, deskripsi) VALUES 
('Kelompok A', 'Kelompok untuk membersihkan ruang kelas'),
('Kelompok B', 'Kelompok untuk membersihkan halaman'),
('Kelompok C', 'Kelompok untuk membersihkan toilet');

-- Contoh data untuk tabel kelompok_siswa
INSERT INTO kelompok_siswa (kelompok_id, siswa_id) VALUES 
(1, 1),  -- Ani di Kelompok A
(1, 2),  -- Budi di Kelompok A
(2, 3),  -- Cici di Kelompok B
(2, 4),  -- Dedi di Kelompok B
(3, 1),  -- Ani juga di Kelompok C
(3, 3);  -- Cici juga di Kelompok C