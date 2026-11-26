import 'package:flutter/material.dart';

import '../models/hobby.dart';
import 'icon_box.dart';

class HobbyItem extends StatelessWidget {
  const HobbyItem({super.key, required this.hobi, this.onHapus});

  final Hobby hobi;
  final VoidCallback? onHapus;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;

    final ubin = Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      decoration: BoxDecoration(
        color: skema.primaryContainer,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconBox(
            hobi.ikon,
            ukuran: 44,
            bulat: true,
            warnaLatar: skema.surfaceContainerLow,
          ),
          const SizedBox(height: 8),
          Text(
            hobi.nama,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.labelLarge,
          ),
        ],
      ),
    );

    if (onHapus == null) return ubin;

    return Stack(
      children: [
        Positioned.fill(child: ubin),
        Positioned(
          top: 0,
          right: 0,
          child: IconButton(
            onPressed: onHapus,
            tooltip: 'Hapus ${hobi.nama}',
            icon: const Icon(Icons.close_rounded, size: 16),
            style: IconButton.styleFrom(
              backgroundColor: skema.onSurface,
              foregroundColor: skema.surface,
              fixedSize: const Size(28, 28),
              minimumSize: const Size(28, 28),
              padding: EdgeInsets.zero,
            ),
          ),
        ),
      ],
    );
  }
}

class AddHobbyItem extends StatelessWidget {
  const AddHobbyItem({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;

    return Tooltip(
      message: 'Tambah hobi',
      child: Material(
        color: Colors.transparent,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(
            color: skema.secondary.withValues(alpha: 0.5),
            width: 1.5,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.add_rounded, size: 26, color: skema.secondary),
              const SizedBox(height: 6),
              Text(
                'Tambah',
                style: Theme.of(
                  context,
                ).textTheme.labelLarge?.copyWith(color: skema.secondary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
