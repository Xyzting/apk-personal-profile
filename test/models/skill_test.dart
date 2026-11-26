import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:uts_profil_pribadi/models/skill.dart';

void main() {
  Skill skillLevel(int level) =>
      Skill(nama: 'Dart', level: level, ikon: FontAwesomeIcons.dartLang);

  test('tingkat skill mengikuti batas level 60 dan 80', () {
    const harapan = {
      0: 'Pemula',
      59: 'Pemula',
      60: 'Menengah',
      79: 'Menengah',
      80: 'Mahir',
      100: 'Mahir',
    };

    harapan.forEach((level, tingkat) {
      expect(skillLevel(level).tingkat, tingkat, reason: 'level $level');
    });
  });
}
