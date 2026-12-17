# Logbook Pengerjaan — Kelompok 2 (PT Maju Bersama)

| Tanggal | Nama Anggota | Peran | Yang Dikerjakan | Kendala | Commit |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 2026-12-17 | Muh. Agis Fiqrah | Anggota 2 | Menghapus `.env` dari repository, membuat `.env.example`, memperbaiki `PORTAL_HOST=0.0.0.0`, `FOLDER_HR=HR`, dan `NEXTCLOUD_URL`. | Tidak ada | `b559bab` |
| 2026-12-17 | Muh. Agis Fiqrah | Anggota 2 | Memperbaiki crash `MODULE_NOT_FOUND` dengan menambahkan dependency `dotenv` ke `package.json` dan `package-lock.json`. | User `agis` tidak punya akses `sudo` untuk hapus `node_modules` milik root; diatasi dengan container `alpine` dan `--package-lock-only`. | `e6aec14` |
| 2026-12-18 | Muh. Agis Fiqrah | Anggota 2 | Membuat `.dockerignore`, `Dockerfile` (multi-stage, non-root `appuser`, `HEALTHCHECK`), `docker-compose.yml` (portal + Nextcloud + MariaDB + volume bernama + healthcheck), dan skrip `init-nextcloud.sh` (`occ` idempoten). | Port `8081` sudah terpakai di server; dipindahkan ke `8086`. Akses dari browser Windows perlu Port Forwarding VirtualBox (`5000` & `8086`). | `5ac2cf4` |

### Pembaruan Akhir Pengujian & Dokumentasi (Anggota 3)
- Tanggal: 18 Desember 2026
- Dikerjakan: Menyusun tabel 11 skenario uji lengkap di `HASIL_UJI.md`, menambahkan analisis risiko teknis & mitigasi, serta memverifikasi kelengkapan log di folder `bukti/`.
- Kendala: Tidak ada; seluruh skenario uji (isolasi, read-only, Tailscale, restart bertingkat, dan backup/restore) berhasil.
