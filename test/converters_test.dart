// 変換ロジック（converters.dart）の自動テストです。

import 'package:flutter_test/flutter_test.dart';

import 'package:fontconv/tool/converters.dart';

void main() {
  group('全角・半角', () {
    test('半角→全角', () {
      expect(toFullWidth('A1 b'), 'Ａ１　ｂ'); // スペースも全角に
    });
    test('全角→半角', () {
      expect(toHalfWidth('Ａ１　ｂ'), 'A1 b');
    });
    test('全角と半角は往復で戻る', () {
      const s = 'Hello, World! 2026';
      expect(toHalfWidth(toFullWidth(s)), s);
    });
  });

  group('装飾フォント', () {
    test('太字（コードポイントで確認）', () {
      // 'A' → U+1D400, 'a' → U+1D41A, '0' → U+1D7CE
      expect(toBold('Aa0'),
          String.fromCharCode(0x1D400) +
              String.fromCharCode(0x1D41A) +
              String.fromCharCode(0x1D7CE));
    });
    test('丸文字', () {
      expect(toCircled('Aa1'),
          String.fromCharCode(0x24B6) +
              String.fromCharCode(0x24D0) +
              String.fromCharCode(0x2460));
    });
    test('対象外の文字（ひらがな）はそのまま', () {
      expect(toBold('あ'), 'あ');
    });
  });

  group('その他', () {
    test('大文字・小文字', () {
      expect(toUpper('abcDE'), 'ABCDE');
      expect(toLower('abcDE'), 'abcde');
    });
    test('上下逆さ（並びも反転）', () {
      // a→ɐ, b→q, c→ɔ を逆順に並べる
      expect(toUpsideDown('abc'), 'ɔqɐ');
    });
  });
}
