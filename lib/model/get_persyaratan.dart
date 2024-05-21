// To parse this JSON data, do
//
//     final getPersyaratan = getPersyaratanFromJson(jsonString);

import 'dart:convert';

GetPersyaratan getPersyaratanFromJson(String str) =>
    GetPersyaratan.fromJson(json.decode(str));

String getPersyaratanToJson(GetPersyaratan data) => json.encode(data.toJson());

class GetPersyaratan {
  bool status;
  String message;
  List<Datum> data;

  GetPersyaratan({
    required this.status,
    required this.message,
    required this.data,
  });

  factory GetPersyaratan.fromJson(Map<String, dynamic> json) => GetPersyaratan(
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
  String jenis;
  String formulir;
  String aktif;
  List<String> detail;

  Datum({
    required this.keynum,
    required this.jenis,
    required this.formulir,
    required this.aktif,
    required this.detail,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        keynum: json["keynum"],
        jenis: json["jenis"],
        formulir: json["formulir"],
        aktif: json["aktif"],
        detail: List<String>.from(json["detail"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "keynum": keynum,
        "jenis": jenis,
        "formulir": formulir,
        "aktif": aktif,
        "detail": List<dynamic>.from(detail.map((x) => x)),
      };
}
