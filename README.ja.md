# cdev - Claude開発CLIツール

🚀 **Claude Codeのバイパス権限を使用した自律プロジェクトビルダー**

`cdev`は、Claude Codeの信頼実行モードを活用して完全なプロジェクトを自律的に構築する強力なコマンドラインツールです。作りたいものを説明するだけで、`cdev`が完全なプロジェクト構造を作成し、依存関係をインストールし、必要なすべてをセットアップします。

## ✨ 特徴

- 🤖 **自律プロジェクト構築** - プロジェクトを説明するだけで、完全な実装を取得
- 🔓 **信頼実行** - Claude Codeのバイパス権限を使用した完全自動化
- 📦 **マルチフレームワーク対応** - Next.js、React、Express、Pythonなど
- ⚡ **ゼロコンフィグレーション** - インストール後すぐに使用可能
- 🛡️ **内蔵安全機能** - 依存関係チェックと検証
- 📊 **プロジェクト分析** - プロジェクト構造と次のステップを表示

## 🚀 クイックスタート

### インストール

```bash
# 方法1: ワンラインインストール（推奨）
curl -sSL https://raw.githubusercontent.com/yourusername/cdev/main/install.sh | bash

# 方法2: 手動インストール
git clone https://github.com/yourusername/cdev.git
cd cdev
./cdev install
```

### 基本的な使用方法

```bash
# Next.jsアプリケーションを構築
cdev build "TypeScriptとTailwindを使ったNext.jsアプリ" ./my-app

# Express APIを作成
cdev build "ユーザー認証機能付きExpress.js REST API" ./api-server

# Reactダッシュボードを構築
cdev build "チャートとダークモード機能付きReactダッシュボード" ./dashboard

# Python Webアプリを作成
cdev build "データベースとユーザー管理機能付きFlaskアプリ" ./flask-app
```

## 📖 コマンド

### 主要コマンド

```bash
cdev build "<説明>" <ディレクトリ>      # 完全なプロジェクトを構築
cdev install                          # cdevをグローバルインストール
cdev doctor                           # インストールと依存関係をチェック
cdev version                          # バージョン情報を表示
cdev help                             # ヘルプを表示
```

### 使用例

```bash
# Webアプリケーション
cdev build "カート機能と決済機能付きECサイト" ./shop-app
cdev build "MarkdownサポートとCMS機能付きブログ" ./blog
cdev build "リアルタイムチャットアプリケーション" ./chat-app

# API & バックエンド
cdev build "認証機能付きGraphQL API" ./gql-api
cdev build "Docker設定付きマイクロサービス" ./microservice
cdev build "リアルタイム更新用WebSocketサーバー" ./ws-server

# ツール & ユーティリティ
cdev build "ファイル処理用CLIツール" ./file-tool
cdev build "自動テスト用GitHubアクション" ./gh-action
cdev build "生産性向上用VS Code拡張機能" ./vscode-ext
```

## 🏗️ サポートするプロジェクトタイプ

| タイプ | フレームワーク | 特徴 |
|--------|---------------|------|
| **フロントエンド** | Next.js, React, Vue | TypeScript, Tailwind, ルーティング |
| **バックエンド** | Express, Fastify, Nest | REST/GraphQL API, 認証 |
| **フルスタック** | Next.js, MERN, T3 | データベース, 認証機能 |
| **モバイル** | React Native, Expo | クロスプラットフォーム, ナビゲーション |
| **Python** | Flask, FastAPI, Django | Webアプリ, API, スクリプト |
| **静的サイト** | HTML/CSS/JS, Astro | ランディングページ, ドキュメント |

## ⚙️ 必要環境

