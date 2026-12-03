-- ==========================================================
-- 02_load.sql - Skrip Pemuatan Data & Pemetaan Laju
-- ==========================================================
USE db_edge_gateway;

-- 1. Isi 20 Node sesuai Profil A (Hemat)
INSERT INTO nodes (node_id, kode_node, lokasi_area) VALUES
(1,'GW-NODE-01','Panel Utama A'),(2,'GW-NODE-02','Panel Utama B'),
(3,'GW-NODE-03','Dapur Lt 1'),(4,'GW-NODE-04','Dapur Lt 2'),
(5,'GW-NODE-05','Ruang Server'),(6,'GW-NODE-06','HVAC Zona 1'),
(7,'GW-NODE-07','HVAC Zona 2'),(8,'GW-NODE-08','Penerangan Utara'),
(9,'GW-NODE-09','Penerangan Selatan'),(10,'GW-NODE-10','Pompa Air'),
(11,'GW-NODE-11','Lab Komputer 1'),(12,'GW-NODE-12','Lab Komputer 2'),
(13,'GW-NODE-13','Ruang Rapat A'),(14,'GW-NODE-14','Ruang Rapat B'),
(15,'GW-NODE-15','Kantin'),(16,'GW-NODE-16','Pos Keamanan'),
(17,'GW-NODE-17','Gudang Logistik'),(18,'GW-NODE-18','Koridor Barat'),
(19,'GW-NODE-19','Koridor Timur'),(20,'GW-NODE-20','Cadangan Genset');

-- 2. Muat file .txt ke tabel staging_raw dalam satu transaksi besar
START TRANSACTION;
LOAD DATA LOCAL INFILE 'C:/Users/rleon/Downloads/individual+household+electric+power+consumption/household_power_consumption.txt'
INTO TABLE staging_raw
FIELDS TERMINATED BY ';'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(tgl_str, wkt_str, gap, grp, volt, gi, sm1, sm2, sm3);
COMMIT;

-- 3. Memindahkan dan memetakan data ke tabel utama log_telemetri
START TRANSACTION;
INSERT INTO log_telemetri (node_id, waktu_baca, global_active_power, global_reactive_power, voltage, global_intensity, sub_metering_1, sub_metering_2, sub_metering_3)
SELECT 
    ((id - 1) % 20) + 1 AS node_id,
    STR_TO_DATE(CONCAT(tgl_str, ' ', wkt_str), '%d/%m/%Y %H:%i:%s') AS waktu_baca,
    NULLIF(gap, '?') AS global_active_power,
    NULLIF(grp, '?') AS global_reactive_power,
    NULLIF(volt, '?') AS voltage,
    NULLIF(gi, '?') AS global_intensity,
    NULLIF(sm1, '?') AS sub_metering_1,
    NULLIF(sm2, '?') AS sub_metering_2,
    NULLIF(sm3, '?') AS sub_metering_3
FROM staging_raw;
COMMIT;
