Fitur untuk menampilkan produk apa saja yang perlu di re-stock. mengambil semua
data dari tabel "products" yang ada di local (tersinkronisasi) lalu menyortir
produk apa saja yang jumlah stocknya kurang dari 5.

Notifikasi Stock Alert terintegrasi dengan "Periodic Job" yang dijalankan
setiap 15 detik sekali (jika internet tersedia). Notifikasi menginformasikan
ada berapa produk yang perlu re-stock.

Functional requirement:
- Mengirimkan notifikasi setiap total produk bertambah
- Terdapat badge untuk jumlah total produk
- List produk yang perlu di restock

Non functional requirement:
- Terintegrasi dengan "Periodic Job" agar up-to-date

folder :
- cubit -> Business Logic & Controller (agar mudah mengontrol tampilan yang perlu di refresh)
- models -> Class Entity/Data
- services -> Pengambilan data dari local DB
- views -> Tampilan