-- ==========================================================
-- 06_sqlite.sql - Migrasi Skema Edge Gateway ke SQLite (Mode WAL)
-- ==========================================================
DROP TABLE IF EXISTS log_telemetri;
DROP TABLE IF EXISTS nodes;

CREATE TABLE nodes (
    node_id INTEGER PRIMARY KEY AUTOINCREMENT,
    nama_node TEXT NOT NULL,
    lokasi TEXT,
    status_aktif INTEGER DEFAULT 1
);

CREATE TABLE log_telemetri (
    log_id INTEGER PRIMARY KEY AUTOINCREMENT,
    node_id INTEGER NOT NULL,
    waktu_baca TEXT NOT NULL,
    global_active_power REAL,
    global_reactive_power REAL,
    voltage REAL,
    global_intensity REAL,
    sub_metering_1 REAL,
    sub_metering_2 REAL,
    sub_metering_3 REAL,
    FOREIGN KEY (node_id) REFERENCES nodes(node_id)
);

CREATE INDEX idx_sqlite_node_waktu ON log_telemetri(node_id, waktu_baca);
CREATE INDEX idx_sqlite_active_power ON log_telemetri(global_active_power);
