import 'package:flutter/material.dart';
import 'package:introduction_slider/introduction_slider.dart';
import 'package:pdrd_soppeng/const.dart';
import 'package:pdrd_soppeng/page/utama.dart';

class HintScreen extends StatefulWidget {
  static const String routeName = '/hint';
  const HintScreen({super.key});

  @override
  State<HintScreen> createState() => _HintScreenState();
}

class _HintScreenState extends State<HintScreen> {
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return SafeArea(
      child: IntroductionSlider(
        items: [
          IntroductionSliderItem(
            logo: Container(
              width: size.width * .8,
              height: size.height * .3,
              decoration: const BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage('assets/langkah1.png'),
                      fit: BoxFit.fill)),
            ),
            title: const Text(
                "\nAplikasi PDRD Kab. Soppeng ini adalah versi baru dari aplikasi yang sebelumnya dikenal aplikasi Paddare Kab. Soppeng"),
            backgroundColor: VariableAPK.hintColor,
          ),
          IntroductionSliderItem(
            logo: Container(
              width: size.width * .8,
              height: size.height * .3,
              decoration: const BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage('assets/langkah2.png'),
                      fit: BoxFit.fill)),
            ),
            title: const Text(
                "\nAplikasi PDRD ini dilengkapi fitur cek persyaratan PBB, pengaduan pajak, informasi SPPT, informasi pembayaran PBB, pelaporan dan Website."),
            backgroundColor: VariableAPK.hintColor,
          ),
          IntroductionSliderItem(
            logo: Container(
              width: size.width * .8,
              height: size.height * .3,
              decoration: const BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage('assets/langkah3.png'),
                      fit: BoxFit.fill)),
            ),
            title: const Text(
                "\nSebelum menggunakan aplikasi PDRD Kab. Soppeng ini ada baiknya terlebih dahulu mempersiapkan NOP yang ingin digunakan."),
            backgroundColor: VariableAPK.hintColor,
          ),
        ],
        done: Done(
          child: Icon(Icons.done),
          home: HalamanUtama(),
        ),
        next: Next(child: Icon(Icons.arrow_forward)),
        back: Back(child: Icon(Icons.arrow_back)),
        dotIndicator: DotIndicator(),
      ),
    );
  }
}
