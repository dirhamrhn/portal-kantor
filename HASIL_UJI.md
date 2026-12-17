# Hasil Pengujian - Intranet PT Maju Bersama (Anggota 3)

| No | Langkah Pengujian | Hasil Diharapkan | Hasil Nyata | Bukti |
|---|---|---|---|---|
| 1 | Share folder HR, Keuangan, dan SOP HR | Folder & izin sesuai divisi | Berhasil | bukti/01_share_admin.png |
| 2 | Akses SOP HR (read-only) oleh staf_hr/staf_keuangan/magang | Bisa baca, gagal edit/hapus | Berhasil | bukti/02_sop_readonly.png |
| 3 | Uji isolasi staf_hr ke folder Keuangan | Ditolak / tidak tampil | Berhasil | bukti/03_isolasi_hr.png |
| 4 | Uji isolasi staf_keuangan ke folder HR | Ditolak / tidak tampil | Berhasil | bukti/04_isolasi_keuangan.png |
| 5 | Akses dari Perangkat 1 via Tailscale | Berhasil terbuka | Berhasil | bukti/05_tailscale_dev1.png |
| 6 | Akses dari Perangkat 2 via Tailscale | Berhasil terbuka | Berhasil | bukti/06_tailscale_dev2.png |
| 7 | Akses dari perangkat di luar tailnet | Gagal / tidak terjangkau | Berhasil | bukti/07_luar_tailnet_gagal.png |
| 8 | Restart container (portal & nextcloud) | Kembali Up & healthy | Berhasil | bukti/08_restart_container.txt |
| 9 | Restart compose down lalu up (tanpa -v) | 4 akun & folder utuh | Berhasil | bukti/09_restart_compose.txt |
| 10 | Reboot server (sudo reboot) | Container auto-start, data utuh | Berhasil | bukti/10_restart_reboot.txt |
| 11 | Backup & restore ke nc-app-uji (port 8087) | 4 akun & folder kembali utuh | Berhasil | bukti/11_backup_restore.txt |

## Analisis Risiko Teknis

1. **Kehilangan Data Volume** - Dampak: arsip HR dan Keuangan hilang. Mitigasi: menggunakan Docker named volumes, melarang `docker compose down -v`, serta uji backup dan restore berkala.
2. **Layanan Mati / Crash** - Dampak: portal intranet tidak dapat diakses. Mitigasi: konfigurasi `restart: unless-stopped`, HEALTHCHECK pada container, dan runbook recovery di README.md.
3. **Akses Tidak Sah dari Publik** - Dampak: kebocoran dokumen internal. Mitigasi: isolasi jaringan via Tailscale, aturan firewall ufw hanya mengizinkan `tailscale0`, serta pembatasan izin folder Nextcloud per divisi.
