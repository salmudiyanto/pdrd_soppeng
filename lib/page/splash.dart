import 'dart:convert';

import 'package:connectivity_wrapper/connectivity_wrapper.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:motion_toast/motion_toast.dart';
import 'package:motion_toast/resources/arrays.dart';
import 'package:pdrd_soppeng/const.dart';
import 'package:pdrd_soppeng/page/hint.dart';
import 'package:pdrd_soppeng/page/utama.dart';
import 'package:http/http.dart' as http;

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _cekkoneksi();
  }

  _cekkoneksi() async {
    if (await ConnectivityWrapper.instance.isConnected) {
      final response = await http.get(Uri.parse("${VariableAPK.url2}koneksi"),
          headers: {"Accept": "application/json"});
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['status'] == true) {
          await Future.delayed(const Duration(milliseconds: 1000), () {})
              .whenComplete(() => Navigator.pushReplacementNamed(
                  context, HintScreen.routeName));
        } else {
          _cekKoneksi('Kesalahan Database!');
        }
      } else {
        _cekKoneksi('Silahkan Cek Koneksi Anda!');
      }
    } else {
      _cekKoneksi('Silahkan Cek Koneksi Anda!');
    }
  }

  void _cekKoneksi(String isi) {
    MotionToast.error(
      title: const Text(
        'Internet Error',
        style: TextStyle(
          fontWeight: FontWeight.bold,
        ),
      ),
      description: Text(isi),
      position: MotionToastPosition.top,
      barrierColor: Colors.black.withOpacity(0.3),
      width: 300,
      height: 80,
      dismissable: true,
      toastDuration: Duration(milliseconds: 60000),
    ).show(context);
  }

  _pindah() async {
    await Future.delayed(const Duration(milliseconds: 2000), () {})
        .whenComplete(() =>
            Navigator.pushReplacementNamed(context, HalamanUtama.routeName));
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: VariableAPK.backgroundColor,
      body: Container(
        width: size.width,
        height: size.height,
        decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage('assets/bg.jpeg'), fit: BoxFit.cover),
        ),
        child: Center(
            child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Image.asset('assets/logo.png'),
            const Gap(10),
            const Text(
              "BPKPD",
              style: TextStyle(
                  fontFamily: 'Roboto',
                  fontSize: 14,
                  fontWeight: FontWeight.w700),
            ),
            const Gap(10),
            const Text(
              "Badan Pengelolaan Keuangan dan Pendapatan Daerah",
              style: TextStyle(fontFamily: 'Roboto', fontSize: 12),
            ),
            const Gap(10),
            loading(),
          ],
        )),
      ),
    );
  }

  Widget loading() {
    return LoadingAnimationWidget.prograssiveDots(
        color: VariableAPK.backgroundColor, size: 70);
  }
}
