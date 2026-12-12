cask "dotlore" do
  version "0.13.0"
  sha256 "43c2054d70783b35eb257ad44839a7d1ab06e64362f7dc47b5fc12967098edce"

  url "https://github.com/Coprimal/dotlore/releases/download/v#{version}/Dotlore_#{version}_universal.dmg"
  name "Dotlore"
  desc "Syncs git-ignored AI agent config between your Macs through a cloud folder"
  homepage "https://dotlore.coprimal.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Dotlore.app"

  uninstall launchctl: "dev.dinhanhthi.dotlore",
            quit:      "dev.dinhanhthi.dotlore"

  zap trash: [
    "~/Library/Application Support/dotlore",
    "~/Library/Caches/dev.dinhanhthi.dotlore",
    "~/Library/LaunchAgents/dev.dinhanhthi.dotlore.plist",
    "~/Library/Preferences/dev.dinhanhthi.dotlore.plist",
    "~/Library/WebKit/dev.dinhanhthi.dotlore",
  ]
end
