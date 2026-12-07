# Sistem Toko Ritel Sederhana (Point of Sale & Inventory) — Odoo 19 ERP

Repositori ini berisi konfigurasi infrastruktur Docker Compose, **backup database demo ter-sanitasi**, serta dokumentasi dan bukti implementasi **Capstone Project Manajemen Proyek (Odoo 19 Community Edition)** untuk studi kasus pilot **Toko Ritel Mikro Sumber Rejeki, Malang**.

Sistem dikembangkan dengan pendekatan **zero-code configuration** (menggunakan modul standar Odoo 19: **Point of Sale**, **Inventory**, dan **Project** pada satu basis data PostgreSQL tanpa modifikasi kode XML/Python).

---

## Identitas Kelompok & Pengampu

- **Mata Kuliah / Kelas:** Project Management — H (Semester 3)
- **Program Studi:** S1 Teknik Informatika, FST UIN Maulana Malik Ibrahim Malang
- **Dosen Pengampu:** Supriyono, M.Kom & Linda Salma Angreani, M.T
- **Periode Proyek:** 5–12 Oktober 2026 (8 Hari Kerja)

| Peran | Nama | NIM |
| :--- | :--- | :--- |
| **Ketua / Project Manager** | Muhammad Farros Asy Syakur | `250605110170` |
| **Anggota / PIC Modul POS** | Mochamad Alvin Afandi | `250605110172` |
| **Anggota / PIC Data & Inventory** | Andhika Fathy Fatih Ramadhana | `250605110100` |

---

## Ringkasan Hasil Proyek & Pengujian

Detail lengkap spesifikasi, WBS, CPM, EVM, 12 kasus uji black-box, dan UAT tersedia di [docs/RINGKASAN_PROYEK.md](docs/RINGKASAN_PROYEK.md).

- **Fitur Terimplementasi (`F-01` s.d. `F-09`):** Master 3 SKU (`Kopi Susu Gula Aren`, `Roti Cokelat`, `Teh Manis Dingin`), stok awal `50,00` unit/SKU, kasir POS, pajak otomatis PPN 11%, pembayaran Tunai & Kartu, struk digital ber-QR faktur, *Closing Register*, pemotongan stok *real-time* (`47`/`48`/`48`), serta papan proyek Odoo (`Kanban`, `Gantt`, `Graph View`, `Chatter`).
- **Audit Kas & Stok:** Order `1001` (Rp53.280, Tunai Rp60.000, kembalian Rp6.720) & Order `1002` (Rp51.060, Card); *Closing Register* Kas akhir Rp153.280, Card Rp51.060, **selisih absolut $\Delta\text{Kas} = \text{Rp0,00}$**.
- **Pengujian Black-Box:** `11/12` kasus uji Lulus penuh (`91,7%`), `1` Sebagian (`TC08` identitas struk).
- **UAT ($N = 3$):** Skor agregat **`85,6%`** (*Sangat Baik*).
- **Kinerja Jadwal & Biaya (EVM):** `SPI = 1,00` (8 hari tepat waktu), `CPI = 1,04` (realisasi Rp700.000 vs rencana Rp725.000).

---

## Cara Menjalankan & Restore Database Demo (Untuk Dosen / Penguji)

