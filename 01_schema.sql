-- ==========================================================
-- 01_schema.sql - Skema Relasional & DDL Edge Gateway
-- ==========================================================
CREATE DATABASE IF NOT EXISTS db_edge_gateway;
USE db_edge_gateway;

-- 1. Tabel Master Node (Menyimpan profil 20 node Profil A)
CREATE TABLE nodes (
    node_id TINYINT UNSIGNED PRIMARY KEY,
    kode_node VARCHAR(15) NOT NULL UNIQUE,
    lokasi_area VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

-- 2. Tabel Utama Log Telemetri (Sudah 3NF & Hemat Byte untuk microSD 8GB)
CREATE TABLE log_telemetri (
    log_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    node_id TINYINT UNSIGNED NOT NULL,
    waktu_baca DATETIME NOT NULL,
    global_active_power DECIMAL(6,3) NULL,
    global_reactive_power DECIMAL(6,3) NULL,
    voltage DECIMAL(6,2) NULL,
    global_intensity DECIMAL(6,2) NULL,
    sub_metering_1 TINYINT UNSIGNED NULL,
    sub_metering_2 TINYINT UNSIGNED NULL,
    sub_metering_3 TINYINT UNSIGNED NULL,
    CONSTRAINT fk_node FOREIGN KEY (node_id) REFERENCES nodes(node_id)
) ENGINE=InnoDB;

-- 3. Tabel Staging (Penampung sementara file .txt sebelum dipetakan ke 20 node)
CREATE TABLE staging_raw (
    id INT AUTO_INCREMENT PRIMARY KEY,
    tgl_str VARCHAR(15),
    wkt_str VARCHAR(15),
    gap VARCHAR(15),
    grp VARCHAR(15),
    volt VARCHAR(15),
    gi VARCHAR(15),
    sm1 VARCHAR(15),
    sm2 VARCHAR(15),
    sm3 VARCHAR(15)
) ENGINE=InnoDB;

-- 4. Indeks Dasar untuk Performa Awal
CREATE INDEX idx_node_waktu ON log_telemetri(node_id, waktu_baca);
CREATE INDEX idx_active_power ON log_telemetri(global_active_power);
