cask "mozkey@nightly" do
  version "20261227,a8b3c1b"
  sha256 "57a2e824f59af03e88d7d3d674f14b5561f8acdd8d5430b332134659ac7fb2f0"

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
