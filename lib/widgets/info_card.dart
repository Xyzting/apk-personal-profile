import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'icon_box.dart';

class InfoCard extends StatelessWidget {
  const InfoCard({
    super.key,
    required this.ikon,
    required this.label,
    required this.nilai,
    this.onTap,
  });

  final FaIconData ikon;
  final String label;
  final String nilai;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;

    return Card(
      child: ListTile(
        onTap: onTap,
        leading: IconBox(ikon),
        title: Text(nilai),
        subtitle: Text(label),
        trailing: onTap == null
            ? null
            : Icon(
                Icons.copy_rounded,
                size: 18,
                color: skema.onSurfaceVariant,
                semanticLabel: 'Salin',
              ),
      ),
    );
  }
}
