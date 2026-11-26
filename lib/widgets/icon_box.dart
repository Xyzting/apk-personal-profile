import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class IconBox extends StatelessWidget {
  const IconBox(
    this.ikon, {
    super.key,
    this.ukuran = 40,
    this.bulat = false,
    this.warnaLatar,
  });

  final FaIconData ikon;
  final double ukuran;
  final bool bulat;
  final Color? warnaLatar;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;

    return Container(
      width: ukuran,
      height: ukuran,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: warnaLatar ?? skema.primaryContainer,
        shape: bulat ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: bulat ? null : BorderRadius.circular(12),
      ),
      child: FaIcon(ikon, size: 18, color: skema.secondary),
    );
  }
}