- **Claude Code** (https://claude.ai/code) - AI駆動構築に必要
- **Bash 4.0+** - シェル環境
- **インターネット接続** - 依存関係のダウンロード用
- **Node.js** (オプション) - JavaScript/TypeScriptプロジェクト用
- **Python** (オプション) - Pythonプロジェクト用

## 📁 プロジェクト構造

インストール後、`cdev`は以下の構造を作成します：

```
~/.cdev/
├── bin/cdev              # メイン実行ファイル
├── config/
│   └── settings.conf     # 設定ファイル
├── logs/                 # 実行ログ
├── VERSION              # インストール済みバージョン
└── INSTALLED            # インストール日時
```

## 🔧 設定

`~/.cdev/config/settings.conf`を編集：

```bash
# cdev設定
CDEV_DEFAULT_TIMEOUT=300000     # デフォルトタイムアウト（5分）
CDEV_LOG_LEVEL=info             # ログレベル
CDEV_AUTO_INSTALL_DEPS=true     # 自動依存関係インストール
```

## 🛠️ 高度な使用方法

### カスタムタイムアウト

```bash
# より時間のかかる大規模プロジェクト用
cdev build "複雑なエンタープライズアプリケーション" ./big-app 600000  # 10分
```

### 環境変数

```bash
export CDEV_LOG_LEVEL=debug     # デバッグログを有効化
export CDEV_HOME=/custom/path   # カスタムインストールディレクトリ
```

### CI/CDとの統合

```bash
# CIパイプラインで使用
cdev doctor                     # インストールを確認
cdev build "$PROJECT_SPEC" ./build-output
```

## 🔍 トラブルシューティング

### よくある問題

**`claude`コマンドが見つからない:**
```bash
# 最初にClaude Codeをインストール
# 訪問: https://claude.ai/code
cdev doctor  # インストール状況をチェック
```

**権限エラー:**
```bash
chmod +x ~/.cdev/bin/cdev
source ~/.bashrc  # またはターミナルを再起動
```

**プロジェクトが正しく構築されない:**
```bash
# ログでエラーをチェック
ls ~/.cdev/logs/

# より具体的な説明で試行
cdev build "App RouterとTypeScriptを使ったNext.js 15アプリ" ./my-app
```

### ヘルスチェック

```bash
cdev doctor
```

以下のように表示されるはずです：
- ✅ Binary: Found（バイナリ: 見つかりました）
- ✅ PATH: Configured（パス: 設定済み）
- ✅ Claude Code: Available（Claude Code: 利用可能）
- ✅ jq: Available (optional)（jq: 利用可能（オプション））

## 🤝 貢献

コントリビューションを歓迎します！開始方法：

1. **リポジトリをフォーク**
2. **機能ブランチを作成**: `git checkout -b feature/amazing-feature`
3. **変更を加える**: 既存のコードスタイルに従って
4. **徹底的にテスト**: `./cdev doctor && ./cdev build "テストアプリ" /tmp/test`
5. **プルリクエストを提出**: 変更内容を明確に説明

### 開発環境のセットアップ

```bash
git clone https://github.com/yourusername/cdev.git
cd cdev
./cdev doctor  # 依存関係をチェック
./cdev build "テストプロジェクト" /tmp/test-build  # 機能をテスト
```

## 📝 ライセンス

MITライセンス - 詳細は[LICENSE](LICENSE)ファイルをご覧ください。

## 🌟 実例ギャラリー

### Next.js ECサイト

```bash
cdev build "Stripe決済、認証、管理ダッシュボード機能付きNext.js 15 ECサイト" ./store
```

**作成されるもの:**
- App Router完備のNext.jsアプリケーション
- Stripe決済統合
- ユーザー認証システム
- 商品管理用管理ダッシュボード
- TypeScriptとTailwind CSSセットアップ

### Express.js API

```bash
cdev build "JWT認証、MongoDB、レート制限、Swaggerドキュメント機能付きExpress API" ./api
```

**作成されるもの:**
- Express.jsによるRESTful API
- JWTベース認証
- MongooseによるMongoDB統合
- APIレート制限ミドルウェア
- Swaggerドキュメント設定
- 環境設定

### Reactダッシュボード

```bash
cdev build "チャート、テーブル、ダークモード、レスポンシブデザイン機能付きReact管理ダッシュボード" ./dashboard
```

**作成されるもの:**
- フック使用のモダンReactアプリケーション
- インタラクティブチャートとデータ可視化
- ソート/フィルター機能付きデータテーブル
- ダーク/ライトモード切り替え
- 完全レスポンシブデザイン
- コンポーネントライブラリセットアップ

## 🎯 ロードマップ

- [ ] **プラグインシステム** - カスタムビルダー用の拡張可能アーキテクチャ
- [ ] **テンプレート** - 一般的なユースケース用の事前構築プロジェクトテンプレート
- [ ] **多言語対応** - より多くのプログラミング言語のサポート
- [ ] **クラウドデプロイ** - 人気プラットフォームへの自動デプロイ
- [ ] **チーム協業** - 共有プロジェクト設定
- [ ] **パフォーマンス指標** - 構築時間と成功率の追跡

## 💡 ヒントとベストプラクティス

### 効果的な説明の書き方

**良い例:**
```bash
cdev build "MDX、シンタックスハイライト、SEO最適化機能付きNext.js 15ブログ" ./blog
```

**より良い例:**
```bash  
cdev build "App Router、MDXコンテンツ、Prism.jsシンタックスハイライト、next-seo SEO、Tailwindスタイリング、ダークモードサポート機能付きNext.js 15ブログ" ./blog
```

### プロジェクト構成

- 説明的なディレクトリ名を使用
- 必要に応じてフレームワークバージョンを指定
- 説明に主要機能を含める
- スタイリングの好み（Tailwind、styled-componentsなど）を言及

### パフォーマンス最適化

- 高速ビルドのためSSDストレージを使用
- ビルド中は不要なアプリケーションを終了
- 大規模プロジェクトでは`timeout`パラメータの使用を検討

---

**Claude Codeを使って❤️で構築**

*AIの力でアイデアをコードに変換！🚀*