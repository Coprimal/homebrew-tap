cask "cmdtab" do
  version "0.1.3"
  sha256 "b4e853392d0c153a8f6ec2fffd8e6ae242abd74f0e92780b89a3b0c49447744e"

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
