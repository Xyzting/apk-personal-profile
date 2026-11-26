import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../models/hobby.dart';
import '../models/profile.dart';
import '../models/skill.dart';
import '../models/student_status.dart';

const profilSaya = Profile(
  nama: 'Reyhan',
  nim: '24552011032',
  jurusan: 'Teknik Informatika',
  kampus: 'Universitas Teknologi Bandung',
  email: 'reyhan.fathir1110@gmail.com',
  telepon: '089693288906',
  github: 'github.com/Xyzting',
  foto: 'assets/images/foto.png',
  status: StudentStatus.aktif,
  skill: [
    Skill(nama: 'Flutter', level: 85, ikon: FontAwesomeIcons.flutter),
    Skill(nama: 'Dart', level: 80, ikon: FontAwesomeIcons.dartLang),
    Skill(nama: 'HTML & CSS', level: 75, ikon: FontAwesomeIcons.html5),
    Skill(nama: 'Git', level: 70, ikon: FontAwesomeIcons.gitAlt),
    Skill(nama: 'MySQL', level: 55, ikon: FontAwesomeIcons.database),
  ],
  hobi: [
    Hobby(nama: 'Ngoding', ikon: FontAwesomeIcons.laptopCode),
    Hobby(nama: 'Main game', ikon: FontAwesomeIcons.gamepad),
    Hobby(nama: 'Musik', ikon: FontAwesomeIcons.solidHeadphones),
    Hobby(nama: 'Nonton film', ikon: FontAwesomeIcons.film),
    Hobby(nama: 'Futsal', ikon: FontAwesomeIcons.solidFutbol),
    Hobby(nama: 'Fotografi', ikon: FontAwesomeIcons.solidCamera),
  ],
);
