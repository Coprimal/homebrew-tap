cask "flypad" do
  version "0.2.0"
  sha256 "571f28684082ecaf9c346c2b2e51812a127765d2bbf18079c0278d097a74c84c"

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
