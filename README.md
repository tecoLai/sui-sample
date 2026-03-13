# hello_sui

Sui ブロックチェーン上で動作する **Move スマートコントラクト**の入門サンプルプロジェクトです。  
カウンターコントラクトを通じて、Sui Move の基本概念（オブジェクト・所有権・エントリー関数）を学ぶことができます。

---

## 📌 主な用途

- **Sui Move 開発の学習** — オブジェクト作成・転送・状態変更の基本パターンを習得する
- **ローカルネット（localnet）でのスマートコントラクト動作確認** — 本番環境に近い環境でコントラクトの挙動を検証する
- **DApp 開発のベーステンプレート** — NFT・DeFi・ゲームアイテム管理など、より複雑なコントラクトへの足がかりにする

---

## 📁 プロジェクト構成

```
hello_sui/
├── Move.toml              # パッケージ設定（名前・バージョン・依存関係）
├── Move.lock              # 依存関係のバージョンロックファイル（要コミット）
├── sources/               # コントラクト本体
│   ├── hello_sui.move     # デフォルトモジュール（空のテンプレート）
│   └── counter.move       # カウンターコントラクト（メインの学習サンプル）
├── tests/                 # ユニットテスト
│   ├── hello_sui_tests.move
│   └── counter_tests.move # カウンターのテストケース
└── build/                 # コンパイル後の成果物（バイトコードなど）
```

### 主なコントラクト：`counter.move`

| 関数 | 種別 | 説明 |
|------|------|------|
| `create(ctx)` | `entry` | 新しいカウンターオブジェクトを作成し、呼び出し元に転送する |
| `increment(counter)` | `entry` | カウンターの値を増加させる |
| `value(counter)` | `public` | カウンターの現在値を読み取る |

---

## 🚀 プロジェクトの起動方法

### 前提条件

- [Sui CLI](https://docs.sui.io/guides/developer/getting-started/sui-install) がインストール済みであること

```bash
# バージョン確認
sui --version
```

### 1. ローカルネットの起動

```bash
# Sui のローカルネットを起動する
sui start
```

別ターミナルで以下の手順を実行します。

### 2. コンパイル

```bash
sui move build
```

### 3. テストの実行

```bash
sui move test
```

> ⚠️ **注意**：現在 `counter.move` の `increment` 関数は `+2` の実装になっていますが、テストは `+1` を期待しています。テストが失敗する場合は、練習として修正してみてください。

### 4. ローカルネットへのデプロイ

```bash
sui client publish --gas-budget 100000000
```

デプロイ後、ターミナルに表示される **Package ID** を控えておいてください。

---

## 🎮 デプロイ後にできること

デプロイが完了すると、Sui CLI を使って以下の操作が行えます。

### カウンターの作成

```bash
sui client call \
  --package <PACKAGE_ID> \
  --module counter \
  --function create \
  --gas-budget 10000000
```

### カウンターの値を増加

```bash
sui client call \
  --package <PACKAGE_ID> \
  --module counter \
  --function increment \
  --args <COUNTER_OBJECT_ID> \
  --gas-budget 10000000
```

### オブジェクトの状態確認

```bash
# 自分が所有するオブジェクト一覧を確認
sui client objects

# 特定のオブジェクトの詳細を確認
sui client object <COUNTER_OBJECT_ID>
```

---

## 📚 参考リンク

- [Sui 公式ドキュメント](https://docs.sui.io/)
- [Move 言語リファレンス](https://move-language.github.io/move/)
- [Sui Move の始め方](https://docs.sui.io/guides/developer/first-app)
