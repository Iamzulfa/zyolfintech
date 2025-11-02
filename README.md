# 📱 TP Finance Clone (Flutter)

Aplikasi ini merupakan hasil implementasi dari desain **Figma** dan pedoman **Dokumen TP_ALL_IN_ONE**, yang berfokus pada pembuatan sistem manajemen keuangan pribadi dengan tampilan modern dan konsisten mengikuti *Design System* yang telah ditentukan.

---

## 🧩 1. Spesifikasi Aplikasi

| Kategori | Detail |
|-----------|--------|
| **Nama Proyek** | TP Finance Clone |
| **Platform** | Flutter (SDK ≥ 3.9.0) |
| **Bahasa Pemrograman** | Dart |
| **UI Framework** | Flutter Material 3 |
| **Struktur Proyek** | Modular (screens, widgets, models, utils, styles) |
| **Target Platform** | Android & iOS |
| **Dependensi Utama** | `intl` (untuk format mata uang & tanggal) |
| **Design Reference** | TP_ALL_IN_ONE UI Kit & Figma sample |
| **Tipe Data** | Dummy data (JSON-like di file model) |
| **Navigasi** | Named routes dengan `Navigator.pushNamed()` |
| **State Management** | Stateless (dummy static data, tanpa provider/bloc) |

---

## ⚙️ 2. Struktur Folder

lib/
├── main.dart → Entry point aplikasi
├── styles/design_system.dart → Warna, font, radius, spacing (Design System)
├── utils/formatters.dart → Fungsi helper (format tanggal & currency)
├── models/transaction_model.dart → Data model transaksi & dummy list
├── widgets/global/ → Komponen reusable (TopBar, Button, Card)
└── screens/ → Halaman utama aplikasi
├── home_screen.dart → Dashboard saldo & transaksi terkini
├── statistic_screen.dart → Statistik income dengan chart & breakdown
└── transaction_detail_screen.dart → Detail transaksi e-money / lainnya

---

## 💡 3. Fungsional Aplikasi

### 🏠 A. Home Screen
Tampilan utama menampilkan informasi saldo, tombol aksi, dan daftar transaksi terakhir.

- **Menampilkan saldo saat ini** (`YOUR BALANCE`)
- **Empat tombol utama:**
  - Transfer
  - Withdraw
  - Invest
  - Top Up  
- **Daftar transaksi terbaru**, menampilkan nama, tipe, nominal, dan tanggal.
- **Navigasi ke halaman detail transaksi** ketika salah satu transaksi ditekan.
- **Bottom navigation bar** dengan 4 tab (Home, Card, Stat, Profile).

---

### 📊 B. Statistic Screen
Menampilkan **grafik pemasukan (Income)** dan rincian kategori sumber pendapatan.

- **Ringkasan Total Income** dengan angka akumulatif.
- **Visualisasi berbentuk doughnut chart (placeholder)**.
- **Breakdown pemasukan:**
  - Monthly Salary (50%)
  - Passive Income (18%)
  - Freelance (17%)
  - Side Business (15%)
- Tombol navigasi bawah konsisten dengan halaman utama.

---

### 💳 C. Transaction Detail Screen
Menampilkan **rincian transaksi** yang dipilih dari halaman Home.

- Informasi meliputi:
  - Transaction ID
  - Date
  - Type of Transaction
  - Nominal & Admin (jika ada)
  - Recipient’s number
  - Status (Success/Completed)
  - Total (Nominal + Admin)
- Tombol **Back to Home** untuk kembali ke halaman utama.

---

## 🔄 4. Alur Aplikasi Berjalan

1. **Splash/Launch → Home Screen**
   - Pengguna langsung masuk ke dashboard saldo.
   - Data transaksi ditampilkan dari dummy list (`transaction_model.dart`).

2. **Home → Statistic Screen**
   - Pengguna memilih tab `Stat` dari bottom navigation.
   - Ditampilkan grafik dan breakdown pemasukan per kategori.

3. **Home → Transaction Detail**
   - Pengguna mengetuk salah satu transaksi di daftar.
   - Detail transaksi ditampilkan sesuai data model yang dikirim lewat argument route.

4. **Transaction Detail → Home**
   - Pengguna menekan tombol **Back to Home** untuk kembali ke halaman utama.

---

## 🎨 5. Design System (berdasarkan TP_ALL_IN_ONE)

| Elemen | Nilai |
|--------|-------|
| **Primary Color** | #6C3EF0 |
| **Primary Dark** | #4C1D95 |
| **Primary Soft** | #E9D5FF |
| **Background** | #F9FAFB |
| **Surface** | #FFFFFF |
| **Text Colors** | Primary (#111827), Secondary (#6B7280), Muted (#9CA3AF) |
| **Success / Error / Warning** | #16A34A / #DC2626 / #F59E0B |
| **Typography** | H1 (28px, 700), H2 (20px, 600), Subtitle (16px), Body (14–15px) |
| **Radius** | 8, 12, 16, 20, Full |
| **Spacing Scale** | xs=4, sm=8, md=12, lg=16, xl=20, x2l=24, x3l=32 |

---

## 🧭 6. Navigasi Utama

| Route | Deskripsi |
|--------|-----------|
| `/` | HomeScreen |
| `/statistic` | StatisticScreen |
| `/tx_detail` | TransactionDetailScreen |

---

## 🧠 7. Pengembangan Selanjutnya

Untuk melengkapi proyek sesuai spesifikasi penuh **TP_ALL_IN_ONE**:

- Implementasi **state management** (mis. `Provider` atau `Riverpod`)
- Integrasi **chart library** seperti `fl_chart` untuk grafik dinamis
- Penambahan **theme switching** (dark/light mode)
- Penambahan **API Service** dan local DB (Hive / SQLite)
- Penyesuaian dengan font resmi dari UI kit (mis. *Inter* atau *SF Pro Display*)

---

## 🚀 8. Cara Menjalankan

1. Pastikan Flutter SDK sudah terpasang (`flutter --version`)
2. Jalankan perintah berikut:
   ```bash
   flutter pub get
   flutter run
3. Pilih emulator Android/iOS atau perangkat fisik.