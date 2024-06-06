import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:motion_toast/motion_toast.dart';
import 'package:motion_toast/resources/arrays.dart';
import 'package:pdrd_soppeng/const.dart';
import 'package:pdrd_soppeng/widget/custom_button.dart';
import 'package:http/http.dart' as http;

class PengaduanScreen extends StatefulWidget {
  const PengaduanScreen({super.key});

  @override
  State<PengaduanScreen> createState() => _PengaduanScreenState();
}

class _PengaduanScreenState extends State<PengaduanScreen> {
  final TextEditingController _emailControl = new TextEditingController();
  final TextEditingController _subjekControl = new TextEditingController();
  final TextEditingController _keluhanControl = new TextEditingController();

  final _formAduan = GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  Future _kirimAduan() async {
    final response =
        await http.post(Uri.parse("${VariableAPK.url2}jsonAduan"), body: {
      "email": _emailControl.text,
      "subjek": _subjekControl.text,
      "keluhan": _keluhanControl.text
    });
    print("${VariableAPK.url2}jsonAduan");
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data['status'] == true) {
        // _pesanSukses("Sukses! Balasan akan dikirimkan ke email anda");
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Sukses mengirim...')),
        );
        Navigator.of(context).pop();
      } else {
        _pesan("Gagal mengirim aduan! Silahkan coba beberapa saat lagi.");
      }
    } else {
      _pesan("Gagal mengirim aduan! Periksa internet anda.");
    }
  }

  void _pesanSukses(String isi) {
    MotionToast.info(
      title: const Text(
        'Info',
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

  void _pesan(String isi) {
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

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: VariableAPK.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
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
                          image: AssetImage('assets/bannerpengaduan.png'),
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
                  margin: EdgeInsets.symmetric(vertical: 5, horizontal: 5),
                  // color: Colors.blueAccent,
                  width: size.width,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: Container(
                          alignment: Alignment.bottomCenter,
                          height: size.height * .42,
                          // decoration: BoxDecoration(
                          //     border: Border.all(color: VariableAPK.thirdColor),
                          //     borderRadius:
                          //         BorderRadius.all(Radius.circular(10))),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 8, horizontal: 10),
                            child: Form(
                              key: _formAduan,
                              child: Column(children: [
                                TextFormField(
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Mohon isi email anda';
                                    }
                                    return null;
                                  },
                                  controller: _emailControl,
                                  maxLength: 100,
                                  keyboardType: TextInputType.emailAddress,
                                  decoration: const InputDecoration(
                                      labelText: "Email",
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(8),
                                        ),
                                      ),
                                      hintText: "Masukkan Email Anda"),
                                ),
                                const Gap(10),
                                TextFormField(
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Mohon isi subjek aduan';
                                    }
                                    return null;
                                  },
                                  maxLength: 50,
                                  controller: _subjekControl,
                                  decoration: const InputDecoration(
                                      labelText: "Subjek",
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(8),
                                        ),
                                      ),
                                      hintText: "Masukkan Subjek Aduan Anda"),
                                ),
                                const Gap(10),
                                TextFormField(
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Masukkan isi keluhan anda';
                                    }
                                    return null;
                                  },
                                  controller: _keluhanControl,
                                  keyboardType: TextInputType.multiline,
                                  maxLength: 150,
                                  minLines: 3,
                                  maxLines: 5,
                                  decoration: const InputDecoration(
                                      labelText: "Keluhan / Aduan",
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(8),
                                        ),
                                      ),
                                      hintText:
                                          "Masukkan Keluhan / Aduan Anda"),
                                ),
                                const Gap(10),
                              ]),
                            ),
                          ),
                        ),
                      ),
                      const Gap(10),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: CustomButton(
                          onPressed: () {
                            if (_formAduan.currentState!.validate()) {
                              // If the form is valid, display a snackbar. In the real world,
                              // you'd often call a server or save the information in a database.
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Mengirim Aduan')),
                              );
                              _kirimAduan();
                            }
                          },
                          title: "Kirim Aduan",
                          height: size.height * .05,
                          width: size.width,
                        ),
                      )
                    ],
                  ),
                )
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
