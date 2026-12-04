cask "drommer" do
  version "0.9.1"
  sha256 "1edd64e1ca05548dd757130a24cc390d5c214fde63d9137c8a26002dac2e62ae"

  url "https://drommer.brattoo.com/releases/Dr%C3%B6mmer-#{version}.zip"
  name "Drömmer"
  desc "Build and present talks with a presenter view and live insights"
  homepage "https://drommer.brattoo.com/"

  livecheck do
    url "https://drommer.brattoo.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :golden_gate"
  depends_on arch: :arm64

  app "Drömmer.app"

  zap trash: [
    "~/Library/Application Scripts/com.brattoo.drommer",
    "~/Library/Containers/com.brattoo.drommer",
  ]
end
