import 'package:font_awesome_flutter/font_awesome_flutter.dart';

enum SkillSort {
  level('Level'),
  nama('Nama');

  const SkillSort(this.label);

  final String label;
}

class Skill {
  const Skill({required this.nama, required this.level, required this.ikon})
    : assert(level >= 0 && level <= 100, 'level harus 0 sampai 100');

  final String nama;
  final int level;
  final FaIconData ikon;

  String get tingkat {
    if (level >= 80) return 'Mahir';
    if (level >= 60) return 'Menengah';
    return 'Pemula';
  }
}
