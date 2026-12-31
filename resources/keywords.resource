*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}        https://www.saucedemo.com
${BROWSER}    chrome
${SPEED}      0s
${TIMEOUT}    10s
${PASSWORD}   secret_sauce

*** Keywords ***
Buka Aplikasi
    Open Browser    ${URL}    ${BROWSER}    options=add_argument("--incognito")
    Set Window Size    1366    900
    Set Selenium Speed      ${SPEED}
    Set Selenium Timeout    ${TIMEOUT}

Pengguna Berada Di Halaman Login
    Wait Until Element Is Visible    css:[data-test="login-button"]

Pengguna Login Dengan
    [Arguments]    ${username}    ${password}
    Input Text       css:[data-test="username"]    ${username}
    Input Text       css:[data-test="password"]    ${password}
    Click Element    css:[data-test="login-button"]

Halaman Products Tampil
    Wait Until Element Is Visible    css:[data-test="inventory-list"]
    Location Should Contain          /inventory.html

Klik
    [Arguments]    ${id}
    Wait Until Element Is Visible    css:[data-test="${id}"]
    Click Element    css:[data-test="${id}"]

Pesan Error Berisi
    [Arguments]    ${pesan}
    Wait Until Element Contains    css:[data-test="error"]    ${pesan}

Pengguna Membuka Halaman Products Langsung
    Go To    ${URL}/inventory.html

Pengguna Sudah Login
    Pengguna Login Dengan    standard_user    ${PASSWORD}
    Halaman Products Tampil

Pengguna Mengurutkan Produk
    [Arguments]    ${opsi}
    Select From List By Value    css:[data-test="product-sort-container"]    ${opsi}

Elemen Pertama Berisi
    [Arguments]    ${id}    ${teks}
    Element Text Should Be    css:[data-test="${id}"]    ${teks}

Pengguna Menambahkan Produk
    [Arguments]    @{produk}
    FOR    ${item}    IN    @{produk}
        Klik    add-to-cart-${item}
    END

Pengguna Menghapus Produk
    [Arguments]    ${item}
    Klik    remove-${item}

Badge Keranjang Menunjukkan
    [Arguments]    ${jumlah}
    Element Text Should Be    css:[data-test="shopping-cart-badge"]    ${jumlah}

Badge Keranjang Tidak Tampil
    Wait Until Page Does Not Contain Element    css:[data-test="shopping-cart-badge"]
