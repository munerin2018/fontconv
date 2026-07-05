## 完了

* Flutter（Web）プロジェクトの初期化（パッケージ名 `fontconv`）
* 変換ロジック（全角/半角・太字・斜体・太字斜体・丸文字・上下逆さ・大小文字：純粋ロジック）
* 画面（入力欄・スタイル一覧の即時変換・各行コピー・クリア）
* `flutter analyze` クリア / テスト合格（widget＋ロジック）/ Webビルド成功

## 作業中

* 動作確認・調整（スタイルの追加など）

## 未着手

### Phase 4: ブラッシュアップ
* [ ] スタイル追加（四角文字・筆記体・等幅・打ち消し線 など）
* [ ] カタカナ⇄ひらがな変換
* [ ] 変換結果のお気に入り保存
* [ ] Web版としての最適化

## メモ
* 起動: `run.bat` をダブルクリック（または `flutter run -d chrome`）
* 主要コード:
  * `lib/main.dart` … 入口・テーマ
  * `lib/tool/converters.dart` … 変換ロジック（純粋ロジック）
  * `lib/tool/converter_screen.dart` … 画面（入力・一覧・コピー）
* テスト:
  * `test/widget_test.dart` … 画面表示・変換結果
  * `test/converters_test.dart` … 各変換ロジック
