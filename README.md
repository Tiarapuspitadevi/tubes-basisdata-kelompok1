# Proyek Tugas Besar Basis Data: Edge Gateway

Repositori ini berisi rancangan dan implementasi basis data untuk **Edge Gateway** menggunakan dataset *UCI Household Electric Power Consumption* (Skenario Profil A - Hemat: 20 node sensor, interval baca 10 detik).

## Struktur Berkas
- `01_schema.sql`: Skema Relasional & DDL (tabel master `nodes`, tabel transaksional `log_telemetri`, dan tabel staging).
- `02_load.sql`: Skrip inisialisasi data master node dan pemuatan data massal (*bulk insert*) menggunakan transaksi efisien.
- `03_workload.sql`: Kumpulan query beban kerja (rentang waktu, agregasi, anomali) dan analisis eksekusi menggunakan `EXPLAIN`.
- `04_security.sql`: Manajemen hak akses pengguna dengan prinsip *least privilege* (`edge_ingestor` & `edge_dashboard`).
- `05_objects.sql`: Objek basis data pendukung berupa *Stored Procedure* (`sp_rekap_harian`).
- `06_sqlite.sql`: Skrip migrasi skema dan indeks untuk penyesuaian ke database lokal berbasis file SQLite.
- `edge_gateway.db`: Berkas basis data SQLite hasil migrasi akhir.

## Panduan Eksekusi Singkat
1. Jalankan `01_schema.sql` untuk membuat database dan tabel dasar.
2. Jalankan `02_load.sql` untuk mengisi data master dan impor dataset mentah.
3. Jalankan `03_workload.sql` untuk menguji performa kueri dan indeks.
4. Jalankan `04_security.sql` untuk mengaktifkan akun keamanan akses.
5. Jalankan `05_objects.sql` untuk mendaftarkan prosedur rekapitulasi harian.
6. Jalankan `06_sqlite.sql` untuk menghasilkan versi basis data lokal SQLite (`edge_gateway.db`).
