# Aplikasi Posyandu

Aplikasi berbasis terminal (CLI) untuk mengelola data posyandu, dibuat dengan Dart dan MySQL sebagai Projek UAS Aplikasi Mobile 1.

## Fitur
CRUD (tambah, lihat, ubah, hapus) untuk:
- Data balita
- Data kader
- Data penimbangan
- Data imunisasi

## Kebutuhan
- Dart SDK
- XAMPP (MySQL/MariaDB)
- VS Code

## Cara Menjalankan
1. Unduh proyek ini, lalu buka foldernya di VS Code.
2. Buka XAMPP, klik Start pada Apache dan MySQL.
3. Buka http://localhost/phpmyadmin, pilih tab SQL, tempel isi `database.sql`, lalu klik Go.
4. Di terminal, jalankan:
   ```
   dart pub get
   dart run
   ```

## Pengujian
```
dart test
```

## Struktur Folder
- `bin/` : program utama
- `lib/` : koneksi, input, menu, dan repository
- `test/` : pengujian
- `database.sql` : struktur database

## Anggota Kelompok
1. Sela Sukmawati (220411567)
2. Nurul Mutmainna (220411571)
3. Nisa Aqila (220411572)
4. Nanda (220411595)
5. Aliya Maljum (220411597)