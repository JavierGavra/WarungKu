Fitur untuk merekap semua data transaksi yang telah tersinkronisasi di local
menjadi variabel-variabel yang akan ditampilkan pada halaman, seperti
total_transaksi, omzet_hari_ini, top_product, DLL. Berguna untuk analisis Warung.

Data yang diload bergantung pada "Periodic Job". Jika data masih kosong karena
Periodic Job belum berjalan, maka tidak ada data transaksi yang bisa di rekap 
selain data transaksi local.

Functional requirement:
- Merekap data transaksi hari ini
- Terdapat top 3 produk terlaris

Non functional requirement:
- Terintegrasi dengan "Periodic Job" agar up-to-date

folder :
- models -> Class Entity/Data
- services -> Pengambilan data dari local DB
- views -> Tampilan