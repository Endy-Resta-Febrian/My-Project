-- membuat dan menggunakan database yang digunakan Endy
CREATE DATABASE pet_hotel_endy;
USE pet_hotel_endy;

DROP DATABASE pet_hotel;
DROP TABLES staf, pet_hotel, kamar, hewan, penitipan;
SHOW TABLES;

-- membuat tabel pet_hotel Endy
CREATE TABLE pet_hotel (
	id_hotel VARCHAR(10) NOT NULL PRIMARY KEY,
    nama_hotel VARCHAR(100) NOT NULL,
    alamat_hotel VARCHAR(100) NOT NULL,
    email VARCHAR(50),
    no_telp VARCHAR (15) NOT NULL);

DESCRIBE pet_hotel;

-- membuat tabel staf Endy
CREATE TABLE staf (
	id_staf VARCHAR(18) NOT NULL PRIMARY KEY,
    nama_lengkap VARCHAR(100) NOT NULL,
    alamat VARCHAR(255) NOT NULL,
    gaji DECIMAL(12, 2) NOT NULL,
    jabatan VARCHAR(50) NOT NULL,
    no_hp_wa VARCHAR(15) NOT NULL,
    id_hotel VARCHAR(10) NOT NULL,
    FOREIGN KEY (id_hotel) REFERENCES pet_hotel (id_hotel));

DESCRIBE staf;

-- Membuat tabel kamar Endy
CREATE TABLE kamar (
    nomor_kamar VARCHAR(20) NOT NULL PRIMARY KEY,
    tipe_kamar VARCHAR(50) NOT NULL,
    tarif_per_hari DECIMAL(10, 2) NOT NULL,
    kapasitas_ekor INT NOT NULL,
    status_kamar VARCHAR(20) NOT NULL DEFAULT 'Tersedia',
    id_hotel VARCHAR(10) NOT NULL,
    FOREIGN KEY (id_hotel) REFERENCES pet_hotel (id_hotel),
    CHECK (tarif_per_hari > 0));
    
DESCRIBE kamar;
    
-- membuat tabel hewan Endy
CREATE TABLE hewan (
    id_hewan VARCHAR(15) NOT NULL PRIMARY KEY,
    nama_hewan VARCHAR(100) NOT NULL,
    jenis_hewan VARCHAR(50) NOT NULL,
    status_vaksin VARCHAR(20) NOT NULL,
    catatan_kesehatan VARCHAR(255),
    nama_pemilik VARCHAR(100) NOT NULL,
    no_hp_pemilik VARCHAR(15) NOT NULL,
    alamat_pemilik VARCHAR(255) NOT NULL,
    id_hotel VARCHAR(10) NOT NULL,
    jenis_kelamin VARCHAR(10) NOT NULL,
    umur_bulan INT NOT NULL,
    berat_badan DECIMAL(5, 2) NOT NULL,
    FOREIGN KEY (id_hotel) REFERENCES pet_hotel (id_hotel));

DESCRIBE hewan;

-- membuat tabel penitipan Endy
CREATE TABLE penitipan (
    id_penitipan VARCHAR(15) NOT NULL PRIMARY KEY,
    nomor_kamar VARCHAR(20) NOT NULL,
    id_hewan VARCHAR(15) NOT NULL,
    id_staf VARCHAR(18) NOT NULL,
    tgl_checkin DATE NOT NULL,
    tgl_checkout DATE,
    status_titip VARCHAR(20) NOT NULL DEFAULT 'Sedang Menginap',
    biaya_tambahan DECIMAL(10, 2) NOT NULL DEFAULT 0,
    FOREIGN KEY (nomor_kamar) REFERENCES kamar (nomor_kamar),
    FOREIGN KEY (id_hewan) REFERENCES hewan (id_hewan),
    FOREIGN KEY (id_staf) REFERENCES staf (id_staf),
    CHECK (tgl_checkout >= tgl_checkin));
    
