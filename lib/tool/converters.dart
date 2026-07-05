// =============================================================
// converters.dart
// テキスト変換の「中身」だけを集めたファイル（純粋ロジック）。
// 画面には触れないので、自動テストもしやすくなっています。
//
// 仕組み：各文字のコードポイント（runes）を見て、別の文字へ置き換えます。
// 英字 A-Z / a-z / 数字 0-9 を対象に、装飾フォントや全角へ変換します。
// =============================================================

// 変換の種類（名前＋変換関数）
class Conversion {
  final String name;
  final String Function(String) convert;
  const Conversion(this.name, this.convert);
}

// 画面に並べる変換一覧
const List<Conversion> conversions = [
  Conversion('全角', toFullWidth),
  Conversion('半角', toHalfWidth),
  Conversion('太字', toBold),
  Conversion('斜体', toItalic),
  Conversion('太字斜体', toBoldItalic),
  Conversion('丸文字', toCircled),
  Conversion('上下逆さ', toUpsideDown),
  Conversion('大文字', toUpper),
  Conversion('小文字', toLower),
];

// -------------------------------------------------------------
// 共通：1文字ずつ、mapper が返すコードポイントに置き換える。
// mapper が null を返した文字はそのまま残す。
// -------------------------------------------------------------
String _mapRunes(String input, int? Function(int cp) mapper) {
  final buf = StringBuffer();
  for (final cp in input.runes) {
    final mapped = mapper(cp);
    buf.writeCharCode(mapped ?? cp);
  }
  return buf.toString();
}

// コードポイントの範囲判定ヘルパー
bool _isUpper(int cp) => cp >= 0x41 && cp <= 0x5A; // A-Z
bool _isLower(int cp) => cp >= 0x61 && cp <= 0x7A; // a-z
bool _isDigit(int cp) => cp >= 0x30 && cp <= 0x39; // 0-9

// -------------------------------------------------------------
// 全角・半角
// -------------------------------------------------------------
String toFullWidth(String s) => _mapRunes(s, (cp) {
      if (cp == 0x20) return 0x3000; // スペース→全角スペース
      if (cp >= 0x21 && cp <= 0x7E) return cp + 0xFEE0; // 記号・英数字
      return null;
    });

String toHalfWidth(String s) => _mapRunes(s, (cp) {
      if (cp == 0x3000) return 0x20;
      if (cp >= 0xFF01 && cp <= 0xFF5E) return cp - 0xFEE0;
      return null;
    });

// -------------------------------------------------------------
// 装飾フォント（数学用英数字など）
// -------------------------------------------------------------
// 太字 𝐀𝐚𝟎
String toBold(String s) => _mapRunes(s, (cp) {
      if (_isUpper(cp)) return 0x1D400 + (cp - 0x41);
      if (_isLower(cp)) return 0x1D41A + (cp - 0x61);
      if (_isDigit(cp)) return 0x1D7CE + (cp - 0x30);
      return null;
    });

// 斜体 𝐴𝑎（数字は対応する文字が無いのでそのまま。h だけ特別: U+210E）
String toItalic(String s) => _mapRunes(s, (cp) {
      if (_isUpper(cp)) return 0x1D434 + (cp - 0x41);
      if (cp == 0x68) return 0x210E; // 小文字 h
      if (_isLower(cp)) return 0x1D44E + (cp - 0x61);
      return null;
    });

// 太字斜体 𝑨𝒂（数字はそのまま）
String toBoldItalic(String s) => _mapRunes(s, (cp) {
      if (_isUpper(cp)) return 0x1D468 + (cp - 0x41);
      if (_isLower(cp)) return 0x1D482 + (cp - 0x61);
      return null;
    });

// 丸文字 Ⓐⓐ①（0 は ⓪）
String toCircled(String s) => _mapRunes(s, (cp) {
      if (_isUpper(cp)) return 0x24B6 + (cp - 0x41);
      if (_isLower(cp)) return 0x24D0 + (cp - 0x61);
      if (cp == 0x30) return 0x24EA; // ⓪
      if (cp >= 0x31 && cp <= 0x39) return 0x2460 + (cp - 0x31); // ①〜⑨
      return null;
    });

// 大文字・小文字（Dart標準）
String toUpper(String s) => s.toUpperCase();
String toLower(String s) => s.toLowerCase();

// -------------------------------------------------------------
// 上下逆さ（文字を反転用の字に置き換え、並びも逆にする）
// -------------------------------------------------------------
const Map<String, String> _flipMap = {
  'a': 'ɐ', 'b': 'q', 'c': 'ɔ', 'd': 'p', 'e': 'ǝ', 'f': 'ɟ', 'g': 'ƃ',
  'h': 'ɥ', 'i': 'ᴉ', 'j': 'ɾ', 'k': 'ʞ', 'l': 'l', 'm': 'ɯ', 'n': 'u',
  'o': 'o', 'p': 'd', 'q': 'b', 'r': 'ɹ', 's': 's', 't': 'ʇ', 'u': 'n',
  'v': 'ʌ', 'w': 'ʍ', 'x': 'x', 'y': 'ʎ', 'z': 'z',
  '1': 'Ɩ', '2': 'ᄅ', '3': 'Ɛ', '4': 'ㄣ', '5': 'ϛ', '6': '9',
  '7': 'ㄥ', '8': '8', '9': '6', '0': '0',
  '.': '˙', ',': "'", '?': '¿', '!': '¡', '(': ')', ')': '(',
};

String toUpsideDown(String s) {
  final chars = s.toLowerCase().split('');
  final flipped = chars.map((ch) => _flipMap[ch] ?? ch).toList();
  return flipped.reversed.join();
}
