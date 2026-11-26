import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:uts_profil_pribadi/data/profil_saya.dart';
import 'package:uts_profil_pribadi/models/hobby.dart';
import 'package:uts_profil_pribadi/models/skill.dart';
import 'package:uts_profil_pribadi/models/student_status.dart';

import '../fixtures.dart';

void main() {
  group('angkatan', () {
    test('diambil dari dua digit pertama NIM', () {
      expect(profilUji(nim: '24552011032').angkatan, 2024);
      expect(profilUji(nim: '19552011001').angkatan, 2019);
    });

    test('kosong kalau NIM tidak diawali dua angka', () {
      expect(profilUji(nim: '').angkatan, isNull);
      expect(profilUji(nim: '7').angkatan, isNull);
      expect(profilUji(nim: 'A1552011001').angkatan, isNull);
    });
  });

  group('inisial', () {
    test('huruf depan dari dua kata pertama nama', () {
      expect(profilUji(nama: 'Reyhan').inisial, 'R');
      expect(profilUji(nama: 'budi santoso wijaya').inisial, 'BS');
      expect(profilUji(nama: '  Siti   Aminah ').inisial, 'SA');
    });

    test('tanda tanya kalau nama kosong', () {
      expect(profilUji(nama: '   ').inisial, '?');
    });
  });

  group('teleponTampil', () {
    test('nomor lokal dikelompokkan per empat digit', () {
      expect(
        profilUji(telepon: '081234567890').teleponTampil,
        '0812-3456-7890',
      );
      expect(
        profilUji(telepon: '0812 3456 789').teleponTampil,
        '0812-3456-789',
      );
      expect(
        profilUji(telepon: '0812-345-67890').teleponTampil,
        '0812-3456-7890',
      );
    });

    test('nomor 13 digit: sisa digit jadi satu kelompok terakhir', () {
      expect(
        profilUji(telepon: '0812345678901').teleponTampil,
        '0812-3456-78901',
      );
    });

    test('nomor berawalan + dibiarkan apa adanya', () {
      expect(profilUji(telepon: '+62 812 3456').teleponTampil, '+62 812 3456');
    });
  });

  group('skillTerurut', () {
    final profil = profilUji(
      skill: const [
        Skill(nama: 'Git', level: 70, ikon: FontAwesomeIcons.gitAlt),
        Skill(nama: 'Dart', level: 80, ikon: FontAwesomeIcons.dartLang),
        Skill(nama: 'figma', level: 60, ikon: FontAwesomeIcons.figma),
        Skill(nama: 'Flutter', level: 85, ikon: FontAwesomeIcons.flutter),
        Skill(nama: 'Basis Data', level: 80, ikon: FontAwesomeIcons.database),
      ],
    );

    test('level tertinggi dulu, level sama diurutkan menurut nama', () {
      expect(namaSkill(profil.skillTerurut(SkillSort.level)), [
        'Flutter',
        'Basis Data',
        'Dart',
        'Git',
        'figma',
      ]);
    });

    test('menurut nama tanpa membedakan huruf besar-kecil', () {
      expect(namaSkill(profil.skillTerurut(SkillSort.nama)), [
        'Basis Data',
        'Dart',
        'figma',
        'Flutter',
        'Git',
      ]);
    });

    test('urutan list skill aslinya tidak berubah', () {
      profil.skillTerurut(SkillSort.nama);

      expect(namaSkill(profil.skill), [
        'Git',
        'Dart',
        'figma',
        'Flutter',
        'Basis Data',
      ]);
    });
  });

  group('validasiHobi', () {
    final profil = profilUji();

    test('menolak nama kosong', () {
      expect(profil.validasiHobi(''), isNotNull);
      expect(profil.validasiHobi('   '), isNotNull);
    });

    test('menolak hobi yang sudah ada, huruf besar-kecil diabaikan', () {
      expect(profil.validasiHobi('futsal'), isNotNull);
      expect(profil.validasiHobi('  MUSIK '), isNotNull);
    });

    test('pesan untuk nama kosong dan nama dobel berbeda', () {
      expect(profil.validasiHobi(''), isNot(profil.validasiHobi('Futsal')));
    });

    test('menerima hobi baru', () {
      expect(profil.validasiHobi('Memancing'), isNull);
    });
  });

  group('tambahHobi', () {
    const memancing = Hobby(nama: 'Memancing', ikon: FontAwesomeIcons.fish);

    test('ditaruh di akhir daftar', () {
      final hasil = profilUji().tambahHobi(memancing);

      expect(namaHobi(hasil), ['Futsal', 'Musik', 'Memasak', 'Memancing']);
    });

    test('bisa disisipkan di posisi tertentu', () {
      final hasil = profilUji().tambahHobi(memancing, posisi: 1);

      expect(namaHobi(hasil), ['Futsal', 'Memancing', 'Musik', 'Memasak']);
    });

    test('posisi di luar jangkauan ditaruh di akhir', () {
      final hasil = profilUji().tambahHobi(memancing, posisi: 99);

      expect(namaHobi(hasil), ['Futsal', 'Musik', 'Memasak', 'Memancing']);
    });

    test('profil lama tidak ikut berubah', () {
      final lama = profilUji();
      lama.tambahHobi(memancing);

      expect(namaHobi(lama), ['Futsal', 'Musik', 'Memasak']);
    });
  });

  group('hapusHobi', () {
    test('menghapus hobi di posisi yang dipilih', () {
      final hasil = profilUji().hapusHobi(1);

      expect(namaHobi(hasil), ['Futsal', 'Memasak']);
    });

    test('profil lama tidak ikut berubah', () {
      final lama = profilUji();
      lama.hapusHobi(0);

      expect(namaHobi(lama), ['Futsal', 'Musik', 'Memasak']);
    });
  });

  group('ubahStatus', () {
    test('mengganti status dan mempertahankan data lain', () {
      final hasil = profilUji().ubahStatus(StudentStatus.cuti);

      expect(hasil.status, StudentStatus.cuti);
      expect(hasil.nama, 'Budi Santoso');
      expect(hasil.nim, '23552011001');
      expect(hasil.jurusan, 'Teknik Informatika');
      expect(hasil.email, 'budi@example.com');
      expect(hasil.telepon, '081234567890');
      expect(hasil.github, 'github.com/budi');
      expect(hasil.kampus, 'Universitas Teknologi Bandung');
      expect(hasil.foto, profilSaya.foto);
      expect(namaSkill(hasil.skill), ['Dart', 'Flutter', 'Git']);
      expect(namaHobi(hasil), ['Futsal', 'Musik', 'Memasak']);
    });
  });
}
