Feature: Belanja di SauceDemo
  Sebagai pengguna yang sudah login
  saya ingin memilih produk dan menyelesaikan pesanan

  @TC07
  Scenario: Urutkan produk dari harga termurah
    Given pengguna sudah login ke aplikasi
    When pengguna mengurutkan produk berdasarkan "Price (low to high)"
    Then harga produk pertama adalah "$7.99"

  @TC08
  Scenario: Urutkan produk nama Z ke A
    Given pengguna sudah login ke aplikasi
    When pengguna mengurutkan produk berdasarkan "Name (Z to A)"
    Then nama produk pertama adalah "Test.allTheThings() T-Shirt (Red)"

  @TC09 @smoke
  Scenario: Menambahkan dua produk ke keranjang
    Given pengguna sudah login ke aplikasi
    When pengguna menambahkan produk "Sauce Labs Backpack" ke keranjang
    And pengguna menambahkan produk "Sauce Labs Bike Light" ke keranjang
    Then badge keranjang menunjukkan "2"

  @TC10
  Scenario: Menghapus produk dari keranjang
    Given pengguna sudah login ke aplikasi
    And pengguna menambahkan produk "Sauce Labs Backpack" ke keranjang
    When pengguna menghapus produk "Sauce Labs Backpack" dari keranjang
    Then Badge Keranjang Tidak Tampil

  @TC11 @smoke
  Scenario: Checkout berhasil
    Given pengguna berada di form checkout dengan Backpack dan Bike Light di keranjang
    When pengguna mengisi data checkout "Budi" "Santoso" "40111"
    Then ringkasan harga menunjukkan item total "$39.98", pajak "$3.20", dan total "$43.18"
    And pengguna menyelesaikan pesanan

  @TC12 @TC13 @TC14
  Scenario Outline: Checkout gagal karena data tidak lengkap
    Given pengguna berada di form checkout dengan Backpack dan Bike Light di keranjang
    When pengguna mengisi data checkout "<depan>" "<belakang>" "<kodepos>"
    Then pesan error "<pesan>" ditampilkan

    Examples:
      | depan | belakang | kodepos | pesan                   |
      |       | Santoso  | 40111   | First Name is required  |
      | Budi  |          | 40111   | Last Name is required   |
      | Budi  | Santoso  |         | Postal Code is required |
