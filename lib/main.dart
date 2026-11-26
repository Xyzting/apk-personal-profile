import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cubit/profile_cubit.dart';
import 'data/profil_saya.dart';
import 'models/profile.dart';
import 'pages/profil_page.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const ProfilApp());
}

class ProfilApp extends StatefulWidget {
  const ProfilApp({super.key, this.profil = profilSaya});

  final Profile profil;

  @override
  State<ProfilApp> createState() => _ProfilAppState();
}

class _ProfilAppState extends State<ProfilApp> {
  bool _modeGelap = false;

  @override
  void initState() {
    super.initState();
    _modeGelap =
        WidgetsBinding.instance.platformDispatcher.platformBrightness ==
        Brightness.dark;
  }

  void _gantiTema() {
    setState(() {
      _modeGelap = !_modeGelap;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProfileCubit(widget.profil),
      child: MaterialApp(
        title: 'Profil Pribadi',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.terang,
        darkTheme: AppTheme.gelap,
        themeMode: _modeGelap ? ThemeMode.dark : ThemeMode.light,
        home: ProfilPage(modeGelap: _modeGelap, onGantiTema: _gantiTema),
      ),
    );
  }
}
