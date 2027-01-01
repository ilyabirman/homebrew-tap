cask "bell" do
  version "1.0"
  sha256 "3905010d7417f0b254aee72109b610f6a6703f585611dab269a22765090eddd5"

  url "https://github.com/ilyabirman/homebrew-tap/releases/download/bell-#{version.tr(",", "-")}/ilyabirman-bell.zip"
  name "Bell"
  desc "Menu bar bell that rings at random intervals"
  homepage "https://ilyabirman.net/bell/"

  livecheck do
    url :url
    regex(/^bell-(\d.*)$/i)
    strategy :git do |tags, regex|
      tags.filter_map { |tag| tag[regex, 1]&.tr("-", ",") }
    end
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Bell.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Bell.app"]
  end

  zap trash: "~/Library/Preferences/net.ilyabirman.Bell.plist"
end
