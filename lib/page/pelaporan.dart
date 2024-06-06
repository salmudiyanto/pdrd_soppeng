import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:horizontal_data_table/horizontal_data_table.dart';
import 'package:intl/intl.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:pdrd_soppeng/const.dart';
import 'package:pdrd_soppeng/page/grafik.dart';
import 'package:pdrd_soppeng/widget/custom_appbar.dart';
import 'package:pdrd_soppeng/widget/custom_button.dart';
import 'package:http/http.dart' as http;

class PelaporanScreen extends StatefulWidget {
  const PelaporanScreen({super.key});

  @override
  State<PelaporanScreen> createState() => _PelaporanScreenState();
}

class _PelaporanScreenState extends State<PelaporanScreen> {
  NumberFormat rupiahFormat =
      NumberFormat.currency(locale: 'id_ID', symbol: 'Rp. ');
  bool load = true, tampilDetail = false;
  final String currentYear = DateFormat('yyyy').format(DateTime.now());
  final List<String> kecamatan = [
    'MARIO RIWAWO',
    'LILI RIAJA',
    'GANRA',
    'LILI RILAU',
    'LALABATA',
    'MARIO RIAWA',
    'DONRI DONRI',
    'CITTA'
  ];
  List target = [];
  List trealisasi = [];
  List sisa = [];
  List persen = [];
  String pesan = "";
  String status = "",
      message = "",
      ketetapan = "",
      penerimaan = "",
      realisasi = "",
      totalpenerimaan = "";
  late List<String> _totalfield;

  late List<String> _judulfield = [];

