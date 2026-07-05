// 画面が表示され、変換結果が出ることを確認する簡単なテストです。

import 'package:flutter_test/flutter_test.dart';

import 'package:fontconv/main.dart';

void main() {
  testWidgets('タイトルと変換スタイルが表示される', (WidgetTester tester) async {
    await tester.pumpWidget(const FontConvApp());
    await tester.pump();

    expect(find.text('フォント変換ツール'), findsOneWidget);
    expect(find.text('全角'), findsOneWidget);
    expect(find.text('太字'), findsOneWidget);
    // 初期入力 "Hello 123" の全角変換結果が表示される
    expect(find.text('Ｈｅｌｌｏ　１２３'), findsOneWidget);
  });
}
