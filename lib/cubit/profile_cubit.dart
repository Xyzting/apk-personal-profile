import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/hobby.dart';
import '../models/profile.dart';
import '../models/student_status.dart';

class ProfileCubit extends Cubit<Profile> {
  ProfileCubit(super.profilAwal);

  void ubahStatus(StudentStatus status) => emit(state.ubahStatus(status));

  void tambahHobi(Hobby hobi, {int? posisi}) =>
      emit(state.tambahHobi(hobi, posisi: posisi));

  void hapusHobi(int index) => emit(state.hapusHobi(index));
}