DESCRIBE penitipan;

-- mengisi 1 baris ke dalam pet hotel Endy
INSERT INTO pet_hotel (id_hotel, nama_hotel, alamat_hotel, email, no_telp) VALUES
('PH001', 'Aceh Pet Hotel Terpadu', 'Jl. T. Nyak Arief No. 12, Darussalam, Banda Aceh', 
'info@acehpethotel.id', '0651755123');
SELECT * FROM pet_hotel;

-- mengisi ke dalam tabel staf Endy
INSERT INTO staf (id_staf, nama_lengkap, alamat, gaji, jabatan, no_hp_wa, id_hotel) VALUES
('STF001', 'Rizky Maulana', 'Jl. Teuku Umar No. 5, Banda Aceh', 6500000, 'Manajer', '081265001001', 'PH001'),
('STF002', 'Cut Nurul Aini', 'Lingke, Banda Aceh', 4500000, 'Dokter Hewan', '081265001002', 'PH001'),
('STF003', 'Teuku Fajar', 'Darussalam, Banda Aceh', 3000000, 'Perawat Hewan', '081265001003', 'PH001'),
('STF004', 'Putroe Dewi', 'Rukoh, Banda Aceh', 3200000, 'Perawat Hewan', '081265001004', 'PH001'),
('STF005', 'Nadia Safira', 'Lampineung, Banda Aceh', 2800000, 'Resepsionis', '081265001005', 'PH001'),
('STF006', 'Muhammad Iqbal', 'Ajun, Aceh Besar', 2800000, 'Groomer', '081265001006', 'PH001');
SELECT * FROM staf;

-- mengisi ke dalam tabel kamar Endy
INSERT INTO kamar (nomor_kamar, tipe_kamar, tarif_per_hari, kapasitas_ekor, status_kamar, id_hotel) VALUES
('K-101', 'Standard', 75000, 1, 'Tersedia', 'PH001'),
('K-102', 'Standard', 75000, 1, 'Terisi', 'PH001'),
('K-201', 'Deluxe', 120000, 2, 'Terisi', 'PH001'),
('K-202', 'Deluxe', 120000, 2, 'Terisi', 'PH001'),
('K-301', 'VIP', 200000, 3, 'Tersedia', 'PH001'),
('K-302', 'VIP', 200000, 3, 'Perawatan', 'PH001');
SELECT * FROM kamar;

-- mengisi ke dalam tabel hewan Endy
INSERT INTO hewan (id_hewan, nama_hewan, jenis_hewan, status_vaksin, catatan_kesehatan, nama_pemilik, no_hp_pemilik, alamat_pemilik, id_hotel, jenis_kelamin, umur_bulan, berat_badan) VALUES
('HWN001', 'Mochi', 'Kucing', 'Lengkap', 'Sehat', 'Aulia Rahmah', '081377002001', 'Jl. Syiah Kuala No. 10, Banda Aceh', 'PH001', 'Betina', 24, 4.20),
('HWN002', 'Bruno', 'Anjing', 'Lengkap', 'Alergi makanan laut', 'Dimas Pratama', '081377002002', 'Lingke, Banda Aceh', 'PH001', 'Jantan', 36, 18.50),
('HWN003', 'Luna', 'Kucing', 'Belum Lengkap', 'Flu ringan', 'Siti Rahma', '081377002003', 'Darussalam, Banda Aceh', 'PH001', 'Betina', 8, 2.80),
('HWN004', 'Kiko', 'Kelinci', 'Lengkap', 'Sehat', 'Fadhil Akbar', '081377002004', 'Rukoh, Banda Aceh', 'PH001', 'Jantan', 12, 1.90),
('HWN005', 'Milo', 'Anjing', 'Lengkap', 'Sehat', 'Nabila Zahra', '081377002005', 'Ajun, Aceh Besar', 'PH001', 'Jantan', 18, 9.75),
('HWN006', 'Coco', 'Kucing', 'Belum Lengkap', 'Perlu pemantauan nafsu makan', 'Rafi Hidayat', '081377002006', 'Lampineung, Banda Aceh', 'PH001', 'Betina', 15, 3.60);
SELECT * FROM hewan;

