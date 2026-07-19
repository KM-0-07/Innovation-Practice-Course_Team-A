# Ato-Tuku(あとつく)

AI を活用した料理支援アプリ(Flutter / iOS・Android・Web)。

- **献立プランナー**: 条件(ジャンル・予算・新作重視など)を選ぶと Gemini が1週間分の献立を提案
- **レシピ画像生成**: レシピ文章から完成イメージを生成(Nano Banana 2)
- **食材在庫**: 在庫と賞味期限を管理(Firestore / 未設定時はローカルモード)

## セットアップ

```bash
# 1. 依存関係の取得
flutter pub get

# 2. APIキーの設定(.env は gitignore 済み)
#    Windows: copy .env.example .env
cp .env.example .env
#    → .env の GEMINI_API_KEY に Google AI Studio のキーを設定
#      https://aistudio.google.com/apikey

# 3. コード生成(riverpod / freezed / json)
dart run build_runner build --delete-conflicting-outputs

# 4. 起動(Web の例)
flutter run -d chrome
```

`.env` や API キーが未設定でもアプリは起動します(該当機能に案内が表示されます)。

## Firebase 接続(任意・後日)

Firestore による在庫の永続化を有効にする場合:

```bash
firebase login
dart pub global activate flutterfire_cli
flutterfire configure   # Firebaseプロジェクトを選択/作成
```

その後 `lib/core/firebase/firebase_bootstrap.dart` の TODO コメントに従い
`DefaultFirebaseOptions` の読み込みを有効化してください。
生成される `lib/firebase_options.dart` は gitignore 済みです。

## 開発ルール

- ブランチ: `main`(安定)← `dev`(開発)← `feat/<機能名>`(機能実装)
- コード生成の変更後は `dart run build_runner build --delete-conflicting-outputs`
- 検証: `flutter analyze` / `flutter test`
