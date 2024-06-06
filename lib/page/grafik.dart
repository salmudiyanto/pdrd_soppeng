import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:pdrd_soppeng/const.dart';
import 'package:pdrd_soppeng/widget/custom_appbar.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:http/http.dart' as http;

class GrafikScreen extends StatefulWidget {
  const GrafikScreen({Key? key}) : super(key: key);

  @override
  State<GrafikScreen> createState() => _GrafikScreenState();
}

class _ChartData {
  _ChartData(this.x, this.y);

  final String x;
  final double y;
}

class _GrafikScreenState extends State<GrafikScreen> {
  final String currentYear = DateFormat('yyyy').format(DateTime.now());
  List<_ChartData> dataJson = [];
  List dataTemp = [];
  late TooltipBehavior _tooltip;
  bool load = true, tampilDetail = false;
  double maximumData = 0;
  String pesan = "";

  _caridata() async {
    final response = await http.get(Uri.parse("${VariableAPK.url2}jsonGrafik"),
        headers: {"Accept": "application/json"});
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      pesan = data['message'];
      if (data['status'] == true) {
        setState(() {
          maximumData = data['max'].toDouble();
          dataTemp = data['data'];
          for (int i = 0; i < dataTemp.length; i++) {
            int _tempI = i + 1;
            dataJson.add(
                _ChartData(_tempI.toString(), dataTemp[i].toDouble() / 100));
          }

          load = false;
          print(dataTemp);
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
    _caridata();
    // dataJson = [
    //   _ChartData('1', 12),
    //   _ChartData('2', 12),
    //   _ChartData('3', 12),
    //   _ChartData('4', 12),
    //   _ChartData('5', 12),
    //   _ChartData('6', 12),
    //   _ChartData('7', 12),
    //   _ChartData('8', 12),
    // ];
    _tooltip = TooltipBehavior(enable: true);
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return SafeArea(
      child: Scaffold(
        appBar: CustomAppBar(
          height: size.height * .1,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(5.0),
                child: Container(
                  child: Column(
                    children: [
                      Text(
                        "Grafik Target dan Realisasi Ketetapan PBB Kabupaten Soppeng Tahun $currentYear",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        backgroundColor: VariableAPK.backgroundColor,
        body: load
            ? loading()
            : Row(
                children: [
                  Container(
                    width: size.width * .2,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 10,
                                height: 10,
                                color: Colors.red,
                              ),
                              Text(
                                "Mario Riwawo (1)",
                                style: TextStyle(fontSize: 14),
                              )
                            ],
                          ),
                          Gap(10),
                          Row(
                            children: [
                              Container(
                                width: 10,
                                height: 10,
                                color: Colors.orange,
                              ),
                              Text(
                                "Lili Riaja (2)",
                                style: TextStyle(fontSize: 14),
                              )
                            ],
                          ),
                          Gap(10),
                          Row(
                            children: [
                              Container(
                                width: 10,
                                height: 10,
                                color: Colors.yellow,
                              ),
                              Text(
                                "Ganra (3)",
                                style: TextStyle(fontSize: 14),
                              )
                            ],
                          ),
                          Gap(10),
                          Row(
                            children: [
                              Container(
                                width: 10,
                                height: 10,
                                color: Colors.green,
                              ),
                              Text(
                                "Lili Rilau (4)",
                                style: TextStyle(fontSize: 14),
                              )
                            ],
                          ),
                          Gap(10),
                          Row(
                            children: [
                              Container(
                                width: 10,
                                height: 10,
                                color: Colors.lightBlue,
                              ),
                              Text(
                                "Lalabata (5)",
                                style: TextStyle(fontSize: 14),
                              )
                            ],
                          ),
                          Gap(10),
                          Row(
                            children: [
                              Container(
                                width: 10,
                                height: 10,
                                color: Colors.indigo,
                              ),
                              Text(
                                "Mario Riawa (6)",
                                style: TextStyle(fontSize: 14),
                              )
                            ],
                          ),
                          Gap(10),
                          Row(
                            children: [
                              Container(
                                width: 10,
                                height: 10,
                                color: Colors.purple,
                              ),
                              Text(
                                "Donri Donri (7)",
                                style: TextStyle(fontSize: 14),
                              )
                            ],
                          ),
                          Gap(10),
                          Row(
                            children: [
                              Container(
                                width: 10,
                                height: 10,
                                color: Colors.pinkAccent,
                              ),
                              Text(
                                "Citta (8)",
                                style: TextStyle(fontSize: 14),
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                  Container(
                      width: size.width * .8,
                      color: Colors.white70,
                      child:
                          //Initialize the chart widget
                          SfCartesianChart(
                        primaryXAxis: CategoryAxis(),
                        primaryYAxis: NumericAxis(
                            numberFormat: NumberFormat.percentPattern(),
                            minimum: 0,
                            maximum: 1,
                            interval: 0.1),
                        tooltipBehavior: _tooltip,
                        series: <ChartSeries<_ChartData, String>>[
                          ColumnSeries<_ChartData, String>(
                            dataSource: dataJson,
                            xValueMapper: (_ChartData dataJson, _) =>
                                dataJson.x,
                            yValueMapper: (_ChartData dataJson, _) =>
                                dataJson.y,
                            name: 'Persen',
                            dataLabelSettings: DataLabelSettings(
                                isVisible: true,
                                labelAlignment: ChartDataLabelAlignment.top),
                            pointColorMapper: (_, index) {
                              print(_);
                              print(index);
                              switch (index) {
                                case 0:
                                  return Colors.red;
                                case 1:
                                  return Colors.orange;
                                case 2:
                                  return Colors.yellow;
                                case 3:
                                  return Colors.green;
                                case 4:
                                  return Colors.lightBlue;
                                case 5:
                                  return Colors.indigo;
                                case 6:
                                  return Colors.purple;
                                case 7:
                                  return Colors.pinkAccent;
                                default:
                                  return Colors.white38;
                              }
                            },
                          ),
                        ],
                      ))
                ],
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
