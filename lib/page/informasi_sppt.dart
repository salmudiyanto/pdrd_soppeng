import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:pdrd_soppeng/const.dart';
import 'package:pdrd_soppeng/page/hasil_sppt.dart';
import 'package:pdrd_soppeng/widget/custom_button.dart';

class InformasiSppt extends StatefulWidget {
  const InformasiSppt({super.key});

  @override
  State<InformasiSppt> createState() => _InformasiSpptState();
}

class _InformasiSpptState extends State<InformasiSppt> {
  final TextEditingController _nopControl = new TextEditingController();
  final TextEditingController _tahunControl = new TextEditingController();
  final _formSPPT = GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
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
                          height: 200,
                          // decoration: BoxDecoration(
                          //     border: Border.all(color: VariableAPK.thirdColor),
                          //     borderRadius:
                          //         BorderRadius.all(Radius.circular(10))),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 8, horizontal: 10),
                            child: Form(
                              key: _formSPPT,
                              child: Column(children: [
                                TextFormField(
                                  maxLength: 18,
                                  keyboardType: TextInputType.number,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Mohon isi NOP anda';
                                    }
                                    if (value.length != 18) {
                                      return 'NOP Minimal 18 digit';
                                    }
                                    return null;
                                  },
                                  controller: _nopControl,
                                  decoration: const InputDecoration(
                                      labelText: "NOP",
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(8),
                                        ),
                                      ),
                                      hintText: "Contoh: 731204000400300250"),
                                ),
                                const Gap(10),
                                TextFormField(
                                  maxLength: 4,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Mohon isi tahun pajak';
                                    }
                                    if (value.length != 4) {
                                      return "Mohon masukkan tahun dengan benar";
                                    }
                                    return null;
                                  },
                                  controller: _tahunControl,
                                  keyboardType: TextInputType.number,
                                  decoration: const InputDecoration(
                                      labelText: "Tahun",
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(8),
                                        ),
                                      ),
                                      hintText: "Masukan tahun pajak"),
                                ),
                                const Gap(10),
                              ]),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: CustomButton(
                          onPressed: () {
                            if (_formSPPT.currentState!.validate()) {
                              // If the form is valid, display a snackbar. In the real world,
                              // you'd often call a server or save the information in a database.
                              // ScaffoldMessenger.of(context).showSnackBar(
                              //   const SnackBar(
                              //       content: Text('Mencari Data...')),
                              // );
                              Navigator.of(context).push(MaterialPageRoute(
                                  builder: (context) => HasilSPPT(
                                        nop: _nopControl.text,
                                        tahun: _tahunControl.text,
                                      )));
                            }
                          },
                          title: "Cari Data",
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
