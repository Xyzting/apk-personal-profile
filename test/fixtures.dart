import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:uts_profil_pribadi/data/profil_saya.dart';
import 'package:uts_profil_pribadi/models/hobby.dart';
import 'package:uts_profil_pribadi/models/profile.dart';
import 'package:uts_profil_pribadi/models/skill.dart';
import 'package:uts_profil_pribadi/models/student_status.dart';

Profile profilUji({
  String nama = 'Budi Santoso',
  String nim = '23552011001',
  String email = 'budi@example.com',
  String telepon = '081234567890',
  StudentStatus status = StudentStatus.aktif,
  List<Skill>? skill,
  List<Hobby>? hobi,
}) {
  return Profile(
    nama: nama,
    nim: nim,
    jurusan: 'Teknik Informatika',
    kampus: 'Universitas Teknologi Bandung',
    email: email,
    telepon: telepon,
    github: 'github.com/budi',
    foto: profilSaya.foto,
    status: status,
    skill:
        skill ??
        const [
          Skill(nama: 'Dart', level: 80, ikon: FontAwesomeIcons.dartLang),
          Skill(nama: 'Flutter', level: 85, ikon: FontAwesomeIcons.flutter),
          Skill(nama: 'Git', level: 70, ikon: FontAwesomeIcons.gitAlt),
        ],
    hobi:
        hobi ??
        const [
          Hobby(nama: 'Futsal', ikon: FontAwesomeIcons.solidFutbol),
          Hobby(nama: 'Musik', ikon: FontAwesomeIcons.solidHeadphones),
          Hobby(nama: 'Memasak', ikon: FontAwesomeIcons.utensils),
        ],
  );
}

List<String> namaHobi(Profile profil) => [for (final h in profil.hobi) h.nama];

List<String> namaSkill(List<Skill> skill) => [for (final s in skill) s.nama];
