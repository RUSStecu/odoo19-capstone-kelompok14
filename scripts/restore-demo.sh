#!/usr/bin/env bash
set -euo pipefail

DB_NAME="${1:-kelompok14_demo}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_FILE="${SCRIPT_DIR}/../backup/odoo19_kelompok14_demo.sql.gz"

if [[ ! -f "$BACKUP_FILE" ]]; then
  echo "File backup tidak ditemukan: $BACKUP_FILE" >&2
  exit 1
fi

echo "Memastikan container PostgreSQL aktif..."
docker compose up -d db >/dev/null

echo "Membuat ulang database '$DB_NAME'..."
docker compose exec -T db psql -U odoo -d postgres -c "DROP DATABASE IF EXISTS \"${DB_NAME}\";"
docker compose exec -T db psql -U odoo -d postgres -c "CREATE DATABASE \"${DB_NAME}\" OWNER odoo;"

echo "Menyalin dan me-restore backup demo ke database '$DB_NAME'..."
docker compose cp "$BACKUP_FILE" db:/tmp/odoo19_kelompok14_demo.sql.gz
docker compose exec -T db sh -c "gzip -dc /tmp/odoo19_kelompok14_demo.sql.gz | psql -U odoo -q -d \"$DB_NAME\" && rm -f /tmp/odoo19_kelompok14_demo.sql.gz"

echo "Menjalankan layanan Odoo 19..."
docker compose up -d odoo19 >/dev/null

echo "Selesai! Akses Odoo di http://localhost:10019/web?db=${DB_NAME}"
echo "Login demo: admin@demo.local | Password: demo123"
