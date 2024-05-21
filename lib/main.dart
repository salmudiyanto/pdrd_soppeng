import 'package:flutter/material.dart';
import 'package:pdrd_soppeng/page/hint.dart';
import 'package:pdrd_soppeng/page/splash.dart';
import 'package:pdrd_soppeng/page/utama.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/hint': (context) => const HintScreen(),
        '/utama': (context) => const HalamanUtama(),
      },
    );
  }
}
