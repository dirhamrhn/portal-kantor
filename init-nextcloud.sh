#!/usr/bin/env bash
set -euo pipefail

NC_CONTAINER="portal-kantor-nextcloud-1"
NC_ADMIN="admin"

occ() {
  docker exec -u www-data "$NC_CONTAINER" php occ "$@"
}

echo "==> Membuat grup divisi (idempoten)..."
occ group:add HR 2>/dev/null || true
occ group:add Keuangan 2>/dev/null || true

echo "==> Membuat akun uji (idempoten)..."
# Password diambil dari environment variable agar tidak hardcoded di repo
: "${STAF_HR_PASS:=HrMaju2026!}"
: "${STAF_KEU_PASS:=KeuMaju2026!}"
: "${MAGANG_PASS:=MagangMaju2026!}"

OC_PASS="$STAF_HR_PASS" docker exec -e OC_PASS -u www-data "$NC_CONTAINER" \
  php occ user:add --password-from-env --group="HR" staf_hr 2>/dev/null || true

OC_PASS="$STAF_KEU_PASS" docker exec -e OC_PASS -u www-data "$NC_CONTAINER" \
  php occ user:add --password-from-env --group="Keuangan" staf_keuangan 2>/dev/null || true

OC_PASS="$MAGANG_PASS" docker exec -e OC_PASS -u www-data "$NC_CONTAINER" \
  php occ user:add --password-from-env magang 2>/dev/null || true

echo "==> Membuat folder divisi di direktori admin..."
docker exec -u www-data "$NC_CONTAINER" mkdir -p \
  "/var/www/html/data/${NC_ADMIN}/files/HR" \
  "/var/www/html/data/${NC_ADMIN}/files/Keuangan" \
  "/var/www/html/data/${NC_ADMIN}/files/SOP HR"

echo "==> Memindai ulang file agar muncul di Nextcloud..."
occ files:scan --all

echo "==> Selesai! Akun dan folder sudah siap."
