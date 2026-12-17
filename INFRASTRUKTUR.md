# Dokumentasi Infrastruktur & Jaringan (Anggota 1)

Proyek: **Sistem Intranet Terpadu PT Maju Bersama (Paket B — Kelompok 2)**

## 1. Peran Anggota 1 — Jaringan & Infrastruktur
- Menyiapkan lingkungan server (VM Linux) untuk menjalankan layanan Docker Compose.
- Mengonfigurasi jaringan privat **Tailscale** untuk akses remote/WFH antar-perangkat yang terisolasi dari publik.
- Memastikan layanan portal (`:5000`) dan Nextcloud (`:8086`) diikat (bind) ke alamat IP Tailscale serta aturan *port forwarding* untuk pengujian lokal.

## 2. Alamat Layanan & Port
| Layanan | Port | Keterangan |
|---|---|---|
| `portal-kantor` (Node.js) | `5000` | Aplikasi portal intranet internal |
| `nextcloud:stable` | `8086` | Penyimpanan & berbagi berkas internal |
| `mariadb:10.11` | `3306` | Port internal Docker network (tidak diekspos ke publik) |

## 3. Bukti Konfigurasi
- Output status jaringan dan port tersimpan di `bukti/00_infrastruktur_jaringan.txt`.

## 4. Diagram Jaringan

- Klien WFH (Tailscale) -> tailscale0 -> VM Server (IP Statis)
- Port 5000 -> portal-kantor (Node.js)
- Port 8086 -> nextcloud:stable
- Docker Net internal (Port 3306) -> mariadb:10.11 -> Named Volumes
