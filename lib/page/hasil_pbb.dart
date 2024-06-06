import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:horizontal_data_table/horizontal_data_table.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:http/http.dart' as http;
import 'package:motion_toast/motion_toast.dart';
import 'package:motion_toast/resources/arrays.dart';
import 'package:pdrd_soppeng/const.dart';
import 'package:pdrd_soppeng/model/get_pbb.dart';

class HasilPBB extends StatefulWidget {
  final String nop;
  const HasilPBB({super.key, required this.nop});

  @override
  State<HasilPBB> createState() => _HasilPBBState();
}

class _HasilPBBState extends State<HasilPBB> {
  bool load = true, tampilDetail = true;
  String pesan = "";
  late String namawp, alamatwp;
  List dataPBB = [];
  late String nopbaru;
  Future _caridata() async {
    http.Response hasil = await http.get(
        Uri.parse("${VariableAPK.url2}jsonPBB/${widget.nop}"),
        headers: {"Accept": "application/json"});
    if (hasil.statusCode == 200) {
      final data = getPbbFromJson(hasil.body);
      if (data.status == true) {
        setState(() {
          // ScaffoldMessenger.of(context).showSnackBar(
          //   SnackBar(content: Text(pesan)),
          // );
          namawp = data.namaWp;
          alamatwp = data.alamatWp;
          dataPBB = data.data;
          print(dataPBB[1]['nama_wp']);
          nopbaru = data.nop;
          tampilDetail = false;
          load = false;
        });
      } else {
        setState(() {
          load = false;
          tampilDetail = true;
        });
      }
    } else {
      setState(() {
        pesan = "Gagal membuat koneksi";
        MotionToast.error(
          title: const Text(
            'Internet Error',
            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          description: Text(pesan),
          position: MotionToastPosition.top,
          barrierColor: Colors.black.withOpacity(0.3),
          width: 300,
          height: 80,
          dismissable: true,
          toastDuration: Duration(milliseconds: 60000),
        ).show(context);
      });
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    _caridata();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: VariableAPK.backgroundColor,
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage("assets/bgbg.png"), fit: BoxFit.fill),
          ),
          child: Container(
            child: Column(children: [
              Container(
                height: size.height * .01,
                color: VariableAPK.primaryColor,
              ),
              Container(
                height: size.height * .2,
                width: size.width,
                decoration: const BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage('assets/bannerpembayaran.png'),
                        fit: BoxFit.fill)),
              ),
              Container(
                height: size.height * .01,
                width: size.width,
                decoration: const BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage('assets/batas.jpeg'),
                        fit: BoxFit.fill)),
              ),
              Container(
                margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
                // color: Colors.blueAccent,
                width: size.width,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(5.0),
                      child: Container(
                        alignment: Alignment.bottomCenter,
                        decoration: BoxDecoration(
                            border: Border.all(color: VariableAPK.thirdColor),
                            borderRadius:
                                const BorderRadius.all(Radius.circular(10))),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 8, horizontal: 10),
                          child: load
                              ? loading()
                              : tampilDetail
                                  ? const Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Data Tidak ada!',
                                          style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600),
                                        ),
                                        Text(
                                          "Data tidak dapat ditemukan, periksa apakah nop benar.",
                                          style: const TextStyle(fontSize: 12),
                                        ),
                                      ],
                                    )
                                  : _SPPTDetail(
                                      size, namawp, alamatwp, nopbaru),
                        ),
                      ),
                    ),
                    Container(
                      alignment: Alignment.topLeft,
                      decoration: BoxDecoration(
                          border: Border.all(color: VariableAPK.thirdColor),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(10))),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 1),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: (size.height * .5) -
                                  MediaQuery.of(context).viewInsets.bottom,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: HorizontalDataTable(
                                  leftHandSideColumnWidth: 30,
                                  rightHandSideColumnWidth: 1200,
                                  isFixedHeader: true,
                                  headerWidgets: _getTitleWidget(),
                                  leftSideItemBuilder: _generateFirstColumnRow,
                                  rightSideItemBuilder:
                                      _generateRightHandSideColumnRow,
                                  itemCount: dataPBB.length,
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
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ]),
          ),
        ),
      ),
    );
  }

  Widget _generateFirstColumnRow(BuildContext context, int index) {
    return Container(
      child: Text("${index + 1}"),
      decoration: BoxDecoration(
          color:
              index % 2 == 0 ? Color.fromARGB(255, 231, 193, 88) : Colors.white,
          border: Border(
              right: BorderSide(color: Colors.black, width: 1),
              bottom: BorderSide(color: Colors.black, width: 1))),
      width: 30,
      height: 20,
      padding: EdgeInsets.fromLTRB(5, 0, 0, 0),
      alignment: Alignment.centerLeft,
    );
  }

  Widget _generateRightHandSideColumnRow(BuildContext context, int index) {
    return Row(
      children: <Widget>[
        Container(
          decoration: BoxDecoration(
              color: index % 2 == 0
                  ? Color.fromARGB(255, 231, 193, 88)
                  : Colors.white,
              border: const Border(
                  right: BorderSide(color: Colors.black, width: 1),
                  bottom: BorderSide(color: Colors.black, width: 1))),
          width: 200,
          height: 20,
          padding: EdgeInsets.fromLTRB(5, 0, 0, 0),
          alignment: Alignment.centerLeft,
          child: Text(dataPBB[index]['jalan_op']),
        ),
        Container(
          decoration: BoxDecoration(
              color: index % 2 == 0
                  ? Color.fromARGB(255, 231, 193, 88)
                  : Colors.white,
              border: Border(
                  right: BorderSide(color: Colors.black, width: 1),
                  bottom: BorderSide(color: Colors.black, width: 1))),
          width: 100,
          height: 20,
          padding: EdgeInsets.fromLTRB(5, 0, 0, 0),
          alignment: Alignment.centerLeft,
          child: Text(dataPBB[index]['thn_pajak_sppt']),
        ),
        Container(
          decoration: BoxDecoration(
              color: index % 2 == 0
                  ? Color.fromARGB(255, 231, 193, 88)
                  : Colors.white,
              border: Border(
                  right: BorderSide(color: Colors.black, width: 1),
                  bottom: BorderSide(color: Colors.black, width: 1))),
          width: 200,
          height: 20,
          padding: EdgeInsets.fromLTRB(5, 0, 0, 0),
          alignment: Alignment.centerLeft,
          child: Text(dataPBB[index]['pbb_yg_harus_dibayar_sppt']),
        ),
        Container(
          decoration: BoxDecoration(
              color: index % 2 == 0
                  ? Color.fromARGB(255, 231, 193, 88)
                  : Colors.white,
              border: Border(
                  right: BorderSide(color: Colors.black, width: 1),
                  bottom: BorderSide(color: Colors.black, width: 1))),
          width: 100,
          height: 20,
          padding: EdgeInsets.fromLTRB(5, 0, 0, 0),
          alignment: Alignment.centerLeft,
          child: Text(dataPBB[index]['tgl_jatuh_tempo_sppt']),
        ),
        Container(
          decoration: BoxDecoration(
              color: index % 2 == 0
                  ? Color.fromARGB(255, 231, 193, 88)
                  : Colors.white,
              border: Border(
                  right: BorderSide(color: Colors.black, width: 1),
                  bottom: BorderSide(color: Colors.black, width: 1))),
          width: 200,
          height: 20,
          padding: EdgeInsets.fromLTRB(5, 0, 0, 0),
          alignment: Alignment.centerLeft,
          child: Text("Rp. ${dataPBB[index]['denda_sppt']}"),
        ),
        Container(
          decoration: BoxDecoration(
              color: index % 2 == 0
                  ? Color.fromARGB(255, 231, 193, 88)
                  : Colors.white,
              border: Border(
                  right: BorderSide(color: Colors.black, width: 1),
                  bottom: BorderSide(color: Colors.black, width: 1))),
          width: 200,
          height: 20,
          padding: EdgeInsets.fromLTRB(5, 0, 0, 0),
          alignment: Alignment.centerLeft,
          child: Text("Rp. ${dataPBB[index]['jml_sppt_yg_dibyr']}"),
        ),
        Container(
          decoration: BoxDecoration(
              color: index % 2 == 0
                  ? Color.fromARGB(255, 231, 193, 88)
                  : Colors.white,
              border: Border(
                  right: BorderSide(color: Colors.black, width: 1),
                  bottom: BorderSide(color: Colors.black, width: 1))),
          width: 100,
          height: 20,
          padding: EdgeInsets.fromLTRB(5, 0, 0, 0),
          alignment: Alignment.centerLeft,
          child: dataPBB[index]['status_pembayaran_sppt'] == "1"
              ? Text(dataPBB[index]['tgl_pembayaran_sppt'])
              : Text("-"),
        ),
        Container(
          decoration: BoxDecoration(
              color: dataPBB[index]['status_pembayaran_sppt'] == "1"
                  ? Colors.green
                  : Colors.red,
              border: Border(
                  right: BorderSide(color: Colors.black, width: 1),
                  bottom: BorderSide(color: Colors.black, width: 1))),
          width: 100,
          height: 20,
          padding: EdgeInsets.fromLTRB(5, 0, 0, 0),
          alignment: Alignment.centerLeft,
          child: dataPBB[index]['status_pembayaran_sppt'] == "1"
              ? Text("Sudah Bayar")
              : Text("Belum Bayar"),
        ),
      ],
    );
  }

  List<Widget> _getTitleWidget() {
    return [
      _getTitleItemWidget('No.', 30),
      _getTitleItemWidget('Jalan OP', 200),
      _getTitleItemWidget('Tahun Pajak', 100),
      _getTitleItemWidget('Jumlah Bayar', 200),
      _getTitleItemWidget('Tgl Jatuh Tempo', 100),
      _getTitleItemWidget('Denda', 200),
      _getTitleItemWidget('Total Bayar', 200),
      _getTitleItemWidget('Tgl Bayar', 100),
      _getTitleItemWidget('Status Pembayaran', 100),
    ];
  }

  Widget _getTitleItemWidget(String label, double width) {
    return Container(
      decoration: BoxDecoration(
          border: Border.all(width: .2), color: VariableAPK.thirdColor),
      child: Text(label, style: TextStyle(fontWeight: FontWeight.bold)),
      width: width,
      height: 20,
      padding: EdgeInsets.fromLTRB(5, 0, 0, 0),
      alignment: Alignment.center,
    );
  }

  Container _SPPTDetail(Size size, String namawp, String alamatwp, String nop) {
    return Container(
      child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  width: size.width * .2,
                  // color: Colors.amber,
                  child: Text(
                    "Data NOP",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
                Container(
                  width: size.width * .6,
                  // color: Colors.blue,
                  child: Text(
                    ": ${nop}",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                )
                // Column(
                //   crossAxisAlignment: CrossAxisAlignment.start,
                //   children: [
                //     Text(
                //       'NOP',
                //       style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                //     ),
                //   ],
                // ),
              ],
            ),
            const Gap(5),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  width: size.width * .2,
                  // color: Colors.amber,
                  child: Text(
                    "Nama WP",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
                Container(
                  width: size.width * .6,
                  // color: Colors.blue,
                  child: Text(
                    ": ${namawp}",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                )
                // Column(
                //   crossAxisAlignment: CrossAxisAlignment.start,
                //   children: [
                //     Text(
                //       'NOP',
                //       style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                //     ),
                //   ],
                // ),
              ],
            ),
            const Gap(5),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  width: size.width * .2,
                  // color: Colors.amber,
                  child: Text(
                    "Alamat WP",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
                Container(
                  width: size.width * .6,
                  // color: Colors.blue,
                  child: Text(
                    ": ${alamatwp}",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                )
                // Column(
                //   crossAxisAlignment: CrossAxisAlignment.start,
                //   children: [
                //     Text(
                //       'NOP',
                //       style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                //     ),
                //   ],
                // ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget loading() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        LoadingAnimationWidget.prograssiveDots(
            color: VariableAPK.primaryColor, size: 70),
        const Text("Sedang mencari data...")
      ],
    );
  }
}
