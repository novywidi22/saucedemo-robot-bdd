# Skenario Testing Manual: SauceDemo (BDD)

URL: https://www.saucedemo.com
Password semua akun: `secret_sauce`. Akun utama: `standard_user`; akun negatif: `locked_out_user`.

## Login
| ID | Given | When | Then | Status |
|---|---|---|---|---|
| TC01 | Di halaman login | Login dengan standard_user | Halaman Products tampil | |
| TC02 | Di halaman login | Login dengan locked_out_user | Pesan "Sorry, this user has been locked out." | |
| TC03 | Di halaman login | Login dengan password salah | Pesan "Username and password do not match" | |
| TC04 | Di halaman login | Klik Login tanpa mengisi apa pun | Pesan "Username is required" | |
| TC05 | Di halaman login | Isi username saja lalu klik Login | Pesan "Password is required" | |
| TC06 | Belum login | Buka /inventory.html langsung | Kembali ke login dengan pesan harus login | |

## Katalog dan keranjang
| ID | Given | When | Then | Status |
|---|---|---|---|---|
| TC07 | Sudah login | Urutkan Price (low to high) | Harga pertama $7.99 | |
| TC08 | Sudah login | Urutkan Name (Z to A) | Produk pertama Test.allTheThings() T-Shirt (Red) | |
| TC09 | Sudah login | Tambah Backpack dan Bike Light | Badge keranjang 2 | |
| TC10 | Backpack ada di keranjang | Klik Remove | Badge keranjang hilang | |
