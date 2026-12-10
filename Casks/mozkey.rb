cask "mozkey" do
  version "1.3.0"
  sha256 "56794c6b9af07f97fcd2d3723dd70fb87fb9c4d609ebb17bddccd17fb139aae4"

  url "https://github.com/koyasi777/mozkey/releases/download/v#{version}/Mozkey_v#{version}_macos_universal.pkg"
  name "Mozkey"
  desc "Japanese IME with daily dictionary and local Zenz correction (unofficial tap)"
  homepage "https://github.com/koyasi777/mozkey"

  livecheck do
    url :url
    regex(/\Av(\d+\.\d+\.\d+)\z/)
    strategy :github_releases do |releases, regex|
      releases.filter_map do |release|
        next if release["draft"] || release["prerelease"]

        version = release["tag_name"][regex, 1]
        next unless version

        pkg = "Mozkey_v#{version}_macos_universal.pkg"
        version if release["assets"].any? { |asset| asset["name"] == pkg }
      end
    end
  end

  depends_on macos: :monterey

  pkg "Mozkey_v#{version}_macos_universal.pkg"

  uninstall pkgutil: "^org\\.mozc\\.pkg\\.JapaneseInput$"

  caveats <<~EOS
    インストール後はログアウトして再ログインし、システム設定の「キーボード」→
    「テキスト入力」で「ひらがな（Mozkey）」を選択してください。
  EOS
end
