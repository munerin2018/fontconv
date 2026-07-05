// =============================================================
// converter_screen.dart
// フォント変換ツールの画面です。
//   ・上の入力欄に文字を入れる
//   ・下に各スタイルの変換結果が一覧表示される（入力に合わせて即更新）
//   ・各行のコピーボタンでクリップボードへ
// 変換の中身は converters.dart に分けています。
// =============================================================

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'converters.dart';

class ConverterScreen extends StatefulWidget {
  const ConverterScreen({super.key});

  @override
  State<ConverterScreen> createState() => _ConverterScreenState();
}

class _ConverterScreenState extends State<ConverterScreen> {
  final TextEditingController _input =
      TextEditingController(text: 'Hello 123');

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  Future<void> _copy(String text) async {
    if (text.isEmpty) return;
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(
        content: Text('コピーしました'),
        duration: Duration(seconds: 1),
      ));
  }

  @override
  Widget build(BuildContext context) {
    final source = _input.text;

    return Scaffold(
      appBar: AppBar(
        title: const Text('フォント変換ツール'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          _buildInput(),
          const Divider(height: 1),
          Expanded(child: _buildResults(source)),
        ],
      ),
    );
  }

  // 入力欄（＋クリア）
  Widget _buildInput() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: TextField(
        controller: _input,
        maxLines: 3,
        minLines: 1,
        onChanged: (_) => setState(() {}), // 入力のたびに結果を更新
        decoration: InputDecoration(
          labelText: '変換したい文字を入力',
          border: const OutlineInputBorder(),
          suffixIcon: IconButton(
            tooltip: 'クリア',
            icon: const Icon(Icons.clear),
            onPressed: () => setState(() => _input.clear()),
          ),
        ),
      ),
    );
  }

  // 変換結果の一覧
  Widget _buildResults(String source) {
    return ListView.separated(
      itemCount: conversions.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (context, i) {
        final conv = conversions[i];
        final result = source.isEmpty ? '' : conv.convert(source);
        return ListTile(
          title: Text(conv.name,
              style: const TextStyle(fontSize: 12, color: Colors.purple)),
          subtitle: SelectableText(
            result.isEmpty ? '（ここに変換結果が出ます）' : result,
            style: TextStyle(
              fontSize: 20,
              color: result.isEmpty ? Colors.black38 : Colors.black87,
            ),
          ),
          trailing: IconButton(
            tooltip: 'コピー',
            icon: const Icon(Icons.copy, color: Colors.purple),
            onPressed: () => _copy(result),
          ),
        );
      },
    );
  }
}
