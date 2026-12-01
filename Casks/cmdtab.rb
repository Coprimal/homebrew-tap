cask "cmdtab" do
  version "0.1.5"
  sha256 "7247a693a4c2390d7b6c5fdf6c27f20a91f5d6304ce6557c60026208d78f0072"

  url "https://github.com/Coprimal/CmdTab/releases/download/v#{version}/CmdTab-#{version}.dmg"
  name "CmdTab"
  desc "Switch between windows instead of apps"
  homepage "https://github.com/Coprimal/CmdTab"

  livecheck do
    url "https://cmdtab.coprimal.dev/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "CmdTab.app"

  uninstall quit: "com.math2it.cmdtab"

  zap trash: [
    "~/Library/Caches/com.math2it.cmdtab",
    "~/Library/HTTPStorages/com.math2it.cmdtab",
    "~/Library/Preferences/com.math2it.cmdtab.plist",
  ]
end