-- Mengisi data PENITIPAN (6 baris) Endy
INSERT INTO penitipan (id_penitipan, nomor_kamar, id_hewan, id_staf, tgl_checkin, tgl_checkout, status_titip, biaya_tambahan) VALUES
('PNT001', 'K-101', 'HWN001', 'STF005', '2026-11-20', '2026-11-25', 'Selesai', 50000),
('PNT002', 'K-102', 'HWN003', 'STF003', '2026-11-22', '2026-11-27', 'Sedang Menginap', 75000),
('PNT003', 'K-201', 'HWN002', 'STF004', '2026-11-24', '2026-12-01', 'Sedang Menginap', 150000),
('PNT004', 'K-301', 'HWN005', 'STF002', '2026-11-18', '2026-11-22', 'Selesai', 0),
('PNT005', 'K-202', 'HWN004', 'STF005', '2026-11-26', '2026-11-28', 'Sedang Menginap', 25000),
('PNT006', 'K-101', 'HWN006', 'STF003', '2026-11-28', '2026-11-30', 'Dibatalkan', 0);
SELECT * FROM penitipan;

-- UPDATE gaji dokter hewan Endy
UPDATE staf SET gaji = 5000000 WHERE id_staf = 'STF002';
SELECT * FROM staf;

-- UPDATE tarif kamar Endy
UPDATE kamar SET tarif_per_hari = 85000 WHERE nomor_kamar = 'K-101';
SELECT * FROM kamar;

-- UPDATE status vaksin dan catatan kesehatan hewan Endy
UPDATE hewan SET status_vaksin = 'Lengkap', catatan_kesehatan = 'Sehat, vaksin sudah dilengkapi'
WHERE id_hewan = 'HWN003';
SELECT * FROM hewan;

-- UPDATE penitipan yang sudah check-out, lalu kamarnya kembali tersedia Endy
UPDATE penitipan SET status_titip = 'Selesai', biaya_tambahan = 100000 WHERE id_penitipan = 'PNT002';
UPDATE kamar SET status_kamar = 'Tersedia' WHERE nomor_kamar = 'K-102';
SELECT * FROM penitipan;
SELECT * FROM kamar;

-- DELETE penitipan yang dibatalkan Endy
DELETE FROM penitipan WHERE id_penitipan = 'PNT006';
SELECT * FROM penitipan;

-- DELETE staf yang belum pernah melayani penitipan Endy
DELETE FROM staf WHERE id_staf = 'STF006';
SELECT * FROM staf;

-- Catatan: data yang masih dipakai tabel lain TIDAK bisa dihapus karena terikat FOREIGN KEY
-- Contoh (akan ERROR, jadi dibuat komentar):
DELETE FROM hewan WHERE id_hewan = 'HWN001';

-- a) SELECT untuk menampilkan kolom tertentu Endy
SELECT nama_hewan, jenis_hewan, nama_pemilik FROM hewan;
SELECT nama_lengkap, jabatan FROM staf;

-- b) SELECT dengan WHERE Endy
SELECT nama_hewan, jenis_hewan, berat_badan FROM hewan
WHERE jenis_hewan = 'Kucing';
SELECT nomor_kamar, tipe_kamar, tarif_per_hari FROM kamar
WHERE status_kamar = 'Tersedia';

-- c) SELECT dengan operator AND dan OR Endy
-- AND : kedua syarat harus terpenuhi
SELECT nama_hewan, jenis_hewan, status_vaksin FROM hewan
WHERE jenis_hewan = 'Kucing' AND status_vaksin = 'Lengkap';

