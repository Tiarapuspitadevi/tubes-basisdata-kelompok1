-- ==========================================================
-- 05_objects.sql - Stored Procedure & Fungsi Pendukung
-- ==========================================================
USE db_edge_gateway;

DELIMITER //

CREATE PROCEDURE IF NOT EXISTS sp_rekap_harian(IN p_node_id INT, IN p_tanggal DATE)
BEGIN
    SELECT 
        node_id,
        DATE(waktu_baca) AS tanggal,
        COUNT(*) AS total_sampel,
        AVG(global_active_power) AS avg_active_power,
        MAX(global_active_power) AS max_active_power,
        MIN(global_active_power) AS min_active_power
    FROM log_telemetri
    WHERE node_id = p_node_id
      AND DATE(waktu_baca) = p_tanggal
    GROUP BY node_id, DATE(waktu_baca);
END //

DELIMITER ;
