import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:http/http.dart' as http;
import 'package:pdrd_soppeng/const.dart';
import 'package:pdrd_soppeng/widget/custom_button.dart';
import 'package:url_launcher/url_launcher.dart';

class HasilSPPT extends StatefulWidget {
  final String nop, tahun;
  const HasilSPPT({super.key, required this.nop, required this.tahun});

  @override
  State<HasilSPPT> createState() => _HasilSPPTState();
}

class _HasilSPPTState extends State<HasilSPPT> {
  Future<void> _launchUrl(String nopnya, String tahunnya) async {
    final Uri url = Uri.parse("${VariableAPK.url2}pdf/$nopnya/$tahunnya");
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  bool load = true, tampilDetail = true;
  String pesan = "";
  String nop = "",
      alamatop = "",
      namawp = "",
      alamatwp = "",
      tagihan = "",
      tempo = "";
  _caridata() async {
    final response = await http.get(
        Uri.parse("${VariableAPK.url2}jsonSPPT/${widget.nop}/${widget.tahun}"),
        headers: {"Accept": "application/json"});
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      pesan = data['message'];
      if (data['status'] == true) {
        setState(() {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(pesan)),
          );
          nop = data['data']['nop'];
          namawp = data['data']['nm_wp_sppt'];
          alamatwp = data['data']['jln_wp_sppt'];
          tagihan = data['data']['pbb_yg_harus_dibayar_sppt'];
          tempo = data['data']['tgl_jatuh_tempo_sppt'];
          alamatop = data['data']['alamat_op'];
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
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(pesan)),
        );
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
          width: size.width,
          height: size.height,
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
                        image: AssetImage('assets/bannerinformasi.png'),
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
                                  ? Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Text(
                                          'Data Tidak ada!',
                                          style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600),
                                        ),
                                        Text(
                                          "Data tidak dapat ditemukan, periksa apakah nop benar. Atau data untuk tahun ${widget.tahun} belum tersedia",
                                          style: const TextStyle(fontSize: 12),
                                        ),
                                      ],
                                    )
                                  : _SPPTDetail(size, nop, alamatop, namawp,
                                      alamatwp, widget.tahun, tagihan, tempo),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(5.0),
                      child: Container(
                        alignment: Alignment.topLeft,
                        decoration: BoxDecoration(
                            border: Border.all(color: VariableAPK.thirdColor),
                            borderRadius:
                                const BorderRadius.all(Radius.circular(10))),
                        child: Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 8, horizontal: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Perhatian!',
                                  style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600),
                                ),
                                const Text(
                                  "Lakukan pembayaran sebelum jatuh tempo pembayaran. Apabila pembayaran lewat dari jatuh tempo akan dikenakan denda 2% (Dua Persen) setiap bulannya sesuai dengan Peraturan Perundang-undangan yang berlaku.",
                                  style: TextStyle(fontSize: 12),
                                ),
                                const Gap(10),
                                tampilDetail
                                    ? Gap(10)
                                    : Center(
                                        child: Column(
                                          children: [
                                            CustomButton(
                                                onPressed: () {
                                                  _launchUrl(
                                                      widget.nop, widget.tahun);
                                                },
                                                width: 200,
                                                height: 40,
                                                title: "Download SPPT"),
                                            const Text(
                                              "File sppt yang telah di download akan tersimpan dalam (Penyimpanan Internal->Download)",
                                              style: TextStyle(fontSize: 12),
                                            ),
                                          ],
                                        ),
                                      ),
                              ],
                            )),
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

  Container _SPPTDetail(Size size, String nop, String alamatop, String namawp,
      String alamatwp, String tahun, String tagihan, String tempo) {
    return Container(
      height: size.height * .4,
      child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Row(
          children: [
            Expanded(
                child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Informasi Data SPPT Wajib Pajak",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                Card(
                  child: ListTile(
                    title: const Text(
                      "NOP :",
                      style:
                          TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: Text(nop),
                    ),
                  ),
                ),
                Card(
                  child: ListTile(
                    title: const Text(
                      "Alamat OP :",
                      style:
                          TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: Text(alamatop),
                    ),
                  ),
                ),
                Card(
                  child: ListTile(
                    title: const Text(
                      "Nama WP :",
                      style:
                          TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: Text(namawp),
                    ),
                  ),
                ),
                Card(
                  child: ListTile(
                    title: const Text(
                      "Alamat WP :",
                      style:
                          TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: Text(alamatwp),
                    ),
                  ),
                ),
                Card(
                  child: ListTile(
                    title: const Text(
                      "Tahun Pajak :",
                      style:
                          TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: Text(tahun),
                    ),
                  ),
                ),
                Card(
                  child: ListTile(
                    title: const Text(
                      "Tagihan Pajak :",
                      style:
                          TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: Text(tagihan),
                    ),
                  ),
                ),
                Card(
                  child: ListTile(
                    title: const Text(
                      "Tgl Jatuh Tempo :",
                      style:
                          TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: Text(tempo),
                    ),
                  ),
                )
              ],
            )),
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
