param(
    [string]$DbName = "kelompok14_demo"
)

$ErrorActionPreference = "Stop"
$BackupFile = Join-Path $PSScriptRoot "..\backup\odoo19_kelompok14_demo.sql.gz"

if (-not (Test-Path $BackupFile)) {
    Write-Error "File backup tidak ditemukan: $BackupFile"
    exit 1
}

Write-Host "Memastikan container PostgreSQL aktif..."
docker compose up -d db | Out-Null

Write-Host "Membuat ulang database '$DbName'..."
docker compose exec -T db psql -U odoo -d postgres -c "DROP DATABASE IF EXISTS `"$DbName`";"
docker compose exec -T db psql -U odoo -d postgres -c "CREATE DATABASE `"$DbName`" OWNER odoo;"

Write-Host "Menyalin dan me-restore backup demo ke database '$DbName'..."
docker compose cp $BackupFile db:/tmp/odoo19_kelompok14_demo.sql.gz
docker compose exec -T db sh -c "gzip -dc /tmp/odoo19_kelompok14_demo.sql.gz | psql -U odoo -q -d $DbName && rm -f /tmp/odoo19_kelompok14_demo.sql.gz"

Write-Host "Menjalankan layanan Odoo 19..."
docker compose up -d odoo19 | Out-Null

Write-Host "Selesai! Akses Odoo di http://localhost:10019/web?db=$DbName"
Write-Host "Login demo: admin@demo.local | Password: demo123"
