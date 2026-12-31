*** Settings ***
Resource    ../../resources/keywords.resource

*** Keywords ***
pengguna login dengan username "${username}" dan password "${password}"
    Pengguna Login Dengan    ${username}    ${password}

pengguna sudah login ke aplikasi
    Pengguna Sudah Login

pengguna menekan tombol login tanpa mengisi apa pun
    Klik    login-button

pengguna membuka halaman inventory secara langsung
    Pengguna Membuka Halaman Products Langsung

pesan error "${pesan}" ditampilkan
    Pesan Error Berisi    ${pesan}

halaman Products ditampilkan
    Halaman Products Tampil

pengguna mengurutkan produk berdasarkan "${opsi}"
    Select From List By Label    css:[data-test="product-sort-container"]    ${opsi}

harga produk pertama adalah "${harga}"
    Elemen Pertama Berisi    inventory-item-price    ${harga}

nama produk pertama adalah "${nama}"
    Elemen Pertama Berisi    inventory-item-name    ${nama}

pengguna menambahkan produk "${nama}" ke keranjang
    ${id}=    Evaluate    "${nama}".lower().replace(" ", "-")
    Pengguna Menambahkan Produk    ${id}

pengguna menghapus produk "${nama}" dari keranjang
    ${id}=    Evaluate    "${nama}".lower().replace(" ", "-")
    Pengguna Menghapus Produk    ${id}

badge keranjang menunjukkan "${jumlah}"
    Badge Keranjang Menunjukkan    ${jumlah}

pengguna berada di form checkout dengan Backpack dan Bike Light di keranjang
    Pengguna Berada Di Form Checkout

pengguna mengisi data checkout "${depan}" "${belakang}" "${kodepos}"
    Pengguna Mengirim Data Checkout    ${depan}    ${belakang}    ${kodepos}

ringkasan harga menunjukkan item total "${item}", pajak "${pajak}", dan total "${total}"
    Wait Until Element Contains    css:[data-test="subtotal-label"]    ${item}
    Element Should Contain    css:[data-test="tax-label"]      ${pajak}
    Element Should Contain    css:[data-test="total-label"]    ${total}

pengguna menyelesaikan pesanan
    Pesanan Berhasil Diselesaikan

pengguna logout dari menu
    Pengguna Logout

pengguna kembali ke halaman login
    Pengguna Berada Di Halaman Login
