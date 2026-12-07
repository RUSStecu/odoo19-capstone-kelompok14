# Sistem Toko Ritel Sederhana (Point of Sale & Inventory) — Odoo 19 ERP

Repositori ini berisi konfigurasi infrastruktur Docker Compose untuk **Capstone Project Manajemen Proyek (Odoo 19 Community Edition)** — studi kasus pilot **Toko Ritel Mikro Sumber Rejeki, Malang**.

Sistem dijalankan menggunakan **konfigurasi standar tanpa modifikasi kode XML/Python (zero-code configuration)** dengan mengintegrasikan modul **Point of Sale (POS)**, **Inventory**, dan **Project** pada satu basis data PostgreSQL.

## Identitas Tim (Kelompok 14)

- **Mata Kuliah / Kelas:** Project Management — H (Semester 3)
- **Program Studi:** S1 Teknik Informatika, FST UIN Maulana Malik Ibrahim Malang
- **Anggota Tim:**
  - **Muhammad Farros Asy Syakur** (`250605110170`) — Project Manager
  - **Mochamad Alvin Afandi** (`250605110172`) — PIC Modul Point of Sale (POS)
  - **Andhika Fathy Fatih Ramadhana** (`250605110100`) — PIC Data & Modul Inventory

## Stack & Layanan

- **Odoo:** `odoo:19` (Community Edition) — Web UI di port `10019`, Live Chat di port `20019`
- **Database:** `postgres:18`
- **Modul Utama:** `point_of_sale`, `stock` (Inventory), `project`

## Cara Menjalankan Secara Lokal

1. **Clone repositori ini:**

   ```bash
   git clone https://github.com/RUSStecu/odoo19-capstone-kelompok14.git
   cd odoo19-capstone-kelompok14
   ```

2. **Siapkan file environment & konfigurasi Odoo:**

   ```bash
   cp .env.example .env
   cp etc/odoo.conf.example etc/odoo.conf
   ```

   Ubah `POSTGRES_PASSWORD` di `.env` dan `admin_passwd` di `etc/odoo.conf` sesuai kebutuhan lokal Anda.

3. **Jalankan container Docker:**

   ```bash
   docker compose up -d
   ```

4. **Akses Odoo 19:**

   Buka browser ke `http://localhost:10019`.

## Manajemen Container

- **Menjalankan:** `docker compose up -d`
- **Melihat status:** `docker compose ps`
- **Melihat log:** `docker compose logs -f odoo19`
- **Restart:** `docker compose restart`
- **Menghentikan:** `docker compose down`

## Struktur Direktori

```text
.
├── addons/                 # Direktori custom addons (kosong pada mode zero-code)
├── etc/
│   ├── logrotate           # Konfigurasi rotasi log Odoo
│   ├── odoo.conf.example   # Template konfigurasi Odoo (salin ke etc/odoo.conf)
│   └── requirements.txt    # Paket Python tambahan (opsional)
├── screenshots/            # Aset tangkapan layar referensi Docker Compose
├── .env.example            # Template kredensial PostgreSQL (salin ke .env)
├── .gitignore              # Mengecualikan data DB, filestore, session, log, dan kredensial
├── docker-compose.yml      # Definisi layanan odoo19 & postgres:18
├── entrypoint.sh           # Entrypoint container Odoo
├── LICENSE                 # Lisensi MIT
└── run.sh                  # Skrip helper setup awal (Linux/macOS)
```

## Catatan Keamanan

File sensitif dan data runtime seperti `.env`, `etc/odoo.conf`, `postgresql/`, `etc/filestore/`, `etc/sessions/`, dan `etc/odoo-server.log*` sengaja dikecualikan melalui `.gitignore` agar tidak ada data pelanggan maupun kredensial asli yang terekspos ke repositori publik.

## Kredit

Konfigurasi awal Docker Compose Odoo 19 diadaptasi dari [minhng92/odoo-19-docker-compose](https://github.com/minhng92/odoo-19-docker-compose) (MIT License).
