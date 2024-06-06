import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:motion_toast/motion_toast.dart';
import 'package:motion_toast/resources/arrays.dart';
import 'package:pdrd_soppeng/const.dart';
import 'package:flutter_custom_carousel_slider/flutter_custom_carousel_slider.dart';
import 'package:pdrd_soppeng/model/get_banner.dart';
import 'package:pdrd_soppeng/page/informasi_sppt.dart';
import 'package:pdrd_soppeng/page/pelaporan.dart';
import 'package:pdrd_soppeng/page/pembayaran_pbb.dart';
import 'package:pdrd_soppeng/page/pengaduan.dart';
import 'package:pdrd_soppeng/page/persyaratan_list.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class HalamanUtama extends StatefulWidget {
  static const String routeName = '/utama';

  const HalamanUtama({super.key});

  @override
  State<HalamanUtama> createState() => HalamanUtamaState();
}

class HalamanUtamaState extends State<HalamanUtama> {
  String currentVersion = "5.0.0";
  bool load = true, tampilDetail = true;
  String pesan = "";
  List dataBanner = [];
  late String nopbaru;
  List<CarouselItem> itemList = [];

  int compareVersions(String v1, String v2) {
    List<int> v1Parts = v1.split('.').map(int.parse).toList();
    List<int> v2Parts = v2.split('.').map(int.parse).toList();

    for (int i = 0; i < v1Parts.length; i++) {
      if (i >= v2Parts.length) return 1;
      if (v1Parts[i] < v2Parts[i]) return -1;
      if (v1Parts[i] > v2Parts[i]) return 1;
    }

    if (v2Parts.length > v1Parts.length) return -1;

    return 0;
  }

  Future<void> checkForUpdates() async {
    try {
      final response = await http.get(Uri.parse(
          'https://pendapatansoppeng.online/pdrd_admin/public/versiapk'));

      if (response.statusCode == 200) {
        Map<String, dynamic> data = json.decode(response.body);
        String latestVersion = data['latest_version'];

        if (compareVersions(latestVersion, currentVersion) > 0) {
          String packageName = "com.pendapatansoppengonline.pdrd_kab_soppeng";
          String url =
              "https://play.google.com/store/apps/details?id=$packageName";
          launch(url);
        } else {}
      } else {
        print("Gagal mendapatkan informasi pembaruan");
      }
    } catch (e) {
      print(e.toString());
    }
  }

