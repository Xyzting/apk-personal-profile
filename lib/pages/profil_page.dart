import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../cubit/profile_cubit.dart';
import '../models/hobby.dart';
import '../models/profile.dart';
import '../models/skill.dart';
import '../models/student_status.dart';
import '../widgets/add_hobby_dialog.dart';
import '../widgets/hobby_item.dart';
import '../widgets/info_card.dart';
import '../widgets/profile_card.dart';
import '../widgets/section_title.dart';
import '../widgets/skill_item.dart';
import '../widgets/status_picker.dart';

class ProfilPage extends StatefulWidget {
  const ProfilPage({
    super.key,
    required this.modeGelap,
    required this.onGantiTema,
  });

  final bool modeGelap;
  final VoidCallback onGantiTema;

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  static const _lebarDuaKolom = 840.0;

  SkillSort _urutanSkill = SkillSort.level;
  bool _modeUbahHobi = false;

  static double _padding(bool duaKolom) => duaKolom ? 32 : 20;

  static double _lebarMaks(bool duaKolom) => duaKolom ? 1040 : 560;

  static double _tepiKonten(double lebarLayar) {
    final duaKolom = lebarLayar >= _lebarDuaKolom;
    final sisa = lebarLayar - 2 * _padding(duaKolom) - _lebarMaks(duaKolom);
    return _padding(duaKolom) + math.max(0, sisa / 2);
  }

