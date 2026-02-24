import 'package:flutter/material.dart';
import 'log_in.dart';

void main() {
  runApp(const ZenithSatisApp());
}

class ZenithSatisApp extends StatelessWidget {
  const ZenithSatisApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Zenith Satış',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Junge',
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2D3142)),
        useMaterial3: true,
      ),
      home: const LogInPage(),
    );
  }
}
