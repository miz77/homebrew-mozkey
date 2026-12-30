cask "mozkey@nightly" do
  version "20261213,1e1e7e4"
  sha256 "5f7fdee92a6aa2a5f9c9ce18fb93a90c734e0e1a3d94ed9b37484dfa9762305d"

  url "https://github.com/miz77/homebrew-mozkey/releases/download/nightly-#{version.csv.first}-#{version.csv.second}/Mozkey_nightly_#{version.csv.first}_#{version.csv.second}_macos_universal.pkg"
  name "Mozkey Nightly"
  desc "Japanese IME with daily dictionary and local Zenz correction (unofficial tap)"
  homepage "https://github.com/koyasi777/mozkey"

  livecheck do
    skip "Updated automatically by GitHub Actions"
  end

  conflicts_with cask: "miz77/mozkey/mozkey"
  depends_on macos: :monterey

  pkg "Mozkey_nightly_#{version.csv.first}_#{version.csv.second}_macos_universal.pkg"

  uninstall pkgutil: "^org\\.mozc\\.pkg\\.JapaneseInput$"

  caveats <<~EOS
    インストール後はログアウトして再ログインし、システム設定の「キーボード」→
    「テキスト入力」で「ひらがな（Mozkey）」を選択してください。
  EOS
end
