# Profil Pribadi

Aplikasi Flutter satu halaman yang menampilkan profil mahasiswa: foto, nama,
NIM, jurusan, kontak, skill, dan hobi. UTS Pemrograman Mobile 2, Universitas
Teknologi Bandung.

<img src="screenshots/hp-terang.png" width="260" alt="Tampilan HP, mode terang">
<img src="screenshots/hp-gelap.png" width="260" alt="Tampilan HP, mode gelap">

<img src="screenshots/layar-lebar.png" width="640" alt="Tampilan layar lebar dua kolom">

## Yang bisa dilakukan

- Ganti mode terang/gelap lewat tombol bulan/matahari di kanan atas.
- Ketuk stiker status di foto untuk memilih status (Aktif, Cuti, Non-aktif,
  Lulus).
- Ketuk kontak untuk menyalinnya. Nomor telepon tampil berkelompok, tapi yang
  disalin nomor aslinya.
- Urutkan skill menurut level atau nama.
- Ketuk **Ubah** di bagian Hobi untuk menambah atau menghapus hobi. Hobi yang
  terhapus bisa dikembalikan lewat **Urungkan**.

## Mengganti data diri

Semua data ada di `lib/data/profil_saya.dart`.

Foto ada di `assets/images/foto.png`. Cara paling gampang menggantinya: timpa
file itu dengan foto baru dengan nama yang sama. Kalau nama atau formatnya
beda (misalnya `foto.jpg`), ubah juga `foto:` di `profil_saya.dart`. Foto
dengan perbandingan apa pun tetap tampil utuh tanpa terpotong. Foto langsung
dari kamera HP sebaiknya diperkecil dulu ke sekitar 1000 px supaya aplikasi
tetap ringan.

Setelah mengubah data, lakukan **hot restart** (tekan `R` di terminal
`flutter run`), bukan hot reload. Data ini menjadi state awal Cubit, dan
hot reload tidak membuat ulang state yang sudah ada.

## Struktur folder

```
lib/
├── main.dart                 entry point + tema terang/gelap (setState)
├── cubit/profile_cubit.dart  Cubit untuk data profil
├── data/profil_saya.dart     data diri
├── models/                   Profile, Skill, Hobby, StudentStatus (enum)
├── pages/profil_page.dart    halaman utama profil
├── theme/app_theme.dart      ThemeData global dan palet warna
└── widgets/                  InfoCard, SkillItem, HobbyItem, ProfileCard, dll.
```

## Ketentuan soal dan penerapannya

| Ketentuan | Penerapan |
| --- | --- |
| Folder `models/`, `widgets/`, `pages/` | Ada, ditambah `cubit/`, `data/`, dan `theme/` |
| `main.dart` sebagai entry point | `main()` dan `ProfilApp` |
| `profil_page.dart` halaman utama | `ProfilPage` di `lib/pages/profil_page.dart` |
| Widget custom | `InfoCard`, `SkillItem`, `HobbyItem`, `ProfileCard`, `StatusSticker`, `SectionTitle`, `StatusPicker`, `AddHobbyDialog`, `IconBox` |
| Package eksternal | `font_awesome_flutter` (ikon Flutter, Dart, GitHub, dan hobi), `flutter_bloc` (Cubit) |
| Class `Profile` | `nama`, `nim`, `jurusan`, `email`, `telepon`, `hobi` (List), `skill` (List), `status` (enum), ditambah `foto`, `kampus`, `github` |
| Enum untuk status | `StudentStatus`: aktif, cuti, nonAktif, lulus. Ada juga enum `SkillSort` untuk urutan skill |
| Fungsi untuk menampilkan data | `angkatan` (dihitung dari NIM), `teleponTampil`, `inisial`, `skillTerurut()`, `Skill.tingkat`, `validasiHobi()` (memeriksa nama hobi baru) |
| Fungsi untuk memanipulasi data | `tambahHobi()`, `hapusHobi()`, `ubahStatus()`, `copyWith()` |
| List | `List<Hobby>`, `List<Skill>`, daftar kontak (list of record) |
| Stack | Stiker status di atas foto; foto utuh di atas foto buram; tombol hapus di ubin hobi |
| Text, Image, Icon | `Image.asset` untuk foto, ikon Material dan Font Awesome |
| Row & Column | Isi kartu, `SkillItem`, tata letak dua kolom di layar lebar |
| Container | Lubang tali kartu, pita kampus, wadah ikon, bar level skill |
| Card / ListTile | `InfoCard` (Card berisi ListTile), kartu profil, pilihan status |
| ListView.builder | Daftar skill |
| GridView.builder | Grid hobi, jumlah kolomnya menyesuaikan lebar layar dan ukuran huruf |
| ThemeData global | `AppTheme.terang` dan `AppTheme.gelap` dipasang di `MaterialApp` |
| Palet warna konsisten | `AppColors`, terinspirasi Kawah Putih. Mode terang: hijau pinus (primary), tosca (secondary), kabut (background). Mode gelap: hijau kawah (primary dan secondary), pinus malam (background). Kuning belerang jadi aksen di keduanya |
| Custom widget untuk menghindari kode duplikat | `IconBox` dipakai di kontak, skill, dan hobi; `SectionTitle` dipakai di semua judul bagian |
| Font custom | Plus Jakarta Sans, font lokal di `assets/fonts/` (lisensi SIL OFL) |
| StatefulWidget | `ProfilApp`, `ProfilPage`, `AddHobbyDialog` |
| (Bonus) setState untuk mode gelap/terang | `_gantiTema()` di `lib/main.dart` |
| (Bonus) Cubit | `ProfileCubit` dengan `BlocProvider` dan `BlocBuilder` untuk status dan hobi |
| Responsif | Satu kolom di HP, dua kolom mulai lebar 840 px; tetap rapi di HP kecil dengan ukuran teks 200% |

Catatan:

- Font dipasang sebagai font lokal, bukan lewat `google_fonts`. Package itu
  membawa plugin `path_provider`, dan di Windows `flutter pub get` untuk
  project ber-plugin gagal kalau Developer Mode belum aktif.
- `ListView.builder` dan `GridView.builder` memakai `shrinkWrap` karena berada
  di dalam halaman yang sudah bisa di-scroll. Datanya sedikit, jadi tetap
  ringan.

## Menjalankan

Dibuat dan diuji dengan Flutter 3.44.1 (Dart 3.12.1). Versi Flutter yang
lebih lama tidak bisa menjalankan `flutter pub get` untuk project ini.

```bash
flutter pub get
flutter run
```

## Test

```bash
flutter test
```

Ada 52 test: logika `Profile` dan `Skill`, `ProfileCubit`, dan tampilan
halaman. Test tampilan memeriksa:

- widget yang diwajibkan soal, termasuk bahwa daftar skill dan grid hobi
  benar-benar memakai `.builder`;
- ganti tema, dan tema awal yang mengikuti pengaturan HP;
- ganti status, salin kontak, dan urutan skill;
- tambah, hapus, dan urungkan hobi;
- tata letak satu dan dua kolom, termasuk HP landscape yang ber-notch;
- foto yang tidak terpotong dan tidak gepeng;
- HP kecil dengan ukuran teks 200%: tidak overflow dan tidak ada kata yang
  terpotong di tengah.