-- OR : salah satu syarat terpenuhi Endy
SELECT nama_hewan, jenis_hewan FROM hewan
WHERE jenis_hewan = 'Anjing' OR jenis_hewan = 'Kelinci';

-- Gabungan AND dan OR Endy
SELECT nomor_kamar, tipe_kamar, tarif_per_hari, status_kamar FROM kamar
WHERE status_kamar = 'Tersedia' AND (tipe_kamar = 'Deluxe' OR tipe_kamar = 'VIP');

-- d) SELECT dengan operator NOT LIKE dan BETWEEN Endy
-- NOT LIKE : nama hewan yang tidak diawali huruf M
SELECT nama_hewan, jenis_hewan FROM hewan
WHERE nama_hewan NOT LIKE 'M%';

-- BETWEEN : hewan dengan umur 12 sampai 24 bulan Endy
SELECT nama_hewan, umur_bulan FROM hewan
WHERE umur_bulan BETWEEN 12 AND 24;

-- NOT BETWEEN : kamar di luar rentang tarif 100000 - 150000 Endy
SELECT nomor_kamar, tipe_kamar, tarif_per_hari FROM kamar
WHERE tarif_per_hari NOT BETWEEN 100000 AND 150000;

-- Gabungan NOT LIKE dan BETWEEN Endy
SELECT nama_hewan, jenis_hewan, berat_badan FROM hewan
WHERE nama_hewan NOT LIKE 'M%' AND berat_badan BETWEEN 2 AND 10;

-- Menampilkan gaji terendah Endy
SELECT MIN(gaji) AS gaji_terendah FROM staf;

-- Menampilkan gaji tertinggi Endy
SELECT MAX(gaji) AS gaji_tertinggi FROM staf;

-- Menampilkan banyak hewan yang terdaftar Endy
SELECT COUNT(id_hewan) AS jumlah_hewan FROM hewan;

-- Gabungan MIN, MAX, dan COUNT pada tabel kamar Endy
SELECT MIN(tarif_per_hari) AS tarif_termurah,
MAX(tarif_per_hari) AS tarif_termahal,
COUNT(nomor_kamar) AS jumlah_kamar
FROM kamar;

-- Berat badan hewan paling ringan dan paling berat Endy
SELECT MIN(berat_badan) AS berat_minimal, MAX(berat_badan) AS berat_maksimal
FROM hewan;

-- GROUP BY : jumlah hewan untuk tiap jenis hewan Endy
SELECT jenis_hewan, COUNT(id_hewan) AS jumlah_hewan
FROM hewan
GROUP BY jenis_hewan;

-- GROUP BY dan HAVING : jabatan yang memiliki lebih dari 1 staf Endy
SELECT jabatan, COUNT(id_staf) AS jumlah_staf
FROM staf
GROUP BY jabatan
HAVING COUNT(id_staf) > 1;

-- GROUP BY dan HAVING : jenis hewan yang lebih dari 1 ekor beserta rerata berat Endy
SELECT jenis_hewan, COUNT(id_hewan) AS jumlah_hewan, AVG(berat_badan) AS rerata_berat
FROM hewan
GROUP BY jenis_hewan
HAVING COUNT(id_hewan) > 1;

-- ORDER BY : staf diurutkan dari gaji terbesar ke terkecil Endy
SELECT nama_lengkap, jabatan, gaji FROM staf
ORDER BY gaji DESC;

-- ORDER BY : hewan diurutkan sesuai nama A-Z Endy
SELECT nama_hewan, jenis_hewan FROM hewan
ORDER BY nama_hewan ASC;

-- Gabungan GROUP BY, HAVING, dan ORDER BY Endy
SELECT tipe_kamar, COUNT(nomor_kamar) AS jumlah_kamar, AVG(tarif_per_hari) AS rerata_tarif
FROM kamar
GROUP BY tipe_kamar
HAVING AVG(tarif_per_hari) > 90000
ORDER BY rerata_tarif DESC;

