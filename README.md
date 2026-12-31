# SauceDemo: Test Scenarios & Automation (BDD)

Skenario testing manual dan automation untuk situs demo [SauceDemo](https://www.saucedemo.com),
ditulis dalam gaya BDD (Given/When/Then) dengan Robot Framework dan SeleniumLibrary.

## Isi repositori
| Bagian | Keterangan |
|---|---|
| `docs/skenario-manual.md` | 15 test case (TC01-TC15) dalam format Given/When/Then |
| `docs/test-plan.md` | Ruang lingkup, pendekatan, prioritas, dan risiko |
| `tests/login.robot` | Test login, kasus negatif, dan logout |
| `tests/belanja.robot` | Test pengurutan, keranjang, dan checkout |
| `resources/keywords.resource` | Keyword dan locator yang dipakai semua test |

## Cakupan
Login (valid, akun terkunci, kredensial salah, kolom kosong, akses tanpa login),
pengurutan produk, keranjang, checkout dengan verifikasi harga, pajak, dan total, serta logout.

Contoh skenario:

```robot
TC11 Checkout Berhasil
    [Tags]    TC11    smoke
    Given Pengguna Berada Di Form Checkout
    When Pengguna Mengirim Data Checkout    Budi    Santoso    40111
    Then Ringkasan Harga Sesuai
    And Pesanan Berhasil Diselesaikan
```

## Cara menjalankan
Prasyarat: Python 3.8+ dan Google Chrome.

```bash
python -m venv .venv
source .venv/bin/activate        # Git Bash/macOS/Linux
.venv\Scripts\activate           # Windows CMD/PowerShell
pip install -r requirements.txt

robot -d results tests                    # semua test
robot -d results -i smoke tests           # smoke test saja
robot -d results -i TC11 tests            # satu skenario
robot -d results -v SPEED:1s tests        # jeda 1 detik tiap aksi
robot -d results -v BROWSER:headlesschrome tests   # tanpa jendela browser
```

Laporan ada di `results/report.html` dan `results/log.html`.

## Hasil
_Diisi setelah run: X dari 15 test lulus pada <tanggal>, Chrome <versi>._

## Catatan
SauceDemo adalah situs demo publik untuk latihan. Hasil dapat berbeda jika situs berubah.

| Ringkasan laporan | Contoh log |
|---|---|
| ![report](docs/images/report.png) | ![log](docs/images/log.png) |

## Versi Cucumber (Gherkin)
Skenario yang sama (TC01-TC15) juga tersedia dalam format `.feature` di folder `features/`,
dijalankan lewat `robotframework-gherkin-parser`.

```bash
robot --parser GherkinParser -d results-feature features
robot --parser GherkinParser -d results-feature -i smoke features
```

Struktur: `features/*.feature` (skenario), `features/steps/langkah.resource` (definisi step),
dan `features/__init__.robot` (buka dan tutup browser).
