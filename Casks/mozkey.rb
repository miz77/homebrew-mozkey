cask "mozkey" do
  version "1.4.0"
  sha256 "5f7fdee92a6aa2a5f9c9ce18fb93a90c734e0e1a3d94ed9b37484dfa9762305d"

  url "https://github.com/koyasi777/mozkey/releases/download/v#{version}/Mozkey_v#{version}_macos_universal.pkg"
  name "Mozkey"
  desc "Japanese IME with daily dictionary and local Zenz correction (unofficial tap)"
  homepage "https://github.com/koyasi777/mozkey"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "miz77/mozkey/mozkey@nightly"
  depends_on macos: :monterey

  pkg "Mozkey_v#{version}_macos_universal.pkg"

  uninstall pkgutil: "^org\\.mozc\\.pkg\\.JapaneseInput$"

  caveats <<~EOS
    インストール後はログアウトして再ログインし、システム設定の「キーボード」→
    「テキスト入力」で「ひらがな（Mozkey）」を選択してください。
  EOS
end
