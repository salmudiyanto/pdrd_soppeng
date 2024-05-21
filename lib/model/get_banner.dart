import 'dart:convert';

GetBanner getBannerFromJson(String str) => GetBanner.fromJson(json.decode(str));

String getBannerToJson(GetBanner data) => json.encode(data.toJson());

class GetBanner {
  bool status;
  String message;
  List<Datum> data;

  GetBanner({
    required this.status,
    required this.message,
    required this.data,
  });

  factory GetBanner.fromJson(Map<String, dynamic> json) => GetBanner(
        status: json["status"],
        message: json["message"],
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class Datum {
  String keynum;
  String namafile;
  String tipe;
  String stat;
  DateTime updateAt;

  Datum({
    required this.keynum,
    required this.namafile,
    required this.tipe,
    required this.stat,
    required this.updateAt,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        keynum: json["keynum"],
        namafile: json["namafile"],
        tipe: json["tipe"],
        stat: json["stat"],
        updateAt: DateTime.parse(json["update_at"]),
      );

  Map<String, dynamic> toJson() => {
        "keynum": keynum,
        "namafile": namafile,
        "tipe": tipe,
        "stat": stat,
        "update_at": updateAt.toIso8601String(),
      };
}
