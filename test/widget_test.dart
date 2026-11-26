import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uts_profil_pribadi/data/profil_saya.dart';
import 'package:uts_profil_pribadi/main.dart';
import 'package:uts_profil_pribadi/models/student_status.dart';
import 'package:uts_profil_pribadi/pages/profil_page.dart';
import 'package:uts_profil_pribadi/widgets/hobby_item.dart';
import 'package:uts_profil_pribadi/widgets/info_card.dart';
import 'package:uts_profil_pribadi/widgets/profile_card.dart';
import 'package:uts_profil_pribadi/widgets/skill_item.dart';
import 'package:uts_profil_pribadi/widgets/status_sticker.dart';

import 'fixtures.dart';

void main() {
  group('ketentuan soal', () {
    testWidgets('memakai widget yang diwajibkan di tempat yang tepat', (
      tester,
    ) async {
      await bukaAplikasi(tester);

      Finder di(Type induk, Type anak) =>
          find.descendant(of: find.byType(induk), matching: find.byType(anak));

      expect(di(ProfileCard, Stack), findsWidgets);
      expect(di(ProfileCard, Image), findsWidgets);
      expect(di(InfoCard, Card), findsWidgets);
      expect(di(Card, ListTile), findsWidgets);
      final daftarSkill = tester.widget<ListView>(
        find.ancestor(
          of: find.byType(SkillItem).first,
          matching: find.byType(ListView),
        ),
      );
      expect(daftarSkill.childrenDelegate, isA<SliverChildBuilderDelegate>());
      final gridHobi = tester.widget<GridView>(
        find.ancestor(
          of: find.byType(HobbyItem).first,
          matching: find.byType(GridView),
        ),
      );
      expect(gridHobi.childrenDelegate, isA<SliverChildBuilderDelegate>());
      for (final jenis in [Text, Icon, Row, Column, Container]) {
        expect(di(ProfilPage, jenis), findsWidgets, reason: '$jenis');
      }
    });

    testWidgets('font Plus Jakarta Sans di tema ikut ter-bundle', (
      tester,
    ) async {
      await bukaAplikasi(tester);
      final tema = Theme.of(tester.element(find.byType(ProfilPage)));

      final manifest =
          jsonDecode(await rootBundle.loadString('FontManifest.json')) as List;
      final fontTerdaftar = manifest.map((font) => (font as Map)['family']);

      expect(tema.textTheme.bodyLarge?.fontFamily, 'PlusJakartaSans');
      expect(fontTerdaftar, contains('PlusJakartaSans'));
    });

    testWidgets('data diri asli tampil tanpa error', (tester) async {
      await bukaAplikasi(tester, app: const ProfilApp());

      expect(tester.takeException(), isNull);
      expect(find.text(profilSaya.nama), findsOneWidget);
      expect(find.text(profilSaya.nim), findsOneWidget);
      expect(find.text(profilSaya.email), findsOneWidget);
    });
  });

  group('kartu profil', () {
    testWidgets('menampilkan angkatan yang dihitung dari NIM', (tester) async {
      await bukaAplikasi(
        tester,
        app: ProfilApp(profil: profilUji(nim: '23552011001')),
      );

      expect(
        find.descendant(
          of: find.byType(ProfileCard),
          matching: find.text('2023'),
        ),
        findsOneWidget,
      );
    });

    testWidgets('foto tampil utuh, tidak terpotong', (tester) async {
      final profil = profilUji();
      final aset = AssetImage(profil.foto);
      final foto = find.descendant(
        of: find.byType(ProfileCard),
        matching: find.byWidgetPredicate(
          (w) => w is Image && w.image == aset && !w.excludeFromSemantics,
        ),
      );

      await tester.runAsync(() async {
        await tester.pumpWidget(ProfilApp(profil: profil));
        await precacheImage(aset, tester.element(foto));
      });
      await tester.pumpAndSettle();

      final render = tester.renderObject<RenderImage>(
        find.descendant(of: foto, matching: find.byType(RawImage)),
      );
      final ukuranAsli = Size(
        render.image!.width / render.scale,
        render.image!.height / render.scale,
      );
      final hasil = applyBoxFit(
        render.fit ?? BoxFit.scaleDown,
        ukuranAsli,
        render.size,
      );

      expect(hasil.source.width, closeTo(ukuranAsli.width, 0.01));
      expect(hasil.source.height, closeTo(ukuranAsli.height, 0.01));
      expect(
        hasil.destination.aspectRatio,
        closeTo(ukuranAsli.aspectRatio, 0.01),
      );
    });

    testWidgets('kartu berayun saat muncul lalu berhenti tegak', (
      tester,
    ) async {
      await tester.pumpWidget(ProfilApp(profil: profilUji()));
      expect(rotasiKartu(tester).isIdentity(), isFalse);

      await tester.pumpAndSettle();
      expect(rotasiKartu(tester).isIdentity(), isTrue);
    });

    testWidgets('kartu diam kalau animasi dimatikan di pengaturan HP', (
      tester,
    ) async {
      tester.platformDispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(disableAnimations: true);
      addTearDown(
        tester.platformDispatcher.clearAccessibilityFeaturesTestValue,
      );

      await tester.pumpWidget(ProfilApp(profil: profilUji()));

      expect(rotasiKartu(tester).isIdentity(), isTrue);
    });
  });

  group('state management', () {
    testWidgets('tombol tema mengganti mode terang dan gelap', (tester) async {
      await bukaAplikasi(tester);
      Brightness kecerahan() =>
          Theme.of(tester.element(find.byType(ProfilPage))).brightness;

      expect(kecerahan(), Brightness.light);

      await ketuk(tester, find.byTooltip('Mode gelap'));
      expect(kecerahan(), Brightness.dark);

      await ketuk(tester, find.byTooltip('Mode terang'));
      expect(kecerahan(), Brightness.light);
    });

    testWidgets('tema awal mengikuti pengaturan HP', (tester) async {
      tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

      await bukaAplikasi(tester);

      final tema = Theme.of(tester.element(find.byType(ProfilPage)));
      expect(tema.brightness, Brightness.dark);
      expect(find.byTooltip('Mode terang'), findsOneWidget);
    });

    testWidgets('stiker status membuka pilihan dan mengganti status', (
      tester,
    ) async {
      await bukaAplikasi(tester);
      Finder labelStiker(String label) => find.descendant(
        of: find.byType(StatusSticker),
        matching: find.text(label),
      );
      expect(labelStiker('Aktif'), findsOneWidget);

      await ketuk(tester, find.byType(StatusSticker));
      await ketuk(tester, find.text('Cuti'));

      expect(labelStiker('Cuti'), findsOneWidget);
      expect(labelStiker('Aktif'), findsNothing);
    });
  });

  group('kontak', () {
    testWidgets('mengetuk kontak menyalin isinya', (tester) async {
      String? disalin;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'Clipboard.setData') {
            disalin = (call.arguments as Map)['text'] as String;
          }
          return null;
        },
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        ),
      );
      await bukaAplikasi(
        tester,
        app: ProfilApp(
          profil: profilUji(email: 'budi@example.com', telepon: '081234567890'),
        ),
      );

      await ketuk(tester, find.text('budi@example.com'));
      expect(disalin, 'budi@example.com');
      expect(find.text('Email disalin'), findsOneWidget);

      await ketuk(tester, find.text('0812-3456-7890'));
      expect(disalin, '081234567890');
    });
  });

  group('skill', () {
    testWidgets('urutan bisa diganti dari level ke nama', (tester) async {
      await bukaAplikasi(tester);

      expect(skillTampil(tester), ['Flutter', 'Dart', 'Git']);

      await ketuk(tester, find.text('Nama'));
      expect(skillTampil(tester), ['Dart', 'Flutter', 'Git']);

      await ketuk(tester, find.text('Level'));
      expect(skillTampil(tester), ['Flutter', 'Dart', 'Git']);
    });
  });

  group('hobi', () {
    testWidgets('hobi baru bisa ditambahkan lewat dialog', (tester) async {
      await bukaAplikasi(tester);
      await masukModeUbah(tester);

      await ketuk(tester, find.byTooltip('Tambah hobi'));
      await tester.enterText(find.byType(TextField), '  Memancing ');
      await ketuk(tester, find.widgetWithText(FilledButton, 'Tambah'));

      expect(hobiTampil(tester), ['Futsal', 'Musik', 'Memasak', 'Memancing']);
    });

    testWidgets('dialog menolak nama kosong dan hobi yang sudah ada', (
      tester,
    ) async {
      await bukaAplikasi(tester);
      await masukModeUbah(tester);
      await ketuk(tester, find.byTooltip('Tambah hobi'));

      await ketuk(tester, find.widgetWithText(FilledButton, 'Tambah'));
      expect(find.text('Isi nama hobi dulu'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'futsal');
      await ketuk(tester, find.widgetWithText(FilledButton, 'Tambah'));
      expect(find.text('Hobi ini sudah ada'), findsOneWidget);

      await ketuk(tester, find.text('Batal'));
      expect(hobiTampil(tester), ['Futsal', 'Musik', 'Memasak']);
    });

    testWidgets('kolom nama tetap aktif setelah Enter ditolak', (tester) async {
      await bukaAplikasi(tester);
      await masukModeUbah(tester);
      await ketuk(tester, find.byTooltip('Tambah hobi'));

      await tester.enterText(find.byType(TextField), 'Futsal');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();

      expect(find.text('Hobi ini sudah ada'), findsOneWidget);
      final kolom = tester.widget<EditableText>(find.byType(EditableText));
      expect(kolom.focusNode.hasFocus, isTrue);
    });

    testWidgets('hobi yang dihapus bisa dikembalikan dengan Urungkan', (
      tester,
    ) async {
      await bukaAplikasi(tester);
      await masukModeUbah(tester);

      await ketuk(tester, find.byTooltip('Hapus Musik'));
      expect(hobiTampil(tester), ['Futsal', 'Memasak']);
      expect(find.text('Musik dihapus'), findsOneWidget);

      await ketuk(tester, find.text('Urungkan'));
      expect(hobiTampil(tester), ['Futsal', 'Musik', 'Memasak']);
    });

    testWidgets('Urungkan tidak membuat hobi dobel', (tester) async {
      await bukaAplikasi(tester);
      await masukModeUbah(tester);

      await ketuk(tester, find.byTooltip('Hapus Musik'));
      await ketuk(tester, find.byTooltip('Tambah hobi'));
      await tester.enterText(find.byType(TextField), 'Musik');
      await ketuk(tester, find.widgetWithText(FilledButton, 'Tambah'));

      await ketuk(tester, find.text('Urungkan'));

      expect(hobiTampil(tester), ['Futsal', 'Memasak', 'Musik']);
    });

    testWidgets('pesan hapus hilang sendiri setelah beberapa detik', (
      tester,
    ) async {
      await bukaAplikasi(tester);
      await masukModeUbah(tester);
      await ketuk(tester, find.byTooltip('Hapus Musik'));
      expect(find.text('Musik dihapus'), findsOneWidget);

      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();

      expect(find.text('Musik dihapus'), findsNothing);
    });

    testWidgets('pesan hapus tetap tampil kalau pembaca layar aktif', (
      tester,
    ) async {
      tester.platformDispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(accessibleNavigation: true);
      addTearDown(
        tester.platformDispatcher.clearAccessibilityFeaturesTestValue,
      );
      await bukaAplikasi(tester);
      await masukModeUbah(tester);
      await ketuk(tester, find.byTooltip('Hapus Musik'));

      await tester.pump(const Duration(seconds: 10));
      await tester.pumpAndSettle();

      expect(find.text('Musik dihapus'), findsOneWidget);
    });

    testWidgets('tombol hapus dan tambah hanya muncul di mode ubah', (
      tester,
    ) async {
      await bukaAplikasi(tester);
      expect(find.byTooltip('Hapus Musik'), findsNothing);
      expect(find.byTooltip('Tambah hobi'), findsNothing);

      await masukModeUbah(tester);
      expect(find.byTooltip('Hapus Musik'), findsOneWidget);
      expect(find.byTooltip('Tambah hobi'), findsOneWidget);

      await ketuk(tester, find.text('Selesai'));
      expect(find.byTooltip('Hapus Musik'), findsNothing);
    });

    testWidgets('daftar hobi kosong memberi petunjuk cara menambah', (
      tester,
    ) async {
      await bukaAplikasi(
        tester,
        app: ProfilApp(profil: profilUji(hobi: [])),
      );

      expect(find.textContaining('Belum ada hobi'), findsOneWidget);
    });
  });

  group('responsif', () {
    testWidgets('layar lebar memakai dua kolom', (tester) async {
      pakaiLayar(tester, const Size(1280, 800));
      await bukaAplikasi(tester);

      final kartu = tester.getRect(find.byType(ProfileCard));
      final skill = tester.getRect(find.byType(SkillItem).first);

      expect(skill.left, greaterThan(kartu.right));
    });

    testWidgets('layar HP memakai satu kolom', (tester) async {
      pakaiLayar(tester, const Size(390, 844));
      await bukaAplikasi(tester);

      final kartu = tester.getRect(find.byType(ProfileCard));
      final skill = tester.getRect(find.byType(SkillItem).first);

      expect(skill.top, greaterThan(kartu.bottom));
    });

    testWidgets('judul AppBar sejajar dengan tepi kiri isi halaman', (
      tester,
    ) async {
      for (final lebar in [390.0, 700.0, 1280.0]) {
        pakaiLayar(tester, Size(lebar, 800));
        await bukaAplikasi(tester);

        final judul = tester.getTopLeft(find.text('Profil')).dx;
        final kartu = tester.getTopLeft(find.byType(ProfileCard)).dx;

        expect(judul, closeTo(kartu, 1), reason: 'lebar layar $lebar');
      }
    });

    testWidgets('judul AppBar tetap sejajar di HP landscape yang ber-notch', (
      tester,
    ) async {
      pakaiLayar(tester, const Size(851, 393));
      tester.view.padding = const FakeViewPadding(left: 48, right: 48);
      await bukaAplikasi(tester);

      final judul = tester.getTopLeft(find.text('Profil')).dx;
      final kartu = tester.getTopLeft(find.byType(ProfileCard)).dx;

      expect(judul, closeTo(kartu, 1));
    });

    testWidgets('teks 200% tidak memotong kata di tengah (HP 360 px)', (
      tester,
    ) async {
      pakaiLayar(tester, const Size(360, 740), teks: 2);
      await bukaAplikasi(tester);

      for (final skill in tester.widgetList<SkillItem>(
        find.byType(SkillItem),
      )) {
        cekKataUtuh(tester, find.text(skill.skill.nama));
        cekKataUtuh(tester, find.text(skill.skill.tingkat));
      }
      for (final item in tester.widgetList<HobbyItem>(find.byType(HobbyItem))) {
        cekKataUtuh(tester, find.text(item.hobi.nama));
      }
    });

    testWidgets('HP kecil dengan teks 200% tidak overflow', (tester) async {
      pakaiLayar(tester, const Size(320, 640), teks: 2);
      const namaPanjang = 'Muhammad Rizky Ananda Pratama Putra Wijayakusuma';
      await bukaAplikasi(
        tester,
        app: ProfilApp(
          profil: profilUji(
            nama: namaPanjang,
            email: 'muhammad.rizky.ananda@student.example.ac.id',
            status: StudentStatus.nonAktif,
          ),
        ),
      );
      expect(tester.takeException(), isNull);

      await masukModeUbah(tester);
      expect(tester.takeException(), isNull);

      await ketuk(tester, find.byType(StatusSticker));
      expect(tester.takeException(), isNull);
    });
  });
}

