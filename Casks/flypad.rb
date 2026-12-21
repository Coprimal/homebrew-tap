cask "flypad" do
  version "0.3.2"
  sha256 "b0b656b0f7d9d3aeea41d7751b997c6ba33a608f8b8515620091b212ff87fc95"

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
