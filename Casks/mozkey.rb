cask "mozkey" do
  version "1.3.0"
  sha256 "56794c6b9af07f97fcd2d3723dd70fb87fb9c4d609ebb17bddccd17fb139aae4"

  url "https://github.com/koyasi777/mozkey/releases/download/v#{version}/Mozkey_v#{version}_macos_universal.pkg"
  name "Mozkey"
  desc "Japanese IME with daily dictionary and local Zenz correction (unofficial tap)"
  homepage "https://github.com/koyasi777/mozkey"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  pkg "Mozkey_v#{version}_macos_universal.pkg"

  uninstall pkgutil: "^org\\.mozc\\.pkg\\.JapaneseInput$"

  caveats <<~EOS
    インストール後はログアウトして再ログインし、システム設定の「キーボード」→
    「テキスト入力」で「ひらがな（Mozkey）」を選択してください。
  EOS
end
