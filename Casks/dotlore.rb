cask "dotlore" do
  version "0.14.0"
  sha256 "c4d3e07e15c4acd4d328345859e4c1047c0cd5ace5e93c9317b876466fedabdf"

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
