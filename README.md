# WA!JU! — Platform Penyewaan Busana Online

*Temukan, pilih, dan sewa busana favoritmu — kapan saja, di mana saja.*

---

## 📸 Tampilan Antarmuka

| Halaman | Preview |
|---------|---------|
| **Landing Page** | ![Landing Page](screenshots/halaman_utama.png) |
| **Beranda** | ![Beranda](screenshots/halaman_beranda.png) |
| **Katalog Busana** | ![Katalog](screenshots/halaman_katalog.png) |
| **Detail & Keranjang** | ![Keranjang](screenshots/halaman_keranjang.png) |
| **Pembayaran** | ![Pembayaran](screenshots/halaman_pembayaran.png) |
| **Nota PDF** | ![Nota](screenshots/halaman_nota.png) |
| **Dashboard Admin** | ![Admin](screenshots/halaman_admin.png) |

---

## 📋 Daftar Isi

- [Tentang WAJU](#-tentang-waju)
- [Fitur](#-fitur)
- [Teknologi yang Digunakan](#️-teknologi-yang-digunakan)
- [Struktur Proyek](#-struktur-proyek)
- [Cara Menjalankan](#-cara-menjalankan)
- [Struktur Database](#️-struktur-database)
- [Alur Penggunaan](#-alur-penggunaan)

---

## 🧾 Tentang WAJU

**WAJU** adalah platform web penyewaan busana yang menghubungkan penyewa dengan pemilik busana. Pengguna dapat menelusuri katalog busana berdasarkan ukuran, menambahkan pilihan ke keranjang, melakukan pemesanan dengan memilih tanggal sewa dan pengembalian, hingga mengunduh nota transaksi dalam format PDF.

Platform ini memiliki dua sisi: **antarmuka pengguna** untuk pelanggan yang ingin menyewa, dan **panel admin** untuk pemilik toko dalam mengelola busana, memantau pesanan, dan mengonfigurasi informasi toko.

---

## ✨ Fitur

### 👤 Pengguna (Customer)

- **Registrasi & Login** — Buat akun dengan username, email, dan password; sesi dikelola menggunakan PHP Session
- **Beranda** — Tampilan utama setelah login dengan ringkasan busana tersedia
- **Katalog Busana** — Jelajahi semua busana atau filter berdasarkan ukuran (S / M / L) lengkap dengan foto, harga, kategori, dan rating
- **Pencarian Busana** — Cari busana secara real-time berdasarkan nama atau kategori
- **Detail Busana** — Lihat deskripsi lengkap, ketersediaan stok per ukuran, dan informasi pemilik busana
- **Keranjang Sewa** — Tambah busana ke keranjang dengan pemilihan ukuran, tanggal sewa, dan tanggal pengembalian; sistem otomatis menandai tanggal yang sudah lewat dengan indikator warna
- **Pembayaran & Checkout** — Konfirmasi pemesanan dengan input data penyewa (nama, NIK, kontak, alamat); kebijakan pembatalan maksimal 24 jam sebelum pengambilan
- **Nota/Struk PDF** — Unduh nota transaksi resmi dalam format PDF menggunakan library dompdf
- **Riwayat Penyewaan** — Pantau semua transaksi sewa aktif dan selesai
- **Status Waktu Sewa** — Lihat detail waktu mulai dan jadwal pengembalian tiap item
- **Denda Keterlambatan** — Informasi denda otomatis apabila pengembalian busana melebihi batas waktu
- **Pengaturan Akun** — Ubah foto profil, username, email, dan data personal

### 🛠️ Admin (Pemilik Toko)

- **Login Admin** — Autentikasi terpisah dari akun pengguna biasa
- **Dashboard** — Ringkasan data toko; sistem mengarahkan otomatis ke halaman pengaturan jika profil toko belum lengkap
- **Kelola Busana** — Tambah busana baru via modal form, edit data busana (nama, kategori, harga, stok), dan hapus busana dari katalog
- **Data Pelanggan** — Lihat daftar akun pengguna yang terdaftar di platform
- **Manajemen Pesanan** — Pantau dan kelola semua transaksi penyewaan yang masuk
- **Pengaturan Toko** — Konfigurasi nama toko, deskripsi, kontak, alamat, jam buka-tutup, dan foto toko

---

## 🛠️ Teknologi yang Digunakan

| Teknologi | Versi | Keterangan |
|-----------|-------|------------|
| **PHP** | 8.1+ | Backend, logika server, session management |
| **MySQL** | 8.0+ | Relational database |
| **Bootstrap** | 5.3 | Framework CSS UI (disimpan lokal) |
| **Font Awesome** | 6.0 | Ikon antarmuka |
| **Google Fonts** | — | Tipografi Poppins |
| **dompdf** | Latest | Generate nota transaksi PDF |
| **phpMyAdmin** | 5.2 | Tools manajemen database saat development |
| **XAMPP** | — | Local development server (Apache + MySQL) |

---

## 📁 Struktur Proyek

```
waju/
│
├── 📂 bootstrap/                    # Bootstrap 5 CSS & JS (lokal, offline)
│
├── 📂 database/                     # File SQL untuk setup awal database
│   ├── dataakun.sql                 # Schema & seed data akun pengguna
│   ├── databaju.sql                 # Schema & seed data busana
│   ├── datatoko.sql                 # Schema & seed data toko/admin
│   └── toko.sql                     # Schema lengkap tabel toko dengan slot tanggal
│
├── 📂 img/                          # Seluruh aset gambar
│   ├── icon/                        # Logo, ikon navbar, dan ikon UI
│   ├── foto/                        # Foto profil pengguna & background halaman
│   ├── foto_kostum/                 # Foto produk busana
│   ├── data_kostum/                 # Data gambar busana
│   ├── data_pengguna/               # Data gambar pengguna
│   └── data_toko/                   # Data gambar toko
│
├── 📂 mysql_database/               # Script PHP untuk operasi database
│   ├── connect_database.php         # Konfigurasi & koneksi ke MySQL
│   ├── login.php                    # Autentikasi login pengguna
│   ├── login_admin.php              # Autentikasi login admin
│   ├── logout.php                   # Hapus session & redirect ke landing page
│   ├── signup.php                   # Registrasi akun pengguna baru
│   ├── signup_admin.php             # Registrasi akun admin/toko baru
│   ├── pembayaran.php               # Proses transaksi & simpan data pemesanan
│   ├── masukkan_keranjang.php       # Tambah item beserta detail sewa ke keranjang
│   ├── hapus_keranjang.php          # Hapus item dari keranjang
│   ├── pencarian.php                # Query pencarian busana ke database
│   ├── update_data_pengguna.php     # Update profil pengguna (umum)
│   ├── update_data_pengguna_khusus.php  # Update data spesifik pengguna
│   ├── update_data_admin.php        # Update profil & pengaturan admin
│   └── bulan.php                    # Helper: konversi angka bulan ke nama bulan
│
├── 📂 navbar/                       # Komponen navigasi bar (reusable)
│   └── navbar2.html
│
├── 📂 footer/                       # Komponen footer (reusable)
│   ├── footer.html
│   └── footer.css
│
├── 📂 halaman_utama/                # Landing page (sebelum login)
│   ├── halaman_utama.html
│   ├── halaman_utama.css
│   └── halaman_utama.js
│
├── 📂 halaman_registrasi/           # Halaman daftar akun baru
│   └── registrasi.php
│
├── 📂 halaman_masuk/                # Halaman login pengguna
│   ├── halaman_masuk.php
│   └── halaman_masuk.css
│
├── 📂 halaman_masuk_admin/          # Halaman login admin
│   ├── halaman_masuk_admin.php
│   └── halaman_masuk_admin.css
│
├── 📂 halaman_daftar_admin/         # Halaman registrasi akun admin
│   ├── halaman_daftar_admin.php
│   └── halaman_daftar_admin.css
│
├── 📂 halaman_beranda/              # Beranda utama setelah login
│   └── halaman_beranda.php
│
├── 📂 halaman_katalog/              # Katalog busana
│   ├── halaman_katalog.php          # Tampil semua busana
│   ├── halaman_katalog_s.php        # Filter ukuran S
│   ├── halaman_katalog_m.php        # Filter ukuran M
│   └── halaman_katalog_l.php        # Filter ukuran L
│
├── 📂 halaman_pencarian/            # Halaman hasil pencarian
│   └── halaman_pencarian.php
│
├── 📂 halaman_keranjang/            # Keranjang sewa
│   └── Halaman_keranjang.php        # Tampil item keranjang + indikator tanggal
│
├── 📂 halaman_pembayaran/           # Checkout & konfirmasi pemesanan
│   └── halaman_pembayaran.php       # Form data penyewa + kebijakan pembatalan
│
├── 📂 halaman_nota/                 # Halaman nota transaksi
│   ├── halaman_nota.php             # Tampil nota setelah pembayaran
│   └── dompdf/                      # Library generate PDF
│
├── 📂 nota/                         # Export nota ke file PDF
│   └── export.php
│
├── 📂 halaman_list_baru/            # Manajemen sewa pengguna (versi aktif)
│   ├── list_sewa.php                # Daftar semua sewa aktif milik pengguna
│   ├── riwayat_penyewaan.php        # Riwayat lengkap transaksi selesai
│   ├── waktu_penyewaan.php          # Detail jadwal & waktu sewa per item
│   └── halaman_denda.php            # Kalkulasi & informasi denda keterlambatan
│
├── 📂 halaman_pengaturan_user/      # Pengaturan profil pengguna
│   └── halaman_pengaturan_user.php
│
├── 📂 halaman_admin/                # Panel admin
│   ├── dashboard.php                # Dashboard utama admin
│   ├── kelola_busana.php            # CRUD busana via modal form
│   ├── pelanggan.html               # Daftar pelanggan terdaftar
│   ├── pesanan.html                 # Manajemen pesanan masuk
│   ├── pengaturan.php               # Konfigurasi profil toko
│   └── script.js                    # JavaScript untuk fungsi admin
│
├── 📂 halaman_list/                 # Versi lama halaman list (tidak aktif)
└── 📂 versi 1.0/                    # Arsip versi pertama project
```

---

## 🚀 Cara Menjalankan

### Prasyarat
- **XAMPP** (disarankan v8.1+) — sudah termasuk Apache, PHP, dan MySQL
- Browser modern (Chrome, Firefox, Edge)

### Langkah-langkah

**1. Letakkan project di htdocs**
```
C:\xampp\htdocs\waju\
```

**2. Jalankan XAMPP Control Panel**
- Aktifkan modul **Apache** dan **MySQL**

**3. Buat Database & Import SQL**
- Buka `http://localhost/phpmyadmin`
- Buat database baru bernama `waju`
- Klik tab **Import**, upload file SQL berikut **sesuai urutan**:

```
1. database/dataakun.sql
2. database/databaju.sql
3. database/datatoko.sql
4. database/toko.sql
```

**4. Sesuaikan Konfigurasi Database** *(jika diperlukan)*

Buka `mysql_database/connect_database.php`:

```php
$sname    = "localhost";   // Host database
$unmae    = "root";        // Username MySQL
$password = "";            // Password MySQL (kosong = default XAMPP)
$db_name  = "waju";        // Nama database
```

**5. Akses Website**

```
http://localhost/waju/halaman_utama/halaman_utama.html
```

---

## 🗄️ Struktur Database

Database: `waju`

### `dataakun` — Akun Pengguna
Menyimpan data seluruh pengguna terdaftar: username, email, password (MD5), foto profil, dan informasi personal seperti NIK, kontak, dan alamat.

### `datatoko` — Akun Admin / Toko
Menyimpan data akun pemilik toko: nama toko, deskripsi, rating, jam operasional, kontak, alamat, foto toko, dan kredensial login admin.

### `toko` — Katalog Busana
Tabel inti yang menyimpan seluruh data busana yang tersedia untuk disewa:

| Kolom | Keterangan |
|-------|------------|
| `id_baju` | Primary key busana |
| `nama_baju`, `kategori_baju` | Identitas busana |
| `harga_baju` | Harga sewa per periode |
| `rating_baju` | Rating busana |
| `foto_baju` | Path foto busana |
| `deskripsi_baju` | Deskripsi lengkap |
| `status_tersedia` | Boolean ketersediaan |
| `ukuran_s`, `ukuran_m`, `ukuran_l` | Stok per ukuran |
| `jumlah_baju` | Total stok (computed column otomatis) |
| `tersewa_baju_s/m/l` | Jumlah stok yang sedang disewa per ukuran |
| `jumlah_tersewa` | Total sedang disewa (computed column otomatis) |
| `tanggal_1_s/m/l` ... `tanggal_N_s/m/l` | Slot tanggal pengembalian per ukuran |
| `nama_pemilik`, `kontak_pemilik`, `alamat_pemilik` | Info pemilik busana |

### `keranjang` — Keranjang & Transaksi Sewa
Menyimpan setiap item pemesanan aktif per pengguna, mencakup detail penyewa (nama, NIK, kontak, alamat), jadwal sewa dan pengembalian (tanggal, bulan, tahun), pilihan ukuran, status busana, dan referensi ke tabel `toko`.

---

## 🔄 Alur Penggunaan

### Alur Pengguna

```
[Landing Page]
      │
      ├─── Belum punya akun ──► [Registrasi] ──► Login
      │
      └─── Sudah punya akun ──► [Login]
                                     │
                               [Beranda]
                                     │
              ┌──────────────────────┼──────────────────────┐
              │                      │                       │
        [Katalog]              [Pencarian]            [List Sewa]
         (S/M/L)                    │                       │
              │                  [Detail]            [Riwayat]
              │                      │               [Waktu Sewa]
              └──────────────────────┘               [Denda]
                           │
                     [Keranjang]
                           │
                    [Pembayaran]
                    (isi data diri)
                           │
                      [Nota PDF]
                     (unduh struk)
```

### Alur Admin

```
[Login Admin]
      │
[Dashboard]
(redirect ke Pengaturan jika profil toko belum lengkap)
      │
      ├── [Kelola Busana] ── Tambah / Edit / Hapus busana
      ├── [Pesanan] ──────── Pantau transaksi masuk
      ├── [Pelanggan] ────── Lihat daftar pengguna terdaftar
      └── [Pengaturan] ───── Lengkapi profil & info toko
```

---

## ⚠️ Catatan Pengembangan

- Password dienkripsi menggunakan **MD5**
- Bootstrap disimpan **secara lokal** — halaman tetap tampil tanpa koneksi internet