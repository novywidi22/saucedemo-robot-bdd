*** Settings ***
Resource         ../resources/keywords.resource
Test Setup       Buka Aplikasi
Test Teardown    Close Browser

*** Test Cases ***
TC07 Urutkan Harga Termurah
    [Tags]    TC07
    Given Pengguna Sudah Login
    When Pengguna Mengurutkan Produk    lohi
    Then Elemen Pertama Berisi    inventory-item-price    $7.99

TC08 Urutkan Nama Z ke A
    [Tags]    TC08
    Given Pengguna Sudah Login
    When Pengguna Mengurutkan Produk    za
    Then Elemen Pertama Berisi    inventory-item-name    Test.allTheThings() T-Shirt (Red)

TC09 Tambah Dua Produk
    [Tags]    TC09    smoke
    Given Pengguna Sudah Login
    When Pengguna Menambahkan Produk    sauce-labs-backpack    sauce-labs-bike-light
    Then Badge Keranjang Menunjukkan    2

TC10 Hapus Produk
    [Tags]    TC10
    Given Pengguna Sudah Login
    And Pengguna Menambahkan Produk    sauce-labs-backpack
    When Pengguna Menghapus Produk    sauce-labs-backpack
    Then Badge Keranjang Tidak Tampil

TC11 Checkout Berhasil
    [Tags]    TC11    smoke
    Given Pengguna Berada Di Form Checkout
    When Pengguna Mengirim Data Checkout    Budi    Santoso    40111
    Then Ringkasan Harga Sesuai
    And Pesanan Berhasil Diselesaikan

TC12 First Name Kosong
    [Tags]    TC12
    Given Pengguna Berada Di Form Checkout
    When Pengguna Mengirim Data Checkout    ${EMPTY}    Santoso    40111
    Then Pesan Error Berisi    First Name is required

TC13 Last Name Kosong
    [Tags]    TC13
    Given Pengguna Berada Di Form Checkout
    When Pengguna Mengirim Data Checkout    Budi    ${EMPTY}    40111
    Then Pesan Error Berisi    Last Name is required

TC14 Postal Code Kosong
    [Tags]    TC14
    Given Pengguna Berada Di Form Checkout
    When Pengguna Mengirim Data Checkout    Budi    Santoso    ${EMPTY}
    Then Pesan Error Berisi    Postal Code is required
