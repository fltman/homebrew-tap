cask "jammer" do
  version "0.6.2"
  sha256 "e5718e5a1d90a9c479653b313805101a131381528115eb6016b898b7e6d6f366"

  url "https://jammer.brattoo.com/releases/J%C3%A4mmer-#{version}.zip"
  name "Jämmer"
  desc "Podcast and speech editor that cuts audio by editing the transcript"
  homepage "https://jammer.brattoo.com/"

  livecheck do
    url "https://jammer.brattoo.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :golden_gate"
  depends_on arch: :arm64

  app "Jämmer.app"

  zap trash: [
    "~/Library/Application Scripts/com.brattoo.jammer",
    "~/Library/Containers/com.brattoo.jammer",
  ]
end
