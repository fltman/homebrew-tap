cask "glimmer" do
  version "0.5.3"
  sha256 "36ea044dbe8cb91dbe5bb3008abe1280c119984dbf320edcc8c40078750f3d34"

  url "https://glimmer.brattoo.com/releases/Glimmer-#{version}.dmg"
  name "Glimmer"
  desc "Photo editor with layers, masks, retouching and on-device AI"
  homepage "https://glimmer.brattoo.com/"

  livecheck do
    url "https://glimmer.brattoo.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Glimmer.app"

  zap trash: [
    "~/Library/Application Scripts/com.brattoo.glimmer",
    "~/Library/Containers/com.brattoo.glimmer",
  ]
end
