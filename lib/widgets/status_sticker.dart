import 'package:flutter/material.dart';

import '../models/student_status.dart';
import '../theme/app_theme.dart';

extension TampilanStatus on StudentStatus {
  Color get warna => switch (this) {
    StudentStatus.aktif => AppColors.kawah,
    StudentStatus.cuti => const Color(0xFFF3B783),
    StudentStatus.nonAktif => const Color(0xFFC9D2CE),
    StudentStatus.lulus => AppColors.belerang,
  };

  IconData get ikon => switch (this) {
    StudentStatus.aktif => Icons.check_circle_rounded,
    StudentStatus.cuti => Icons.pause_circle_rounded,
    StudentStatus.nonAktif => Icons.do_not_disturb_on_rounded,
    StudentStatus.lulus => Icons.school_rounded,
  };
}

class StatusSticker extends StatelessWidget {
  const StatusSticker({super.key, required this.status, this.onTap});

  final StudentStatus status;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final gayaTeks = Theme.of(context).textTheme.labelLarge?.copyWith(
      color: AppColors.pinus,
      fontWeight: FontWeight.w800,
    );

    return Transform.rotate(
      angle: -0.06,
      child: Tooltip(
        message: 'Ubah status',
        child: Material(
          color: status.warna,
          elevation: 4,
          shadowColor: Colors.black54,
          shape: const StadiumBorder(
            side: BorderSide(color: AppColors.pinus, width: 2),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 6, 8, 6),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(status.ikon, size: 16, color: AppColors.pinus),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      status.label,
                      style: gayaTeks,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const Icon(
                    Icons.expand_more_rounded,
                    size: 18,
                    color: AppColors.pinus,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
