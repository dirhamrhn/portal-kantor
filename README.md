# Intranet PT Maju Bersama — Kelompok 2 (Paket B)

Aplikasi portal intranet berbasis Node.js/Express yang terintegrasi dengan Nextcloud dan MariaDB di dalam Docker Compose, diakses melalui jaringan privat Tailscale.

## 1. Menjalankan dari Server Kosong
1. Clone repository:
   git clone https://github.com/dirhamrhn/portal-kantor.git
   cd portal-kantor

2. Siapkan file environment dari contoh:
   cp .env.example .env
   (Isi SESSION_SECRET, MYSQL_ROOT_PASSWORD, MYSQL_PASSWORD, NEXTCLOUD_ADMIN_USER, NEXTCLOUD_ADMIN_PASSWORD, dan NEXTCLOUD_TRUSTED_DOMAINS)

3. Jalankan seluruh layanan (portal, Nextcloud, MariaDB):
   docker compose up -d --build
   docker compose ps

4. Buat grup divisi, akun uji (staf_hr, staf_keuangan, magang), dan folder (HR, Keuangan, SOP HR):
   ./init-nextcloud.sh

5. Cek status aplikasi:
   curl -s http://127.0.0.1:5000/health

## 2. Menghentikan Sistem
Hentikan container tanpa menghapus data (volume tetap aman):
   docker compose down

## 3. Memulihkan / Menjalankan Ulang
Nyalakan kembali seluruh layanan:
   docker compose up -d

Pindai ulang berkas di Nextcloud jika diperlukan:
   docker exec -u www-data portal-kantor-nextcloud-1 php occ files:scan --all

## 4. Akses Layanan
- Portal Intranet: http://<hostname-tailscale>:5000 (atau http://localhost:5000 via port forwarding)
- Nextcloud: http://<hostname-tailscale>:8086 (atau http://localhost:8086 via port forwarding)
