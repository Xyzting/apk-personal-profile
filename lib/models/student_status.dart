enum StudentStatus {
  aktif('Aktif', 'Sedang mengikuti perkuliahan'),
  cuti('Cuti', 'Berhenti kuliah sementara dengan izin kampus'),
  nonAktif('Non-aktif', 'Tidak terdaftar di semester ini'),
  lulus('Lulus', 'Sudah menyelesaikan studi');

  const StudentStatus(this.label, this.keterangan);

  final String label;
  final String keterangan;
}
