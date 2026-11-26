import 'package:flutter_test/flutter_test.dart';
import 'package:uts_profil_pribadi/cubit/profile_cubit.dart';
import 'package:uts_profil_pribadi/models/hobby.dart';
import 'package:uts_profil_pribadi/models/student_status.dart';

import '../fixtures.dart';

void main() {
  late ProfileCubit cubit;

  setUp(() => cubit = ProfileCubit(profilUji()));
  tearDown(() => cubit.close());

  test('ubahStatus memancarkan profil dengan status baru', () async {
    final berikutnya = cubit.stream.first;

    cubit.ubahStatus(StudentStatus.lulus);

    expect((await berikutnya).status, StudentStatus.lulus);
  });

  test('tambahHobi menaruh hobi baru di akhir daftar', () {
    cubit.tambahHobi(const Hobby(nama: 'Memancing'));

    expect(namaHobi(cubit.state), ['Futsal', 'Musik', 'Memasak', 'Memancing']);
  });

  test('hobi yang dihapus bisa dikembalikan ke posisi semula', () {
    cubit.hapusHobi(1);
    expect(namaHobi(cubit.state), ['Futsal', 'Memasak']);

    cubit.tambahHobi(const Hobby(nama: 'Musik'), posisi: 1);
    expect(namaHobi(cubit.state), ['Futsal', 'Musik', 'Memasak']);
  });
}
