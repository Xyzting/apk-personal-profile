import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../models/profile.dart';
import '../theme/app_theme.dart';
import 'status_sticker.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key, required this.profil, this.onStatusTap});

  final Profile profil;
  final VoidCallback? onStatusTap;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    final gelap = Theme.of(context).brightness == Brightness.dark;

    final kartu = Card(
      color: AppColors.pinus,
      elevation: gelap ? 0 : 10,
      shadowColor: AppColors.pinus.withValues(alpha: 0.6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: gelap
            ? BorderSide(color: AppColors.kawah.withValues(alpha: 0.3))
            : BorderSide.none,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 44,
              height: 7,
              margin: const EdgeInsets.only(top: 14),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    _Foto(profil: profil),
                    Positioned(
                      left: 12,
                      right: 12,
                      bottom: 12,
                      child: Align(
                        alignment: Alignment.bottomRight,
                        child: StatusSticker(
                          status: profil.status,
                          onTap: onStatusTap,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Text(
                  profil.nama,
                  style: teks.headlineSmall?.copyWith(color: AppColors.kabut),
                ),
                const SizedBox(height: 4),
                Text(
                  profil.jurusan,
                  style: teks.bodyLarge?.copyWith(
                    color: AppColors.kawah,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 18),
                Wrap(
                  spacing: 32,
                  runSpacing: 12,
                  children: [
                    _DataKartu(label: 'NIM', nilai: profil.nim),
                    if (profil.angkatan != null)
                      _DataKartu(
                        label: 'Angkatan',
                        nilai: '${profil.angkatan}',
                      ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            color: AppColors.belerang,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Row(
              children: [
                const Icon(
                  Icons.school_outlined,
                  size: 20,
                  color: AppColors.pinus,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    profil.kampus,
                    style: teks.bodyMedium?.copyWith(
                      color: AppColors.pinus,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );

    final bolehBerayun = !MediaQuery.disableAnimationsOf(context);
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: bolehBerayun ? 0.05 : 0, end: 0),
      duration: const Duration(milliseconds: 1800),
      curve: const _KurvaAyunan(),
      builder: (context, sudut, child) => Transform.rotate(
        angle: sudut,
        alignment: Alignment.topCenter,
        child: child,
      ),
      child: kartu,
    );
  }
}

class _Foto extends StatelessWidget {
  const _Foto({required this.profil});

  final Profile profil;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: AspectRatio(
        aspectRatio: 16 / 10,
        child: Stack(
          fit: StackFit.expand,
          children: [
            ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
              child: Image.asset(
                profil.foto,
                fit: BoxFit.cover,
                excludeFromSemantics: true,
                errorBuilder: (_, _, _) => const SizedBox.shrink(),
              ),
            ),
            Container(color: AppColors.pinus.withValues(alpha: 0.35)),
            Image.asset(
              profil.foto,
              fit: BoxFit.contain,
              semanticLabel: 'Foto ${profil.nama}',
              errorBuilder: (context, _, _) => Center(
                child: Text(
                  profil.inisial,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: AppColors.kawah,
                    fontSize: 48,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DataKartu extends StatelessWidget {
  const _DataKartu({required this.label, required this.nilai});

  final String label;
  final String nilai;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: teks.labelMedium?.copyWith(
            color: AppColors.kabut.withValues(alpha: 0.65),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          nilai,
          style: teks.titleMedium?.copyWith(
            color: AppColors.kabut,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ],
    );
  }
}

class _KurvaAyunan extends Curve {
  const _KurvaAyunan();

  @override
  double transformInternal(double t) =>
      1 - math.exp(-5 * t) * math.cos(3 * 2 * math.pi * t);
}
