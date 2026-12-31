# Test Plan: SauceDemo

## 1. Tujuan
Memastikan alur belanja utama SauceDemo (login, katalog, keranjang, checkout, logout) berfungsi sesuai harapan, dan menyediakan regresi otomatis yang bisa dijalankan ulang.

## 2. Ruang lingkup
**Dalam lingkup**
- Login: akun valid, akun terkunci, kredensial salah, kolom kosong, akses halaman tanpa login.
- Katalog: pengurutan produk berdasarkan harga dan nama.
- Keranjang: tambah dan hapus produk, badge jumlah item.
- Checkout: validasi form, perhitungan item total, pajak, dan total, serta konfirmasi pesanan.
- Logout.

**Di luar lingkup**
- Pembayaran nyata, pengujian performa dan beban, dan pengujian keamanan mendalam.
- Browser selain Chrome versi terbaru.
- Akun `problem_user`, `performance_glitch_user`, dan `visual_user` (hanya mungkin diuji manual sebagai eksploratif).

## 3. Pendekatan
| Jenis | Cara | Alat |
|---|---|---|
| Manual | Skenario Given/When/Then dengan catatan Pass/Fail | `docs/skenario-manual.md` |
| Automation | Skenario BDD yang sama (TC01-TC15) | Robot Framework + SeleniumLibrary |

## 4. Prioritas
| Prioritas | Skenario | Alasan |
|---|---|---|
| Tinggi | TC01, TC09, TC11, TC15 (tag `smoke`) | Jalur utama pembelian; kegagalannya menghentikan alur bisnis |
| Sedang | TC02-TC06, TC12-TC14 | Validasi dan kasus negatif |
| Rendah | TC07, TC08, TC10 | Fitur pendukung |

## 5. Lingkungan dan data uji
- URL: https://www.saucedemo.com
- Browser: Chrome terbaru, mode incognito (mencegah popup password menutupi halaman).
- Akun: `standard_user` dan `locked_out_user`, password `secret_sauce`.
- Produk uji: Sauce Labs Backpack ($29.99) dan Sauce Labs Bike Light ($9.99).

## 6. Risiko dan mitigasi
| Risiko | Dampak | Mitigasi |
|---|---|---|
| Situs demo berubah atau lambat | Test gagal bukan karena bug | Jalankan ulang sebelum melaporkan bug; batas tunggu dapat diatur (`TIMEOUT`) |
| Locator berubah saat UI diperbarui | Test rusak | Semua locator terpusat di `resources/keywords.resource` dan memakai atribut `data-test` |
| Popup password Chrome menutupi halaman | Klik gagal | Browser dijalankan dalam mode incognito |

## 7. Kriteria
- **Lulus:** semua test smoke Pass dan tidak ada bug Critical atau Major yang terbuka.
- **Gagal:** ada test smoke yang Fail karena bug aplikasi, bukan karena masalah lingkungan.

## 8. Deliverable
Skenario manual, kode automation, laporan Robot Framework (`report.html` dan `log.html`), dan bug report jika ada temuan.
