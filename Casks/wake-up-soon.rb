cask "wake-up-soon" do
  version "1.0,202612061430"
  sha256 "6381bf441e9a08c01c4e4ba357a2db08ed6f708eaf4f2f2326bab76015af935c"

  url "https://github.com/ilyabirman/homebrew-tap/releases/download/wake-up-soon-#{version.tr(",", "-")}/ilyabirman-wake-up-soon-#{version.csv.first}.dmg"
  name "Wake Up Soon"
  desc "Menu bar countdown of the time left to sleep"
  homepage "https://ilyabirman.net/wake-up-soon/"

  livecheck do
    url :url
    regex(/^wake-up-soon-(\d.*)$/i)
    strategy :git do |tags, regex|
      tags.filter_map { |tag| tag[regex, 1]&.tr("-", ",") }
    end
  end

  depends_on macos: :ventura

  app "Wake Up Soon.app"

  zap trash: [
    "~/Library/Application Scripts/name.vitaliy.velikodniy.WakeUpTimer",
    "~/Library/Containers/name.vitaliy.velikodniy.WakeUpTimer",
  ]
end
