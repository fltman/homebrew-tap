cask "jammer" do
  version "0.6.3"
  sha256 "cc9283495a0d912d932aa39f721f26a08074d1970d131b8191bd5fa7ec2f3dc7"

  url "https://jammer.brattoo.com/releases/J%C3%A4mmer-#{version}.zip"
  name "Jämmer"
  desc "Podcast and speech editor that cuts audio by editing the transcript"
  homepage "https://jammer.brattoo.com/"

  livecheck do
    url "https://jammer.brattoo.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Jämmer.app"

  zap trash: [
    "~/Library/Application Scripts/com.brattoo.jammer",
    "~/Library/Containers/com.brattoo.jammer",
  ]
end
