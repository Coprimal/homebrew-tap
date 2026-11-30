cask "cmdtab" do
  version "0.1.4"
  sha256 "cef14c2d2bc6c0824a56ef7df52314da3eee2f540ba9bac0e5fab33ae3982c58"

  url "https://github.com/Coprimal/CmdTab/releases/download/v#{version}/CmdTab-#{version}.dmg"
  name "CmdTab"
  desc "Switch between windows instead of apps"
  homepage "https://github.com/Coprimal/CmdTab"

  livecheck do
    url "https://cmdtab.coprimal.dev/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "CmdTab.app"

  uninstall quit: "com.math2it.cmdtab"

  zap trash: [
    "~/Library/Caches/com.math2it.cmdtab",
    "~/Library/HTTPStorages/com.math2it.cmdtab",
    "~/Library/Preferences/com.math2it.cmdtab.plist",
  ]
end
