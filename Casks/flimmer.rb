cask "flimmer" do
  version "0.9.1"
  sha256 "3fd6dc399cd1a23a1b114be888e464ff925aac67fb74e4aadcc87703661c44e1"

  url "https://flimmer.brattoo.com/releases/Flimmer-#{version}.dmg"
  name "Flimmer"
  desc "Film studio with screenplay, storyboard, canvas and timeline"
  homepage "https://flimmer.brattoo.com/"

  livecheck do
    url "https://flimmer.brattoo.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :golden_gate"
  depends_on arch: :arm64

  app "Flimmer.app"

  zap trash: [
    "~/Library/Application Scripts/com.brattoo.flimmer",
    "~/Library/Containers/com.brattoo.flimmer",
  ]
end
