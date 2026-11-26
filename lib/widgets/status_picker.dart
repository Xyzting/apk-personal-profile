import 'package:flutter/material.dart';

import '../models/student_status.dart';
import '../theme/app_theme.dart';
import 'status_sticker.dart';

class StatusPicker extends StatelessWidget {
  const StatusPicker({super.key, required this.terpilih});

  final StudentStatus terpilih;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
              child: Text(
                'Status mahasiswa',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            for (final status in StudentStatus.values)
              ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 24),
                leading: CircleAvatar(
                  radius: 18,
                  backgroundColor: status.warna,
                  child: Icon(status.ikon, size: 18, color: AppColors.pinus),
                ),
                title: Text(status.label),
                subtitle: Text(status.keterangan),
                trailing: status == terpilih
                    ? const Icon(Icons.check_rounded)
                    : null,
                selected: status == terpilih,
                onTap: () => Navigator.pop(context, status),
              ),
          ],
        ),
      ),
    );
  }
}
