import 'package:flutter/material.dart';

abstract final class AppColors {
  static const pinus = Color(0xFF16302A);
  static const pinusMalam = Color(0xFF0D1C18);
  static const pinusTua = Color(0xFF142A24);
  static const lumut = Color(0xFF1F3F37);
  static const tosca = Color(0xFF2A7466);
  static const kawah = Color(0xFF8FD3C3);
  static const kawahMuda = Color(0xFFD3ECE4);
  static const belerang = Color(0xFFE6CF5C);
  static const kabut = Color(0xFFEFF4F1);
  static const batu = Color(0xFF5A6A64);
  static const batuMuda = Color(0xFFA5B8B1);
}

abstract final class AppTheme {
  static const fontFamily = 'PlusJakartaSans';

  static final ThemeData terang = _buat(Brightness.light);
  static final ThemeData gelap = _buat(Brightness.dark);

  static ThemeData _buat(Brightness brightness) {
    final gelap = brightness == Brightness.dark;

    final skema = ColorScheme.fromSeed(
      seedColor: AppColors.tosca,
      brightness: brightness,
      primary: gelap ? AppColors.kawah : AppColors.pinus,
      onPrimary: gelap ? AppColors.pinus : AppColors.kabut,
      primaryContainer: gelap ? AppColors.lumut : AppColors.kawahMuda,
      onPrimaryContainer: gelap ? AppColors.kawahMuda : AppColors.pinus,
      secondary: gelap ? AppColors.kawah : AppColors.tosca,
      onSecondary: gelap ? AppColors.pinus : Colors.white,
      secondaryContainer: gelap ? AppColors.lumut : AppColors.kawahMuda,
      onSecondaryContainer: gelap ? AppColors.kawahMuda : AppColors.pinus,
      tertiary: AppColors.belerang,
      onTertiary: AppColors.pinus,
      surface: gelap ? AppColors.pinusMalam : AppColors.kabut,
      onSurface: gelap ? AppColors.kabut : AppColors.pinus,
      onSurfaceVariant: gelap ? AppColors.batuMuda : AppColors.batu,
      surfaceContainerLow: gelap ? AppColors.pinusTua : Colors.white,
      outlineVariant: gelap ? const Color(0x24EFF4F1) : const Color(0x1A16302A),
    );

    const skalaTeks = TextTheme(
      headlineSmall: TextStyle(
        fontSize: 26,
        fontWeight: FontWeight.w800,
        height: 1.15,
        letterSpacing: -0.5,
      ),
      titleLarge: TextStyle(
        fontSize: 19,
        fontWeight: FontWeight.w700,
        height: 1.25,
        letterSpacing: -0.2,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.35,
        letterSpacing: 0,
      ),
      bodyLarge: TextStyle(fontSize: 16, height: 1.5, letterSpacing: 0),
      bodyMedium: TextStyle(fontSize: 14, height: 1.45, letterSpacing: 0),
      bodySmall: TextStyle(fontSize: 13, height: 1.4, letterSpacing: 0),
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.3,
        letterSpacing: 0,
      ),
      labelMedium: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        height: 1.3,
        letterSpacing: 0.2,
      ),
    );

    final dasar = ThemeData(
      colorScheme: skema,
      fontFamily: fontFamily,
      textTheme: skalaTeks,
      scaffoldBackgroundColor: skema.surface,
    );
    final teks = dasar.textTheme;
    final sudut = BorderRadius.circular(18);

    return dasar.copyWith(
      appBarTheme: AppBarThemeData(
        backgroundColor: skema.surface,
        foregroundColor: skema.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: teks.titleLarge?.copyWith(fontWeight: FontWeight.w800),
      ),
      cardTheme: CardThemeData(
        color: skema.surfaceContainerLow,
        elevation: 0,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: sudut,
          side: BorderSide(color: skema.outlineVariant),
        ),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: skema.secondary,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
        titleTextStyle: teks.titleMedium,
        subtitleTextStyle: teks.bodySmall?.copyWith(
          color: skema.onSurfaceVariant,
        ),
      ),
      chipTheme: ChipThemeData(
        showCheckmark: false,
        shape: const StadiumBorder(),
        color: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? skema.secondary
              : skema.surfaceContainerLow,
        ),
        side: WidgetStateBorderSide.resolveWith(
          (states) => BorderSide(
            color: states.contains(WidgetState.selected)
                ? skema.secondary
                : skema.outlineVariant,
          ),
        ),
        labelStyle: teks.labelLarge?.copyWith(
          color: WidgetStateColor.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? skema.onSecondary
                : skema.onSurface,
          ),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: gelap ? AppColors.kabut : AppColors.pinus,
        contentTextStyle: teks.bodyMedium?.copyWith(
          color: gelap ? AppColors.pinus : AppColors.kabut,
        ),
        actionTextColor: gelap ? AppColors.tosca : AppColors.belerang,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: skema.surfaceContainerLow,
        showDragHandle: true,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: skema.surfaceContainerLow,
        titleTextStyle: teks.titleLarge,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: skema.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: skema.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: skema.outlineVariant),
        ),
      ),
    );
  }
}