  Future _caridata() async {
    http.Response hasil = await http.get(
        Uri.parse("${VariableAPK.url2}jsonBanner"),
        headers: {"Accept": "application/json"});
    if (hasil.statusCode == 200) {
      final data = getBannerFromJson(hasil.body);
      print(data);
      if (data.status == true) {
        setState(() {
          dataBanner = data.data;
          print(dataBanner);
          for (int i = 0; i < dataBanner.length; i++) {
            itemList.add(CarouselItem(
              image: NetworkImage(
                  "${VariableAPK.url2}filebanner/${dataBanner[i].namafile}"),
              onImageTap: (i) {},
            ));
          }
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

  final Uri _url = Uri.parse('https://pendapatansoppeng.online/qris/public/');
  Future<void> _launchUrl() async {
    if (!await launchUrl(_url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $_url');
    }
  }

  List<String> imageUrls = [
    'http://10.153.14.159/pdrd-admin/public/filebanner/26052023020620.jpg',
    'http://10.153.14.159/pdrd-admin/public/filebanner/26052023020620.jpg',
  ];

  // List<CarouselItem> itemList = [
  //   CarouselItem(
  //     image: const NetworkImage(
  //         'http://10.153.14.159/pdrd-admin/public/filebanner/26052023020620.jpg'),
  //     onImageTap: (i) {},
  //   ),
  //   CarouselItem(
  //     image: const NetworkImage(
  //         'http://10.153.14.159/pdrd-admin/public/filebanner/26052023020620.jpg'),
  //     onImageTap: (i) {},
  //   ),
  // ];

  @override
  void initState() {
    checkForUpdates();
    _caridata();
    // TODO: implement initState
    super.initState();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: VariableAPK.backgroundColor,
      body: load
          ? loading()
          : Container(
              width: double.infinity,
              height: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                    image: AssetImage("assets/bgbg.png"), fit: BoxFit.fill),
              ),
              child: SafeArea(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Center(
                      child: Column(
                    children: [
                      // const Gap(10),
                      Container(
                        height: size.height * .01,
                        width: size.width,
                        decoration: const BoxDecoration(
                            image: DecorationImage(
                                image: AssetImage('assets/batas.jpeg'),
                                fit: BoxFit.fill)),
                      ),
                      Column(
                        children: [
                          CustomCarouselSlider(
                            items: itemList,
                            height: size.height * .25,
                            subHeight: 0,
                            width: size.width,
                            autoplay: true,
                          ),
                        ],
                      ),

                      Container(
                        height: size.height * .01,
                        width: size.width,
                        decoration: const BoxDecoration(
                            image: DecorationImage(
                                image: AssetImage('assets/batas.jpeg'),
                                fit: BoxFit.fill)),
                      ),
                      const Gap(20),
                      Container(
                        width: size.width * .95,
                        height: size.height * .6,
                        // color: Colors.amber,
                        child: SingleChildScrollView(
                          scrollDirection: Axis.vertical,
                          child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                _menuBaris(
                                  size: size,
                                  gambar1: 'assets/persyaratan.png',
                                  gambar2: 'assets/pengaduan.png',
                                  judul1: 'PERSYARATAN PBB',
                                  judul2: 'PENGADUAN PAJAK',
                                  besar1: 10,
                                  besar2: 10,
                                  onIconTapped1: () {
                                    Navigator.of(context).push(
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                const persyaratanList()));
                                  },
                                  onIconTapped2: () {
                                    Navigator.of(context).push(
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                const PengaduanScreen()));
                                  },
                                ),
                                const Gap(15),
                                _menuBaris(
                                  size: size,
                                  gambar1: 'assets/informasi.png',
                                  gambar2: 'assets/pembayaran.png',
                                  judul1: 'INFORMASI SPPT',
                                  judul2: 'CEK BAYAR PBB',
                                  besar1: 10,
                                  besar2: 10,
                                  onIconTapped1: () {
                                    Navigator.of(context).push(
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                const InformasiSppt()));
                                  },
                                  onIconTapped2: () {
                                    Navigator.of(context).push(
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                const PembayaranPBB()));
                                  },
                                ),
                                const Gap(15),
                                _menuBaris(
                                  size: size,
                                  gambar1: 'assets/pelaporan.png',
                                  gambar2: 'assets/website.png',
                                  judul1: 'PELAPORAN',
                                  judul2: 'QRIS DINAMIS',
                                  besar1: 10,
                                  besar2: 10,
                                  onIconTapped1: () {
                                    Navigator.of(context).push(
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                const PelaporanScreen()));
                                  },
                                  onIconTapped2: () {
                                    _launchUrl();
                                  },
                                ),
                              ]),
                        ),
                      )
                    ],
                  )),
                ),
              ),
            ),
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

class _menuBaris extends StatelessWidget {
  final String gambar1;
  final String judul1;
  final String gambar2;
  final String judul2;
  final double besar1;
  final double besar2;
  final GestureTapCallback? onIconTapped1;
  final GestureTapCallback? onIconTapped2;
  const _menuBaris({
    Key? key,
    required this.size,
    required this.gambar1,
    required this.judul1,
    required this.gambar2,
    required this.judul2,
    required this.besar2,
    required this.besar1,
    this.onIconTapped1,
    this.onIconTapped2,
  }) : super(key: key);

  final Size size;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Column(
          children: [
            InkWell(
              onTap: onIconTapped1,
              child: Container(
                width: size.width * .27,
                height: size.height * .13,
                decoration: BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage(gambar1),
                        fit: BoxFit.fill,
                        alignment: Alignment.center)),
              ),
            ),
            Gap(10),
            Text(
              judul1,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: besar1,
                  fontFamily: 'Roboto',
                  fontWeight: FontWeight.w700),
            ),
          ],
        ),
        InkWell(
          onTap: onIconTapped2,
          child: Container(
            child: Column(
              children: [
                Container(
                  width: size.width * .27,
                  height: size.height * .13,
                  decoration: BoxDecoration(
                      image: DecorationImage(
                          image: AssetImage(gambar2),
                          fit: BoxFit.fill,
                          alignment: Alignment.topCenter)),
                ),
                Gap(10),
                Text(
                  judul2,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: besar2,
                      fontFamily: 'Roboto',
                      fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
