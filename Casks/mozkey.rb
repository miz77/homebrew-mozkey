cask "mozkey" do
  version "1.2.0"
  sha256 "6983a9f813f00e434ef6a1f54147fdecf87ee11a85ca2b39bf31a7e613b5f384"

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
    Mozkey 用の非公式 Homebrew tap です。
    macOS 用 PKG は Mozkey 本家（koyasi777/mozkey）の GitHub Releases から直接ダウンロードします。
    https://github.com/koyasi777/mozkey/releases/tag/v#{version}

    PKG は Developer ID 未署名・未公証です。既存の Mozc と同じ場所にインストールされ、
    管理者認証が必要です。
    インストール後はログアウトして再ログインし、システム設定の「キーボード」→
    「テキスト入力」で「ひらがな（Mozkey）」を選択してください。
  EOS
end
