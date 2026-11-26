import 'hobby.dart';
import 'skill.dart';
import 'student_status.dart';

class Profile {
  const Profile({
    required this.nama,
    required this.nim,
    required this.jurusan,
    required this.email,
    required this.telepon,
    required this.hobi,
    required this.skill,
    required this.status,
    required this.foto,
    required this.kampus,
    required this.github,
  });

  final String nama;
  final String nim;
  final String jurusan;
  final String email;
  final String telepon;
  final List<Hobby> hobi;
  final List<Skill> skill;
  final StudentStatus status;

  final String foto;
  final String kampus;
  final String github;

  int? get angkatan {
    final duaDigit = RegExp(r'^\d{2}').firstMatch(nim);
    if (duaDigit == null) return null;
    return 2000 + int.parse(duaDigit[0]!);
  }

  String get inisial {
    final kata = nama.trim().split(RegExp(r'\s+')).where((k) => k.isNotEmpty);
    if (kata.isEmpty) return '?';
    return kata.take(2).map((k) => k[0].toUpperCase()).join();
  }

  String get teleponTampil {
    final angka = telepon.replaceAll(RegExp(r'[\s-]'), '');
    if (!RegExp(r'^0\d+$').hasMatch(angka)) return telepon;

    final kelompok = <String>[];
    var sisa = angka;
    while (kelompok.length < 2 && sisa.length > 4) {
      kelompok.add(sisa.substring(0, 4));
      sisa = sisa.substring(4);
    }
    kelompok.add(sisa);
    return kelompok.join('-');
  }

  List<Skill> skillTerurut(SkillSort urutan) {
    final hasil = [...skill];
    switch (urutan) {
      case SkillSort.level:
        hasil.sort((a, b) {
          final bedaLevel = b.level.compareTo(a.level);
          return bedaLevel != 0 ? bedaLevel : _bandingkanNama(a, b);
        });
      case SkillSort.nama:
        hasil.sort(_bandingkanNama);
    }
    return hasil;
  }

  static int _bandingkanNama(Skill a, Skill b) =>
      a.nama.toLowerCase().compareTo(b.nama.toLowerCase());

  String? validasiHobi(String nama) {
    final bersih = nama.trim().toLowerCase();
    if (bersih.isEmpty) return 'Isi nama hobi dulu';
    if (hobi.any((h) => h.nama.toLowerCase() == bersih)) {
      return 'Hobi ini sudah ada';
    }
    return null;
  }

  Profile tambahHobi(Hobby hobiBaru, {int? posisi}) {
    final daftar = [...hobi];
    daftar.insert((posisi ?? daftar.length).clamp(0, daftar.length), hobiBaru);
    return copyWith(hobi: List.unmodifiable(daftar));
  }

  Profile hapusHobi(int index) {
    final daftar = [...hobi]..removeAt(index);
    return copyWith(hobi: List.unmodifiable(daftar));
  }

  Profile ubahStatus(StudentStatus statusBaru) => copyWith(status: statusBaru);

  Profile copyWith({List<Hobby>? hobi, StudentStatus? status}) {
    return Profile(
      nama: nama,
      nim: nim,
      jurusan: jurusan,
      email: email,
      telepon: telepon,
      hobi: hobi ?? this.hobi,
      skill: skill,
      status: status ?? this.status,
      foto: foto,
      kampus: kampus,
      github: github,
    );
  }
}
