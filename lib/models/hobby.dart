import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Hobby {
  const Hobby({required this.nama, this.ikon = ikonBawaan});

  static const ikonBawaan = FontAwesomeIcons.solidHeart;

  final String nama;
  final FaIconData ikon;
}