  @override
  Widget build(BuildContext context) {
    final lebarArea =
        MediaQuery.sizeOf(context).width -
        MediaQuery.paddingOf(context).horizontal;
    final tepi = _tepiKonten(lebarArea);

    return Scaffold(
      appBar: AppBar(
        titleSpacing: tepi,
        title: const Text('Profil'),
        actions: [
          _tombolTema(),
          SizedBox(width: math.max(0, tepi - 12)),
        ],
      ),
      body: SafeArea(
        top: false,
        child: BlocBuilder<ProfileCubit, Profile>(
          builder: (context, profil) => LayoutBuilder(
            builder: (context, constraints) {
              final duaKolom = constraints.maxWidth >= _lebarDuaKolom;

              final kartu = ProfileCard(
                profil: profil,
                onStatusTap: () => _pilihStatus(profil.status),
              );
              final kontak = _bagianKontak(profil);
              final skill = _bagianSkill(profil, diAtas: duaKolom);
              final hobi = _bagianHobi(profil);

              return SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  _padding(duaKolom),
                  8,
                  _padding(duaKolom),
                  40,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: _lebarMaks(duaKolom)),
                    child: duaKolom
                        ? Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 5,
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [kartu, kontak],
                                ),
                              ),
                              const SizedBox(width: 40),
                              Expanded(
                                flex: 6,
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [skill, hobi],
                                ),
                              ),
                            ],
                          )
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [kartu, kontak, skill, hobi],
                          ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _tombolTema() {
    return IconButton(
      tooltip: widget.modeGelap ? 'Mode terang' : 'Mode gelap',
      visualDensity: VisualDensity.standard,
      onPressed: widget.onGantiTema,
      icon: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        transitionBuilder: (child, animasi) => RotationTransition(
          turns: Tween(begin: 0.75, end: 1.0).animate(animasi),
          child: FadeTransition(opacity: animasi, child: child),
        ),
        child: Icon(
          widget.modeGelap
              ? Icons.light_mode_outlined
              : Icons.dark_mode_outlined,
          key: ValueKey(widget.modeGelap),
        ),
      ),
    );
  }

  Widget _bagianKontak(Profile profil) {
    final daftarKontak = [
      (
        ikon: FontAwesomeIcons.solidEnvelope,
        label: 'Email',
        tampil: profil.email,
        salin: profil.email,
      ),
      (
        ikon: FontAwesomeIcons.phone,
        label: 'Telepon',
        tampil: profil.teleponTampil,
        salin: profil.telepon,
      ),
      (
        ikon: FontAwesomeIcons.github,
        label: 'GitHub',
        tampil: profil.github,
        salin: profil.github,
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionTitle('Kontak'),
        for (final kontak in daftarKontak)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: InfoCard(
              ikon: kontak.ikon,
              label: kontak.label,
              nilai: kontak.tampil,
              onTap: () => _salin(kontak.label, kontak.salin),
            ),
          ),
      ],
    );
  }

  Widget _bagianSkill(Profile profil, {required bool diAtas}) {
    final skema = Theme.of(context).colorScheme;
    final daftarSkill = profil.skillTerurut(_urutanSkill);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(
          'Skill',
          jarakAtas: diAtas ? 0 : 32,
          aksi: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final urutan in SkillSort.values)
                ChoiceChip(
                  label: Text(urutan.label),
                  selected: _urutanSkill == urutan,
                  onSelected: (_) => setState(() => _urutanSkill = urutan),
                ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(
            color: skema.surfaceContainerLow,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: skema.outlineVariant),
          ),
          child: ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            itemCount: daftarSkill.length,
            itemBuilder: (context, index) =>
                SkillItem(skill: daftarSkill[index]),
          ),
        ),
      ],
    );
  }

  Widget _bagianHobi(Profile profil) {
    final teks = Theme.of(context).textTheme;
    final skalaHuruf = MediaQuery.textScalerOf(context);
    final jumlahUbin = profil.hobi.length + (_modeUbahHobi ? 1 : 0);
    const jarak = 10.0;

    final gayaNama = teks.labelLarge!;
    final tinggiDuaBaris =
        skalaHuruf.scale(gayaNama.fontSize!) * gayaNama.height! * 2;
    final tinggiUbin = 24 + 44 + 8 + tinggiDuaBaris + 2;

    final lebarMinUbin = skalaHuruf.scale(96);
    int hitungKolom(double lebar) =>
        ((lebar + jarak) / (lebarMinUbin + jarak)).floor().clamp(1, 4);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(
          'Hobi',
          aksi: TextButton.icon(
            onPressed: () => setState(() => _modeUbahHobi = !_modeUbahHobi),
            icon: Icon(
              _modeUbahHobi ? Icons.check_rounded : Icons.edit_outlined,
              size: 18,
            ),
            label: Text(_modeUbahHobi ? 'Selesai' : 'Ubah'),
          ),
        ),
        if (jumlahUbin == 0)
          Text(
            'Belum ada hobi. Ketuk Ubah untuk menambahkan.',
            style: teks.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          )
        else
          LayoutBuilder(
            builder: (context, constraints) => GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: hitungKolom(constraints.maxWidth),
                mainAxisExtent: tinggiUbin,
                mainAxisSpacing: jarak,
                crossAxisSpacing: jarak,
              ),
              itemCount: jumlahUbin,
              itemBuilder: (context, index) {
                if (index == profil.hobi.length) {
                  return AddHobbyItem(onTap: _tambahHobi);
                }
                return HobbyItem(
                  hobi: profil.hobi[index],
                  onHapus: _modeUbahHobi ? () => _hapusHobi(index) : null,
                );
              },
            ),
          ),
      ],
    );
  }

  Future<void> _salin(String label, String nilai) async {
    await Clipboard.setData(ClipboardData(text: nilai));
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('$label disalin')));
  }

  Future<void> _pilihStatus(StudentStatus sekarang) async {
    final cubit = context.read<ProfileCubit>();
    final dipilih = await showModalBottomSheet<StudentStatus>(
      context: context,
      builder: (context) => StatusPicker(terpilih: sekarang),
    );
    if (dipilih != null) cubit.ubahStatus(dipilih);
  }

  Future<void> _tambahHobi() async {
    final cubit = context.read<ProfileCubit>();
    final nama = await showDialog<String>(
      context: context,
      builder: (context) => AddHobbyDialog(validasi: cubit.state.validasiHobi),
    );
    if (nama != null) cubit.tambahHobi(Hobby(nama: nama));
  }

  void _hapusHobi(int index) {
    final cubit = context.read<ProfileCubit>();
    final hobi = cubit.state.hobi[index];
    cubit.hapusHobi(index);

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${hobi.nama} dihapus'),
          persist: MediaQuery.accessibleNavigationOf(context),
          action: SnackBarAction(
            label: 'Urungkan',
            onPressed: () {
              if (cubit.state.validasiHobi(hobi.nama) == null) {
                cubit.tambahHobi(hobi, posisi: index);
              }
            },
          ),
        ),
      );
  }
}
