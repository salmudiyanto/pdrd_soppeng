import 'dart:convert';

GetPbb getPbbFromJson(String str) => GetPbb.fromJson(json.decode(str));

String getPbbToJson(GetPbb data) => json.encode(data.toJson());

class GetPbb {
  bool status;
  String message;
  String namaWp;
  String nop;
  String alamatWp;
  List<Map<String, String>> data;

  GetPbb({
    required this.status,
    required this.message,
    required this.namaWp,
    required this.nop,
    required this.alamatWp,
    required this.data,
  });

  factory GetPbb.fromJson(Map<String, dynamic> json) => GetPbb(
        status: json["status"],
        message: json["message"],
        namaWp: json["nama_wp"],
        nop: json["nop"],
        alamatWp: json["alamat_wp"],
        data: json["status"]
            ? List<Map<String, String>>.from(json["data"].map((x) =>
                Map.from(x).map((k, v) => MapEntry<String, String>(k, v))))
            : [],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "nama_wp": namaWp,
        "nop": nop,
        "alamat_wp": alamatWp,
        "data": status
            ? List<dynamic>.from(data.map((x) =>
                Map.from(x).map((k, v) => MapEntry<String, dynamic>(k, v))))
            : [],
      };
}
