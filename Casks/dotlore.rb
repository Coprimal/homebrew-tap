cask "dotlore" do
  version "0.10.2"
  sha256 "74d99acfa8db9155210b57804371313286d8cd11d5530e48a251d0905e6bd1e9"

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