void cekKataUtuh(WidgetTester tester, Finder teks) {
  for (final element in teks.evaluate()) {
    final paragraf = element.renderObject! as RenderParagraph;
    final lebarBaris = paragraf.constraints.maxWidth;
    for (final kata in paragraf.text.toPlainText().split(RegExp(r'\s+'))) {
      final pengukur = TextPainter(
        text: TextSpan(text: kata, style: paragraf.text.style),
        textDirection: TextDirection.ltr,
        textScaler: paragraf.textScaler,
      )..layout();
      expect(
        pengukur.width,
        lessThanOrEqualTo(lebarBaris + 0.5),
        reason: '"$kata" lebih lebar dari barisnya ($lebarBaris px)',
      );
      pengukur.dispose();
    }
  }
}

Matrix4 rotasiKartu(WidgetTester tester) {
  final transform = tester.widget<Transform>(
    find
        .descendant(
          of: find.byType(ProfileCard),
          matching: find.byType(Transform),
        )
        .first,
  );
  return transform.transform;
}

Future<void> bukaAplikasi(WidgetTester tester, {Widget? app}) async {
  await tester.pumpWidget(app ?? ProfilApp(profil: profilUji()));
  await tester.pumpAndSettle();
}

Future<void> ketuk(WidgetTester tester, Finder target) async {
  await tester.ensureVisible(target);
  await tester.pumpAndSettle();
  await tester.tap(target);
  await tester.pumpAndSettle();
}

List<String> hobiTampil(WidgetTester tester) => [
  for (final item in tester.widgetList<HobbyItem>(find.byType(HobbyItem)))
    item.hobi.nama,
];

List<String> skillTampil(WidgetTester tester) => [
  for (final item in tester.widgetList<SkillItem>(find.byType(SkillItem)))
    item.skill.nama,
];

void pakaiLayar(WidgetTester tester, Size ukuran, {double teks = 1}) {
  tester.view.physicalSize = ukuran;
  tester.view.devicePixelRatio = 1;
  tester.platformDispatcher.textScaleFactorTestValue = teks;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
}

Future<void> masukModeUbah(WidgetTester tester) =>
    ketuk(tester, find.text('Ubah'));
