*** Settings ***
Resource         ../resources/keywords.resource
Test Setup       Buka Aplikasi
Test Teardown    Close Browser

*** Test Cases ***
TC01 Login Berhasil
    [Tags]    TC01    smoke
    Given Pengguna Berada Di Halaman Login
    When Pengguna Login Dengan    standard_user    ${PASSWORD}
    Then Halaman Products Tampil

TC02 Akun Terkunci
    [Tags]    TC02
    Given Pengguna Berada Di Halaman Login
    When Pengguna Login Dengan    locked_out_user    ${PASSWORD}
    Then Pesan Error Berisi    Sorry, this user has been locked out.

TC03 Password Salah
    [Tags]    TC03
    Given Pengguna Berada Di Halaman Login
    When Pengguna Login Dengan    standard_user    salah123
    Then Pesan Error Berisi    Username and password do not match

TC04 Form Login Kosong
    [Tags]    TC04
    Given Pengguna Berada Di Halaman Login
    When Klik    login-button
    Then Pesan Error Berisi    Username is required

TC05 Password Kosong
    [Tags]    TC05
    Given Pengguna Berada Di Halaman Login
    When Pengguna Login Dengan    standard_user    ${EMPTY}
    Then Pesan Error Berisi    Password is required

TC06 Akses Tanpa Login
    [Tags]    TC06
    Given Pengguna Berada Di Halaman Login
    When Pengguna Membuka Halaman Products Langsung
    Then Pesan Error Berisi    when you are logged in

TC15 Logout
    [Tags]    TC15    smoke
    Given Pengguna Sudah Login
    When Pengguna Logout
    Then Pengguna Berada Di Halaman Login
