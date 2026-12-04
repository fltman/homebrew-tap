cask "glimmer" do
  version "0.5.2"
  sha256 "41eb6bbe83ec2def8402a456dd7b32b3647269455dec96fc559998d072019353"

  url "https://glimmer.brattoo.com/releases/Glimmer-#{version}.dmg"
  name "Glimmer"
  desc "Photo editor with layers, masks, retouching and on-device AI"
  homepage "https://glimmer.brattoo.com/"

  livecheck do
    url "https://glimmer.brattoo.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :golden_gate"
  depends_on arch: :arm64

  app "Glimmer.app"

  zap trash: [
    "~/Library/Application Scripts/com.brattoo.glimmer",
    "~/Library/Containers/com.brattoo.glimmer",
  ]
end
