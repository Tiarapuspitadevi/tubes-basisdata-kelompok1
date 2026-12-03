-- ==========================================================
-- 04_security.sql - Manajemen Hak Akses (Role & User)
-- ==========================================================
USE db_edge_gateway;

-- 1. Membuat Pengguna untuk Ingestor (Pencatat Data Sensor)
CREATE USER IF NOT EXISTS 'edge_ingestor'@'localhost' IDENTIFIED BY 'IngestorPass123!';
GRANT INSERT, SELECT ON db_edge_gateway.log_telemetri TO 'edge_ingestor'@'localhost';
GRANT SELECT ON db_edge_gateway.nodes TO 'edge_ingestor'@'localhost';

-- 2. Membuat Pengguna untuk Dashboard (Monitoring/Admin Lokal)
CREATE USER IF NOT EXISTS 'edge_dashboard'@'localhost' IDENTIFIED BY 'DashboardPass123!';
GRANT SELECT ON db_edge_gateway.* TO 'edge_dashboard'@'localhost';

FLUSH PRIVILEGES;
