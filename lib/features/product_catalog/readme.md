Fitur untuk meilhat daftar produk apa saja yang dijula di warung. Data
diambil dari local (tersinkronisasi) lalu menampilkannya ke halaman.

Semua aksi yang merubah data akan langsung melakukan sinkronisasi, jadi
tidak terlalu bergantung pada "Periodic Job". Dikarenakan ini adalah data
paling krusial, maka diwajibkan harus selalu tersinkronisasi
(jika internet tersedia).

Functional requirement:
- CRUD (Create, Read, Update, Delete)
- Selalu tersinkronisasi jika internet tersedia
- Menyimpan data di local terlebih dahulu. (offline first) 

Non functional requirement:
- Semua aksi yang merubah data harus disinkronisasikan.

folder :
- models -> Class Entity/Data
- services -> Pengambilan dan upload data dari local & remote
- views -> Tampilan