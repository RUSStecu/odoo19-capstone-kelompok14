# Ringkasan Implementasi, Tata Kelola, dan Pengujian Proyek (Kelompok 14)

## 1. Identitas Proyek

- **Judul Produk:** Sistem Toko Ritel Sederhana (*Point of Sale & Inventory*) Berbasis Odoo 19 ERP
- **Studi Kasus Pilot:** Toko Ritel Mikro Sumber Rejeki, Malang
- **Pendekatan Teknis:** Konfigurasi standar *zero-code* pada **Odoo 19 Community Edition** (tanpa modifikasi kode XML/Python)
- **Modul Terintegrasi:** `Point of Sale` (`point_of_sale`), `Inventory` (`stock`), `Project` (`project`)
- **Periode Proyek:** 5–12 Oktober 2026 (8 Hari Kerja)

### Tim Pelaksana (Kelas Project Management – H / Semester 3)
| Peran | Nama | NIM | Fokus Tanggung Jawab |
| :--- | :--- | :--- | :--- |
| Project Manager | Muhammad Farros Asy Syakur | `250605110170` | Scope, jadwal CPM/Gantt, EVM, koordinasi & penutupan |
| PIC Modul POS | Mochamad Alvin Afandi | `250605110172` | Konfigurasi POS, PPN 11%, pembayaran Tunai/Kartu, struk & simulasi transaksi |
| PIC Data & Inventory | Andhika Fathy Fatih Ramadhana | `250605110100` | Master 3 SKU, stok awal 50 unit/SKU, validasi pemotongan stok *real-time* |

---

## 2. Katalog Produk Pilot & Hasil Simulasi Transaksi

- **Master SKU & Stok Awal (`50,00` unit/SKU):**
  - `Kopi Susu Gula Aren` — Rp18.000
  - `Roti Cokelat` — Rp12.000
  - `Teh Manis Dingin` — Rp8.000
- **Tarif Pajak:** PPN 11% (*Non-luxury Good Taxes*)
- **Simulasi Penjualan & Rekonsiliasi Closing Register:**
  - **Order 1001:** Total Rp53.280 (Subtotal Rp48.000 + PPN 11% Rp5.280), Tunai Rp60.000, kembalian Rp6.720
  - **Order 1002:** Total Rp51.060 (Subtotal Rp46.000 + PPN 11% Rp5.060), Kartu (Card) Rp51.060
  - **Rekonsiliasi Kas (`Closing Register`):** Opening Cash Rp100.000 + penjualan tunai Rp53.280 = Kas akhir Rp153.280; Card Rp51.060; **Selisih absolut $\Delta\text{Kas} = \text{Rp0,00}$**
  - **Stok *On hand* Pascapenjualan:** Kopi `47` unit, Roti `48` unit, Teh `48` unit

---

## 3. Rekapitulasi Pengujian Black-Box (`12` Skenario — `91,7%` Lulus Penuh)

