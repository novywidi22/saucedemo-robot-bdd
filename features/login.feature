Feature: Login dan logout SauceDemo
  Sebagai pengguna terdaftar
  saya ingin login dan logout
  agar dapat berbelanja dengan aman

  @TC01 @smoke
  Scenario: Login berhasil dengan akun valid
    Given Pengguna Berada Di Halaman Login
    When pengguna login dengan username "standard_user" dan password "secret_sauce"
    Then halaman Products ditampilkan

  @TC02 @TC03 @TC05
  Scenario Outline: Login gagal menampilkan pesan error
    Given Pengguna Berada Di Halaman Login
    When pengguna login dengan username "<username>" dan password "<password>"
    Then pesan error "<pesan>" ditampilkan

    Examples:
      | username        | password     | pesan                                 |
      | locked_out_user | secret_sauce | Sorry, this user has been locked out. |
      | standard_user   | salah123     | Username and password do not match    |
      | standard_user   |              | Password is required                  |

  @TC04
  Scenario: Login dengan form kosong
    Given Pengguna Berada Di Halaman Login
    When pengguna menekan tombol login tanpa mengisi apa pun
    Then pesan error "Username is required" ditampilkan

  @TC06
  Scenario: Akses halaman inventory tanpa login
    Given Pengguna Berada Di Halaman Login
    When pengguna membuka halaman inventory secara langsung
    Then pesan error "when you are logged in" ditampilkan

  @TC15 @smoke
  Scenario: Logout
    Given pengguna sudah login ke aplikasi
    When pengguna logout dari menu
    Then pengguna kembali ke halaman login
