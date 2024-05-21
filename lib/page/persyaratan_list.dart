import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:pdrd_soppeng/const.dart';
import 'package:pdrd_soppeng/viewmodel/vm_persyaratan.dart';
import 'package:toggle_list/toggle_list.dart';
import 'package:url_launcher/url_launcher.dart';

class persyaratanList extends StatefulWidget {
  const persyaratanList({super.key});

  @override
  State<persyaratanList> createState() => _persyaratanListState();
}

class _persyaratanListState extends State<persyaratanList> {
  bool load = true;
  List persyaratanJson = [];

  Future<void> _launchUrl(String dokumen) async {
    final Uri url = Uri.parse("${VariableAPK.url2}fileformulir/$dokumen");
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  void loadPersyaratan() async {
    PersyaratanVM().getPersyaratran().then((value) {
      setState(() {
        persyaratanJson = value.data;
        print(value.message);
        load = false;
      });
    });
  }

  @override
  void initState() {
    // load = false;
    loadPersyaratan();
    // TODO: implement initState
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
                      image: AssetImage('assets/bannerpbb.png'),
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
                  const Text(
                    "Jenis dan Persyaratan PBB",
                    style: TextStyle(
                        fontSize: 24,
                        fontFamily: 'Roboto',
                        fontWeight: FontWeight.w300),
                  ),
                  load
                      ? const Center(
                          child: CircularProgressIndicator(
                            color: Colors.amber,
                          ),
                        )
                      : Container(
                          width: size.width,
                          height: size.height * .6,
                          child: SizedBox(
                            height: 400,
                            child: ToggleList(
                              divider: const SizedBox(height: 10),
                              toggleAnimationDuration:
                                  const Duration(milliseconds: 400),
                              scrollPosition: AutoScrollPosition.begin,
                              trailing: const Padding(
                                padding: EdgeInsets.all(10),
                                child: Icon(Icons.expand_more),
                              ),
                              children: List.generate(
                                persyaratanJson.length,
                                (index) => ToggleListItem(
                                  leading: Padding(
                                    padding: EdgeInsets.all(10),
                                    child: Text(
                                      '${index + 1}. ',
                                      style: const TextStyle(
                                          fontSize: 17,
                                          fontFamily: 'Roboto',
                                          fontWeight: FontWeight.w600),
                                    ),
                                  ),
                                  title: Padding(
                                    padding: const EdgeInsets.all(10),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text('${persyaratanJson[index].jenis}',
                                            style: const TextStyle(
                                                fontSize: 17,
                                                fontFamily: 'Roboto',
                                                fontWeight: FontWeight.w600))
                                      ],
                                    ),
                                  ),
                                  content: Container(
                                    margin: const EdgeInsets.only(bottom: 10),
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      borderRadius: const BorderRadius.vertical(
                                        bottom: Radius.circular(20),
                                      ),
                                      color: VariableAPK.secondaryColor,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        // persyaratanJson[index].detail
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 15),
                                          child: ListView.builder(
                                            shrinkWrap: true,
                                            itemCount:
                                                persyaratanJson[index].detail ==
                                                        null
                                                    ? 0
                                                    : persyaratanJson[index]
                                                        .detail
                                                        .length,
                                            itemBuilder: (BuildContext context,
                                                int urut) {
                                              return Text(
                                                "${urut + 1}. ${persyaratanJson[index].detail[urut]}",
                                                style: const TextStyle(
                                                    fontFamily: "roboto",
                                                    fontSize: 16,
                                                    color: Colors.white),
                                              );
                                            },
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 8,
                                        ),
                                        const Divider(
                                          color: Colors.white,
                                          height: 2,
                                          thickness: 2,
                                        ),
                                        ButtonBar(
                                          alignment:
                                              MainAxisAlignment.spaceAround,
                                          buttonHeight: 32.0,
                                          buttonMinWidth: 90.0,
                                          children: [
                                            TextButton(
                                              onPressed: () {
                                                _launchUrl(
                                                    "${persyaratanJson[index].formulir}");
                                              },
                                              child: Column(
                                                children: const [
                                                  Icon(Icons.download,
                                                      color: Colors.white),
                                                  Padding(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            vertical: 2.0),
                                                  ),
                                                  Text(
                                                    'Download Formulir',
                                                    style: TextStyle(
                                                        color: Colors.white),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                  headerDecoration: const BoxDecoration(
                                    color: Colors.white,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)),
                                  ),
                                  expandedHeaderDecoration: BoxDecoration(
                                    color: VariableAPK.primaryColor,
                                    borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(20),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        )
                ],
              ),
            )
          ]),
        ),
      ),
    );
  }
}
