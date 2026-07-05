// =============================================================
// main.dart
// アプリの入口です。テーマ（色）を決めて、変換ツール画面を表示します。
// =============================================================

import 'package:flutter/material.dart';

import 'tool/converter_screen.dart';

void main() {
  runApp(const FontConvApp());
}

class FontConvApp extends StatelessWidget {
  const FontConvApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'フォント変換ツール',
      debugShowCheckedModeBanner: false, // 右上のDEBUG帯を消す
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.purple),
      ),
      home: const ConverterScreen(),
    );
  }
}