| Test ID | Skenario Pengujian | Hasil Diharapkan | Bukti Gambar | Status |
| :--- | :--- | :--- | :--- | :--- |
| `TC01` | Menampilkan master produk | 3 produk harga benar (`18k`, `12k`, `8k`) | [08-inventory-katalog-stok-awal.png](../screenshots/08-inventory-katalog-stok-awal.png) | Lulus |
| `TC02` | Inisialisasi saldo stok awal | `50,00` unit per produk (*On hand*) | [08-inventory-katalog-stok-awal.png](../screenshots/08-inventory-katalog-stok-awal.png) | Lulus |
| `TC03` | Perhitungan subtotal keranjang | `Rp48.000` (1001) & `Rp46.000` (1002) | [09-pos-transaksi-order-1001.png](../screenshots/09-pos-transaksi-order-1001.png) | Lulus |
| `TC04` | Perhitungan pajak otomatis 11% | `Rp5.280` (1001) & `Rp5.060` (1002) | [09-pos-transaksi-order-1001.png](../screenshots/09-pos-transaksi-order-1001.png) | Lulus |
| `TC05` | Pembayaran tunai & kembalian | Tunai `Rp60.000`, kembalian `Rp6.720` | [10-pos-pembayaran-kembalian.png](../screenshots/10-pos-pembayaran-kembalian.png) | Lulus |
| `TC06` | Pembayaran kartu (Card) | Tercatat `Rp51.060` pada jurnal Card | [12-pos-closing-register-selisih-0.png](../screenshots/12-pos-closing-register-selisih-0.png) | Lulus |
| `TC07` | Penerbitan struk data transaksi | Item, subtotal, pajak, total, bayar, QR | [11-pos-struk-digital-qr.png](../screenshots/11-pos-struk-digital-qr.png) | Lulus |
| `TC08` | Kustomisasi identitas struk | Logo & nama toko sendiri; change (+) | [11-pos-struk-digital-qr.png](../screenshots/11-pos-struk-digital-qr.png) | Sebagian |
| `TC09` | Rekonsiliasi kas dan kartu | Selisih kas & kartu absolut `Rp0,00` | [12-pos-closing-register-selisih-0.png](../screenshots/12-pos-closing-register-selisih-0.png) | Lulus |
| `TC10` | Pemotongan stok otomatis *real-time* | Kopi: `47`, Roti: `48`, Teh: `48` unit | [08-inventory-katalog-stok-awal.png](../screenshots/08-inventory-katalog-stok-awal.png) & [12-pos-closing-register-selisih-0.png](../screenshots/12-pos-closing-register-selisih-0.png) | Lulus |
| `TC11` | Penugasan task & log Chatter | Assignee, tenggat, & log progres tercatat | [06-graph-view-workload.png](../screenshots/06-graph-view-workload.png) & [07-chatter-komunikasi.png](../screenshots/07-chatter-komunikasi.png) | Lulus |
| `TC12` | Pelacakan status papan Kanban | Perpindahan backlog ke done sesuai progres | [01-kanban-scope-awal.png](../screenshots/01-kanban-scope-awal.png) → [13-kanban-progres-akhir.png](../screenshots/13-kanban-progres-akhir.png) | Lulus |

---

## 4. Evaluasi Penerimaan Pengguna (`UAT`, $N = 3$ Responden)

| Butir | Pernyataan Evaluasi | Rerata (1–5) | Skor (%) | Kategori |
| :--- | :--- | :---: | :---: | :--- |
| `U1` | Tampilan kasir mudah dipahami | `4,67` | `93,3%` | Sangat Baik |
| `U2` | Memilih produk & ubah kuantitas mudah | `4,33` | `86,7%` | Sangat Baik |
| `U3` | Total, pajak, & kembalian sesuai harapan | `4,33` | `86,7%` | Sangat Baik |
| `U4` | Struk memuat informasi yang cukup | `3,67` | `73,3%` | Baik |
| `U5` | Saldo stok mudah dipantau di Inventory | `4,33` | `86,7%` | Sangat Baik |
| `U6` | Bersedia memakai sistem untuk operasional | `4,33` | `86,7%` | Sangat Baik |
| **TOTAL** | **Rata-rata Agregat UAT** | **`4,28`** | **`85,6%`** | **Sangat Baik ($\ge 81\%$)** |

---

## 5. Capaian Jadwal & Biaya (`EVM`)

- **Jadwal (`SPI = 1,00`):** Selesai dalam 8 hari kerja (5–12 Oktober 2026); 4 milestone tercapai 100%.
- **Biaya (`CPI = 1,04`):** Rencana tenaga kerja Rp725.000 (29 jam @ Rp25.000/jam); realisasi aktual Rp700.000 (28 jam), efisiensi 3,4% (−Rp25.000). Modal kas awal laci Rp100.000 dipisahkan dari basis EVM biaya karena kembali utuh saat *closing register*.