-- a) CROSS JOIN : semua kemungkinan kombinasi hewan dan kamar Endy
SELECT h.nama_hewan, k.nomor_kamar, k.tipe_kamar
FROM hewan h CROSS JOIN kamar k;

-- b) INNER JOIN : penitipan beserta data hewannya (hanya yang cocok di kedua tabel) Endy
SELECT p.id_penitipan, h.nama_hewan, h.jenis_hewan, p.nomor_kamar, p.tgl_checkin, p.tgl_checkout, p.status_titip
FROM penitipan p INNER JOIN hewan h ON p.id_hewan = h.id_hewan;

-- INNER JOIN 4 tabel : penitipan, hewan, kamar, dan staf Endy
SELECT p.id_penitipan, h.nama_hewan, k.tipe_kamar, s.nama_lengkap AS petugas, p.status_titip
FROM penitipan p
INNER JOIN hewan h ON p.id_hewan = h.id_hewan
INNER JOIN kamar k ON p.nomor_kamar = k.nomor_kamar
INNER JOIN staf s ON p.id_staf = s.id_staf;

-- c) LEFT JOIN : semua hewan, termasuk yang belum pernah dititipkan (NULL) Endy
SELECT h.id_hewan, h.nama_hewan, p.id_penitipan, p.status_titip
FROM hewan h LEFT JOIN penitipan p ON h.id_hewan = p.id_hewan;

-- LEFT JOIN : semua kamar, termasuk yang belum pernah dipakai (NULL) Endy
SELECT k.nomor_kamar, k.tipe_kamar, p.id_penitipan, p.tgl_checkin
FROM kamar k LEFT JOIN penitipan p ON k.nomor_kamar = p.nomor_kamar;

-- d) EXISTS : hewan yang pernah dititipkan Endy
SELECT nama_hewan, jenis_hewan
FROM hewan h
WHERE EXISTS (SELECT * FROM penitipan p WHERE p.id_hewan = h.id_hewan);

-- EXISTS dengan syarat : hewan yang sedang menginap Endy
SELECT nama_hewan, nama_pemilik
FROM hewan h
WHERE EXISTS (SELECT * FROM penitipan p WHERE p.id_hewan = h.id_hewan
              AND p.status_titip = 'Sedang Menginap');

-- NOT EXISTS : hewan yang belum pernah dititipkan Endy
SELECT nama_hewan, jenis_hewan
FROM hewan h
WHERE NOT EXISTS (SELECT * FROM penitipan p WHERE p.id_hewan = h.id_hewan);


-- Membuat View Endy
CREATE VIEW data_penitipan AS (
    SELECT p.id_penitipan, h.nama_hewan, h.jenis_hewan, h.nama_pemilik,
    k.nomor_kamar, k.tipe_kamar, k.tarif_per_hari,
    s.nama_lengkap AS nama_staf,
    p.tgl_checkin, p.tgl_checkout, p.status_titip, p.biaya_tambahan
    FROM penitipan p
    INNER JOIN hewan h ON p.id_hewan = h.id_hewan
    INNER JOIN kamar k ON p.nomor_kamar = k.nomor_kamar
    INNER JOIN staf s ON p.id_staf = s.id_staf);

SELECT * FROM data_penitipan;

-- Menampilkan isi View Endy
SELECT * FROM data_penitipan;

-- Menggunakan View dengan WHERE dan ORDER BY Endy
SELECT nama_hewan, nomor_kamar, tgl_checkin, status_titip FROM data_penitipan
WHERE status_titip = 'Sedang Menginap'
ORDER BY tgl_checkin;

-- Menggunakan View dengan GROUP BY dan HAVING Endy
SELECT tipe_kamar, COUNT(id_penitipan) AS jumlah_penitipan FROM data_penitipan
GROUP BY tipe_kamar
HAVING COUNT(id_penitipan) > 1;

-- Menghapus View (dibuat komentar supaya View tetap ada)
-- DROP VIEW data_penitipan;
