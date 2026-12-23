cask "flypad" do
  version "0.4.0"
  sha256 "1582494704482c02400dbc662ef5ad73a3994e34e5f746c557b4cd5c3c296b45"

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
