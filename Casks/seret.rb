cask "seret" do
  version "1.1,661"
  sha256 "9c9a56b1d4bbc2963a8e28571deac74768184c666b570baaaabd375501876b37"

  url "https://github.com/ilyabirman/homebrew-tap/releases/download/seret-#{version.tr(",", "-")}/ilyabirman-seret-#{version.csv.first}.zip"
  name "Seret"
  desc "Video player"
  homepage "https://ilyabirman.net/seret/"

  livecheck do
    url :url
    regex(/^seret-(.+)-(.+)$/i)
    strategy :git do |tags, regex|
      tags.filter_map { |tag| tag.match(regex)&.captures&.join(",") }
    end
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Seret.app"

  uninstall quit: "net.ilyabirman.Seret"

  zap trash: [
    "~/Library/Preferences/net.ilyabirman.Seret.plist",
    "~/Library/Saved Application State/net.ilyabirman.Seret.savedState",
  ]
end