### Prasyarat
- [Docker](https://docs.docker.com/get-docker/) & Docker Compose (`docker compose`)
- Git

### Langkah Setup

1. **Clone repositori ini:**

   ```bash
   git clone https://github.com/RUSStecu/odoo19-capstone-kelompok14.git
   cd odoo19-capstone-kelompok14
   ```

2. **Siapkan file konfigurasi lokal:**

   **Windows (PowerShell):**
   ```powershell
   Copy-Item .env.example .env
   Copy-Item etc/odoo.conf.example etc/odoo.conf
   ```

   **Linux / macOS (Bash):**
   ```bash
   cp .env.example .env
   cp etc/odoo.conf.example etc/odoo.conf
   ```

3. **Jalankan container & restore database demo Kelompok 14:**

   Skrip berikut akan menyalakan `db` (`postgres:18`), me-restore backup [backup/odoo19_kelompok14_demo.sql.gz](backup/odoo19_kelompok14_demo.sql.gz) ke database `kelompok14_demo`, lalu menyalakan `odoo19`:

   **Windows (PowerShell):**
   ```powershell
   .\scripts\restore-demo.ps1
   ```

   **Linux / macOS (Bash):**
   ```bash
   bash scripts/restore-demo.sh
   ```

4. **Login ke Odoo 19:**

   Buka `http://localhost:10019/web?db=kelompok14_demo` di browser dan gunakan salah satu akun demo yang sudah disanitasi berikut:

   | Peran | Email / Login | Password |
   | :--- | :--- | :--- |
   | Administrator / Project Manager | `admin@demo.local` | `demo123` |
   | PIC Point of Sale (POS) | `kasir.pos@demo.local` | `demo123` |
   | PIC Inventory | `inventory@demo.local` | `demo123` |

> [!NOTE]
> Semua alamat email, nomor telepon, dan kata sandi asli pada database demo telah disanitasi agar tidak ada kredensial atau data pribadi yang terekspos di repositori publik.

---

## Galeri Bukti Implementasi (`screenshots/`)

### 1. Manajemen Proyek di Odoo Project (Scope, Jadwal, Beban Kerja & Komunikasi)

| Kanban Scope Awal (`Gambar 1.1`) | Diagram Jaringan CPM (`Gambar 2.1`) |
| :---: | :---: |
| ![Kanban Scope Awal](screenshots/01-kanban-scope-awal.png) | ![Network Diagram CPM](screenshots/02-network-diagram-cpm.png) |

| Gantt Chart Linimasa (`Gambar 2.2`) | Gantt Baseline & Milestone (`Gambar 2.3`) |
| :---: | :---: |
| ![Gantt Linimasa](screenshots/03-gantt-chart-linimasa.png) | ![Gantt Baseline](screenshots/04-gantt-baseline-milestone.png) |

| Cost Baseline & Kurva S EVM (`Gambar 3.1`) | Graph View Beban Kerja (`Gambar 4.1`) |
| :---: | :---: |
| ![Cost Baseline EVM](screenshots/05-cost-baseline-evm.png) | ![Graph View Workload](screenshots/06-graph-view-workload.png) |

| Chatter Komunikasi & Assignees (`Gambar 5.1`) | Kanban Progres Akhir (`Gambar 6.6`) |
| :---: | :---: |
| ![Chatter Komunikasi](screenshots/07-chatter-komunikasi.png) | ![Kanban Progres Akhir](screenshots/13-kanban-progres-akhir.png) |

### 2. Implementasi Modul Inventory & Point of Sale (`Gambar 6.1`–`6.5`)

| Katalog & Stok Awal 50 Unit (`Gambar 6.1`) | Transaksi Order 1001 di POS (`Gambar 6.2`) |
| :---: | :---: |
| ![Katalog Inventory](screenshots/08-inventory-katalog-stok-awal.png) | ![Transaksi Order 1001](screenshots/09-pos-transaksi-order-1001.png) |

| Pembayaran Tunai & Kembalian (`Gambar 6.3`) | Struk Digital Ber-QR Faktur (`Gambar 6.4`) |
| :---: | :---: |
| ![Pembayaran Kembalian](screenshots/10-pos-pembayaran-kembalian.png) | ![Struk Digital QR](screenshots/11-pos-struk-digital-qr.png) |

| Closing Register Selisih Rp0,00 (`Gambar 6.5`) |
| :---: |
| ![Closing Register](screenshots/12-pos-closing-register-selisih-0.png) |

---

## Struktur Repositori

```text
.
├── addons/                               # Direktori custom addons (kosong pada mode zero-code)
├── backup/
│   └── odoo19_kelompok14_demo.sql.gz     # Backup database demo Odoo 19 (sudah disanitasi)
├── docs/
│   └── RINGKASAN_PROYEK.md               # Ringkasan spesifikasi, black-box, UAT, dan EVM
├── etc/
│   ├── logrotate                         # Konfigurasi rotasi log Odoo
│   ├── odoo.conf.example                 # Template konfigurasi Odoo (salin ke etc/odoo.conf)
│   └── requirements.txt                  # Paket Python tambahan (opsional)
├── screenshots/                          # 13 tangkapan layar bukti implementasi Kelompok 14
├── scripts/
│   ├── restore-demo.ps1                  # Skrip restore database demo (Windows PowerShell)
│   └── restore-demo.sh                   # Skrip restore database demo (Linux / macOS)
├── .env.example                          # Template kredensial PostgreSQL (salin ke .env)
├── .gitattributes                        # Menjaga line-ending LF untuk skrip shell (*.sh)
├── .gitignore                            # Mengecualikan data DB lokal, filestore, session, log, .env
├── docker-compose.yml                    # Definisi layanan odoo19 & postgres:18
├── entrypoint.sh                         # Entrypoint container Odoo
├── LICENSE                               # Lisensi MIT
└── README.md                             # Dokumentasi utama repositori
```

---

## Kredit

Konfigurasi awal Docker Compose Odoo 19 diadaptasi dari [minhng92/odoo-19-docker-compose](https://github.com/minhng92/odoo-19-docker-compose) (MIT License).
