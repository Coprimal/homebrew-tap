cask "flypad" do
  version "0.2.1"
  sha256 "b99e5660c9430e5231e419ec2c3395fd5f6c6f602c6b9a560813fd9ad57bfe1c"

  url "https://github.com/Coprimal/FlyPad/releases/download/v#{version}/FlyPad-#{version}.dmg"
  name "FlyPad"
  desc "Floating scratchpad for code and Markdown"
  homepage "https://github.com/Coprimal/FlyPad"

  livecheck do
    url "https://flypad.coprimal.dev/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "FlyPad.app"

  uninstall quit: "com.math2it.flypad"

  zap trash: [
    "~/Library/Application Support/FlyPad",
    "~/Library/Caches/com.math2it.flypad",
    "~/Library/HTTPStorages/com.math2it.flypad",
    "~/Library/Preferences/com.math2it.flypad.plist",
    "~/Library/Saved Application State/com.math2it.flypad.savedState",
  ]
end
