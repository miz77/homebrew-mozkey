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

## Nightly 版

本家 `koyasi777/mozkey` の最新コミットを追従する `mozkey@nightly` も提供しています。ソフトウェア本体には手を加えず、上流の公式手順でパッケージングした macOS 用 Universal PKG を当リポジトリの [GitHub Releases](https://github.com/miz77/homebrew-mozkey/releases) から配布します。

```sh
brew install miz77/mozkey/mozkey@nightly
```

安定版 `mozkey` と同じ場所にインストールされるため同時には導入できません。切り替える場合は先に既存の Cask を `brew uninstall` してからインストールしてください。更新手順は安定版と同様です。

```sh
brew update
brew upgrade mozkey@nightly
```

## tap の更新方法

本家が macOS 用 Universal PKG の新版を公開すると、GitHub Actions が `brew livecheck` で新版を見つけます。`brew bump-cask-pr` が PKG を取得し、`Casks/mozkey.rb` の `version` と `sha256` を更新してから、GitHub Actions が PR を作成します。メンテナーが差分を確認してマージすると、tap に反映されます。

Nightly 版（`Casks/mozkey@nightly.rb`）は、1 日 1 回の GitHub Actions が本家の最新コミットを確認し、未反映のコミットがあれば上流の公式手順で macOS 用 Universal PKG をパッケージングして当リポジトリの GitHub Releases に公開したうえで、`version` と `sha256` を自動更新します。過去の `nightly-*` リリースも削除せずすべて保持します。
