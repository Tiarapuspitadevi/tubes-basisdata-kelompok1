-- ==========================================================
-- 03_workload.sql - Query Beban Kerja & Analisis Indeks
-- ==========================================================
USE db_edge_gateway;

-- 1. QUERY RENTANG WAKTU (Time-Range Query)
SELECT * FROM log_telemetri 
WHERE node_id = 1 
  AND waktu_baca BETWEEN '2006-12-01 00:00:00' AND '2006-12-01 23:59:59';

-- 2. QUERY AGREGASI PER NODE PER JAM (Aggregation Query)
SELECT 
    node_id,
    DATE_FORMAT(waktu_baca, '%Y-%m-%d %H:00:00') AS jam_telemetri,
    AVG(global_active_power) AS rata_active_power,
    AVG(voltage) AS rata_voltage
FROM log_telemetri
WHERE node_id = 1
GROUP BY node_id, jam_telemetri
ORDER BY jam_telemetri ASC;

-- 3. QUERY PENCARIAN ANOMALI (Anomaly Detection Query)
SELECT log_id, node_id, waktu_baca, global_active_power 
FROM log_telemetri 
WHERE global_active_power > 4.0 
ORDER BY global_active_power DESC 
LIMIT 20;

-- 4. ANALISIS EXPLAIN SEBELUM / SESUDAH INDEKS
EXPLAIN SELECT * FROM log_telemetri 
WHERE node_id = 1 
  AND waktu_baca BETWEEN '2006-12-01 00:00:00' AND '2006-12-01 23:59:59';