  _caridata() async {
    final response = await http.get(
        Uri.parse("${VariableAPK.url2}jsonRealtime"),
        headers: {"Accept": "application/json"});
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      pesan = data['message'];
      if (data['status'] == true) {
        setState(() {
          message = data['message'];
          ketetapan = data['ketetapan'];
          penerimaan = data['penerimaan'];
          realisasi = data['realisasi'];
          totalpenerimaan = data['totalpenerimaan'];

          // final realisasiString = data['listrealisasi'];
          // List<int> ubahRealisasi = realisasiString.map((String value) {
          //   double parsedValue = double.parse(value);
          //   int intValue = parsedValue.toInt();
          //   return intValue;
          // }).toList();

          trealisasi = data['listrealisasi'];
          target = data['listtarget'];
          sisa = data['listsisa'];
          persen = data['listpersen'];

          _totalfield = [ketetapan, realisasi, penerimaan, totalpenerimaan];
          _judulfield = [
            "Total Target Ketetapan Tahun $currentYear",
            "Total Realisasi Ketetapan Tahun $currentYear",
            "Total Penerimaan Hari Ini Ketetapan PBB Tahun $currentYear",
            "Total Penerimaan Hari Ini"
          ];

          load = false;

          tampilDetail = true;
        });
      } else {
        tampilDetail = false;
      }
    } else {
      pesan = "Gagal membuat koneksi";
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    _caridata();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: CustomAppBar(
          height: size.height * .1,
          child: Row(
            children: [
              Container(
                width: size.width * .8,
                child: Padding(
                  padding: const EdgeInsets.all(5.0),
                  child: Column(
                    children: [
                      Text(
                        "Badan Pengelolaan Keuangan dan Pendapatan Daerah",
                        style: TextStyle(
                            fontSize: 10,
                            fontFamily: 'Tahoma',
                            fontWeight: FontWeight.w600),
                      ),
                      Text(
                        "Target dan Realisasi Ketetapan PBB Tahun $currentYear",
                        style: TextStyle(
                            fontSize: 10,
                            fontFamily: 'Tahoma',
                            fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                width: size.width * .2,
                child: Padding(
                  padding: EdgeInsets.all(5),
                  child: CustomButton(
                    onPressed: () {
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) => const GrafikScreen()));
                    },
                    backgroundColor: VariableAPK.secondaryColor,
                    title: "Grafik",
                    height: size.height * .6,
                    width: size.width * .6,
                  ),
                ),
              )
            ],
          ),
        ),
        body: load
            ? loading()
            : Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      decoration: BoxDecoration(
                          border: Border.all(),
                          borderRadius: BorderRadius.all(Radius.circular(10))),
                      height: size.height * .5,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: HorizontalDataTable(
                          leftHandSideColumnWidth: 200,
                          rightHandSideColumnWidth: 700,
                          isFixedHeader: true,
                          headerWidgets: _getTitleWidget(),
                          leftSideItemBuilder: _generateFirstColumnRow,
                          rightSideItemBuilder: _generateRightHandSideColumnRow,
                          itemCount: kecamatan.length,
                          rowSeparatorWidget: const Divider(
                            color: Colors.black54,
                            height: 1.0,
                            thickness: 0.0,
                          ),
                          leftHandSideColBackgroundColor: Colors.white,
                          // rightHandSideColBackgroundColor: VariableAPK.thirdColor,
                        ),
                      ),
                    ),
                  ),
                  Container(
                    height: size.height * .25,
                    child: Padding(
                      padding: EdgeInsets.all(5),
                      child: Container(
                        decoration: BoxDecoration(border: Border.all()),
                        child: HorizontalDataTable(
                          leftHandSideColumnWidth: size.width * .5,
                          rightHandSideColumnWidth: size.width * .5,
                          leftSideItemBuilder: _totalJudul,
                          rightSideItemBuilder: _totalNilai,
                          itemCount: 4,
                          rowSeparatorWidget: Divider(
                            // color: VariableAPK.secondaryColor,
                            height: 1.0,
                            thickness: 0.0,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  List<Widget> _getTitleWidget() {
    return [
      _getTitleItemWidget('KECAMATAN', 200),
      _getTitleItemWidget('TARGET', 200),
      _getTitleItemWidget('REALISASI', 200),
      _getTitleItemWidget('SISA', 200),
      _getTitleItemWidget('PERSEN', 100),
    ];
  }

  Widget _getTitleItemWidget(String label, double width) {
    return Container(
      decoration: BoxDecoration(
          border: Border.all(width: .2), color: Color(0xFF0074a8)),
      child: Text(label,
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
      width: width,
      height: 35,
      padding: EdgeInsets.fromLTRB(5, 0, 0, 0),
      alignment: Alignment.center,
    );
  }

  Widget _generateFirstColumnRow(BuildContext context, int index) {
    return Container(
      child: Text(
        kecamatan[index],
        style: TextStyle(fontFamily: 'Tahoma'),
      ),
      decoration: BoxDecoration(
          color: index % 2 == 0
              ? Color.fromARGB(255, 228, 243, 213)
              : Colors.white,
          border: Border(
              right: BorderSide(
                  color: Color.fromARGB(255, 136, 136, 136), width: 1),
              bottom: BorderSide(
                  color: Color.fromARGB(255, 136, 136, 136), width: 1))),
      width: 200,
      height: 20,
      padding: EdgeInsets.fromLTRB(5, 0, 0, 0),
      alignment: Alignment.centerLeft,
    );
  }

  Widget _totalJudul(BuildContext context, int index) {
    return Container(
      decoration: BoxDecoration(color: Color.fromARGB(255, 238, 230, 185)),
      child: Text(
        _judulfield[index],
        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
      ),
      height: 20,
      padding: EdgeInsets.fromLTRB(5, 0, 0, 0),
      alignment: Alignment.centerLeft,
    );
  }

  Widget _totalNilai(BuildContext context, int index) {
    return Container(
      decoration: BoxDecoration(
          color: Color.fromARGB(255, 238, 230, 185),
          border: Border(right: BorderSide(width: 1))),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Row(
          children: [
            Text(
              " :  Rp. ",
              style:
                  TextStyle(fontFamily: 'Tahoma', fontWeight: FontWeight.w600),
            ),
            Text(
              _totalfield[index],
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),

      height: 20,
      // padding: EdgeInsets.fromLTRB(5, 0, 0, 0),
      alignment: Alignment.centerLeft,
    );
  }

  Widget _generateRightHandSideColumnRow(BuildContext context, int index) {
    return Row(
      children: <Widget>[
        Container(
          child: Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Text("${target[index]}"),
          ),
          decoration: BoxDecoration(
              color: index % 2 == 0
                  ? Color.fromARGB(255, 228, 243, 213)
                  : Colors.white,
              border: Border(
                right: BorderSide(
                    color: Color.fromARGB(255, 136, 136, 136), width: 1),
                bottom: BorderSide(
                    color: Color.fromARGB(255, 136, 136, 136), width: 1),
              )),
          width: 200,
          height: 20,
          padding: EdgeInsets.fromLTRB(5, 0, 0, 0),
          alignment: Alignment.centerRight,
        ),
        Container(
          child: Text("${trealisasi[index]}"),
          decoration: BoxDecoration(
              color: index % 2 == 0
                  ? Color.fromARGB(255, 228, 243, 213)
                  : Colors.white,
              border: Border(
                right: BorderSide(
                    color: Color.fromARGB(255, 136, 136, 136), width: 1),
                bottom: BorderSide(
                    color: Color.fromARGB(255, 136, 136, 136), width: 1),
              )),
          width: 200,
          height: 20,
          padding: EdgeInsets.fromLTRB(5, 0, 0, 0),
          alignment: Alignment.centerRight,
        ),
        Container(
          child: Text("${sisa[index]}"),
          decoration: BoxDecoration(
              color: index % 2 == 0
                  ? Color.fromARGB(255, 228, 243, 213)
                  : Colors.white,
              border: Border(
                right: BorderSide(
                    color: Color.fromARGB(255, 136, 136, 136), width: 1),
                bottom: BorderSide(
                    color: Color.fromARGB(255, 136, 136, 136), width: 1),
              )),
          width: 200,
          height: 20,
          padding: EdgeInsets.fromLTRB(5, 0, 0, 0),
          alignment: Alignment.centerRight,
        ),
        Container(
          child: Text("${persen[index]} %"),
          decoration: BoxDecoration(
              color: index % 2 == 0
                  ? Color.fromARGB(255, 228, 243, 213)
                  : Colors.white,
              border: Border(
                right: BorderSide(
                    color: Color.fromARGB(255, 136, 136, 136), width: 1),
                bottom: BorderSide(
                    color: Color.fromARGB(255, 136, 136, 136), width: 1),
              )),
          width: 100,
          height: 20,
          padding: EdgeInsets.fromLTRB(5, 0, 0, 0),
          alignment: Alignment.centerRight,
        ),
      ],
    );
  }

  Widget loading() {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          LoadingAnimationWidget.prograssiveDots(
              color: VariableAPK.primaryColor, size: 70),
          const Text("Sedang mencari data...")
        ],
      ),
    );
  }
}
