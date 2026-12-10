Mozkey 用の非公式 Homebrew tap です。macOS 用の Universal PKG を、Mozkey 本家（`koyasi777/mozkey`）のリリースから直接ダウンロードします。[本家のリリース](https://github.com/koyasi777/mozkey/releases)

Mozkey を開発してくださっている koyasi777 さんとコントリビューターの皆さんに感謝します。

```sh
brew install miz77/mozkey/mozkey
```

本家の PKG は既存の Mozc と同じ場所にインストールされます。インストールには管理者認証が必要です。インストール後は一度ログアウトして再ログインし、システム設定 > キーボード > テキスト入力で「ひらがな（Mozkey）」を選択してください。

## 更新



```sh
brew update
brew upgrade mozkey
```

## tap の更新方法

本家が macOS 用 Universal PKG の新版を公開すると、GitHub Actions が `brew livecheck` で新版を見つけます。`brew bump-cask-pr` が PKG を取得し、`Casks/mozkey.rb` の `version` と `sha256` を更新してから、GitHub Actions が PR を作成します。メンテナーが差分を確認してマージすると、tap に反映されます。
