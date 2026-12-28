cask "seret" do
  version "1.0,599"
  sha256 "b16fb1379f3c8793fb2dce6bc3c842e7b6ee58880e3ef87ebb1b57884b8785d9"

  url "https://ilyabirman.net/seret/download/ilyabirman-seret-#{version.csv.first}.zip"
  name "Seret"
  desc "Video player"
  homepage "https://ilyabirman.net/seret/"

  livecheck do
    url :url
    strategy :extract_plist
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
