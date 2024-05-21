class DataModel {
  final String nmWpSppt;
  final String jlnWpSppt;
  final String pbbYgHarusDibayarSppt;
  final String tglJatuhTempoSppt;
  final String alamatOp;

  DataModel({
    required this.nmWpSppt,
    required this.jlnWpSppt,
    required this.pbbYgHarusDibayarSppt,
    required this.tglJatuhTempoSppt,
    required this.alamatOp,
  });

  factory DataModel.fromJson(Map<String, dynamic> json) {
    return DataModel(
      nmWpSppt: json['nm_wp_sppt'],
      jlnWpSppt: json['jln_wp_sppt'],
      pbbYgHarusDibayarSppt: json['pbb_yg_harus_dibayar_sppt'],
      tglJatuhTempoSppt: json['tgl_jatuh_tempo_sppt'],
      alamatOp: json['alamat_op'],
    );
  }
}
