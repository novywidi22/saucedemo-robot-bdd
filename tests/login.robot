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
