-- Pelatihan MySQL | Data fiktif. Gunakan hanya di server latihan lokal.
-- Buat struktur dan isi sekaligus. Nama database harus belum dipakai.
-- Pilih hanya satu berkas. Jalankan sekali dan berhenti pada kesalahan pertama.
-- Jika INSERT gagal, jalankan ROLLBACK di sesi yang sama sebelum memeriksa penyebabnya.

CREATE DATABASE db_proyek_pajak CHARACTER SET utf8mb4;
USE db_proyek_pajak;

CREATE TABLE db_proyek_pajak.wajib_pajak (
  npwp VARCHAR(30) PRIMARY KEY,
  nama_wp VARCHAR(200) NOT NULL,
  jalan VARCHAR(200),
  kppadm CHAR(3) NOT NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'AKTIF'
) ENGINE=InnoDB;

CREATE TABLE db_proyek_pajak.master_map (
  idmap INT UNSIGNED PRIMARY KEY,
  kdmap CHAR(6) NOT NULL,
  kjs CHAR(3) NOT NULL,
  UNIQUE (kdmap, kjs)
) ENGINE=InnoDB;

CREATE TABLE db_proyek_pajak.master_bank (
  idbank INT UNSIGNED PRIMARY KEY,
  nama_bank VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE db_proyek_pajak.setoran_pajak (
  ntpn VARCHAR(32) PRIMARY KEY,
  npwp VARCHAR(30) NOT NULL,
  idmap INT UNSIGNED NOT NULL,
  idbank INT UNSIGNED NOT NULL,
  tgl_setor DATE NOT NULL,
  jml_setor DECIMAL(15,2) NOT NULL,
  CHECK (jml_setor > 0),
  FOREIGN KEY (npwp) REFERENCES wajib_pajak(npwp),
  FOREIGN KEY (idmap) REFERENCES master_map(idmap),
  FOREIGN KEY (idbank) REFERENCES master_bank(idbank),
  INDEX idx_tanggal (tgl_setor)
) ENGINE=InnoDB;

START TRANSACTION;
INSERT INTO db_proyek_pajak.wajib_pajak (npwp, nama_wp, jalan, kppadm) VALUES
  ('001', 'Ahmad', 'Jl. Disana', '421'),
  ('002', 'Doni', 'Jl. Buntu', '421'),
  ('003', 'Rizki', 'Jl. Damai', '422'),
  ('004', 'Ulfah', NULL, '422'),
  ('005', 'Maya', 'Jl. Merpati', '421'),
  ('006', 'Dimas', 'Jl. Anggrek', '421'),
  ('007', 'Sari', 'Jl. Cendana', '422'),
  ('008', 'Ilham', 'Jl. Ambon', '421'),
  ('009', 'Titi', 'Jl. Rajawali', '423'),
  ('010', 'Tono', 'Jl. Kenari', '423'),
  ('011', 'Deni', 'Jl. Cempaka', '422'),
  ('012', 'Diana', 'Jl. Melati', '421'),
  ('013', 'Siti', 'Jl. Dahlia', '422'),
  ('014', 'Arif', 'Jl. Pucuk', '423'),
  ('015', 'Lia', 'Jl. Tanjung', '423');

INSERT INTO db_proyek_pajak.master_map (idmap, kdmap, kjs) VALUES
  ('1', '411124', '104'),
  ('2', '411124', '100'),
  ('3', '411128', '100'),
  ('4', '411121', '100'),
  ('5', '411126', '403');

INSERT INTO db_proyek_pajak.master_bank (idbank, nama_bank) VALUES
  ('1', 'Mandiri'),
  ('2', 'BCA'),
  ('3', 'BSI'),
  ('4', 'BRI');

INSERT INTO db_proyek_pajak.setoran_pajak (ntpn, npwp, idmap, idbank, tgl_setor, jml_setor) VALUES
  ('NTPN-001', '001', '1', '1', '2024-05-09', '45319422.00'),
  ('NTPN-002', '001', '2', '2', '2024-05-10', '20685181.00'),
  ('NTPN-003', '002', '1', '1', '2024-05-11', '48933814.00'),
  ('NTPN-004', '003', '3', '3', '2024-05-12', '25207841.00'),
  ('NTPN-005', '005', '4', '4', '2024-01-01', '35000000.00'),
  ('NTPN-006', '005', '1', '1', '2024-12-31', '45000000.00'),
  ('NTPN-007', '006', '3', '3', '2024-02-07', '23000000.00'),
  ('NTPN-008', '006', '2', '1', '2024-09-21', '37000000.00'),
  ('NTPN-009', '007', '1', '2', '2024-03-10', '42000000.00'),
  ('NTPN-010', '007', '3', '4', '2024-09-18', '18000000.00'),
  ('NTPN-011', '008', '5', '2', '2024-05-11', '30000000.00'),
  ('NTPN-012', '008', '1', '3', '2024-12-09', '24000000.00'),
  ('NTPN-013', '009', '3', '1', '2024-04-19', '17500000.00'),
  ('NTPN-014', '009', '4', '3', '2024-11-12', '26500000.00'),
  ('NTPN-015', '010', '1', '4', '2024-06-30', '28000000.00'),
  ('NTPN-016', '010', '2', '3', '2024-11-15', '12000000.00'),
  ('NTPN-017', '011', '4', '2', '2024-02-29', '22000000.00'),
  ('NTPN-018', '011', '5', '4', '2024-07-11', '15000000.00'),
  ('NTPN-019', '012', '2', '3', '2024-07-12', '20000000.00'),
  ('NTPN-020', '012', '4', '2', '2024-09-14', '12000000.00'),
  ('NTPN-021', '013', '1', '1', '2024-03-09', '23000000.00'),
  ('NTPN-022', '013', '1', '2', '2024-10-17', '9000000.00'),
  ('NTPN-023', '014', '2', '1', '2024-03-21', '8000000.00'),
  ('NTPN-024', '014', '1', '1', '2024-12-20', '10000000.00'),
  ('NTPN-025', '015', '5', '4', '2023-12-31', '95000000.00'),
  ('NTPN-026', '015', '1', '3', '2025-01-01', '76000000.00'),
  ('NTPN-027', '001', '1', '2', '2023-11-10', '19500000.00'),
  ('NTPN-028', '008', '2', '1', '2023-02-16', '50000000.00'),
  ('NTPN-029', '003', '5', '3', '2025-04-14', '34000000.00'),
  ('NTPN-030', '014', '4', '4', '2025-05-09', '93000000.00');
COMMIT;

SELECT DATABASE() AS basis_data,
       COUNT(*) AS jumlah_bukti,
       COUNT(DISTINCT ntpn) AS bukti_unik,
       SUM(jml_setor) AS total_setoran
FROM db_proyek_pajak.setoran_pajak;

SELECT (SELECT COUNT(*) FROM db_proyek_pajak.wajib_pajak) AS jumlah_wp,
       (SELECT COUNT(*) FROM db_proyek_pajak.master_bank) AS jumlah_bank,
       (SELECT COUNT(*) FROM db_proyek_pajak.master_map) AS jumlah_kode;
