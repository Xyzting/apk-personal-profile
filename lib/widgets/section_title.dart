import 'package:flutter/material.dart';

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.judul, {super.key, this.aksi, this.jarakAtas = 32});

  final String judul;
  final Widget? aksi;
  final double jarakAtas;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: jarakAtas, bottom: 12),
      child: SizedBox(
        width: double.infinity,
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 12,
          runSpacing: 8,
          children: [
            Semantics(
              header: true,
              child: Text(judul, style: Theme.of(context).textTheme.titleLarge),
            ),
            ?aksi,
          ],
        ),
      ),
    );
  }
}
