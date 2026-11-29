cask "memlore" do
  version "0.2.7"
  sha256 "28a5454d2f6d2cbeae879ec01f0e26505a9a6544d3ba828b1c42c497e328d1ed"

  url "https://github.com/Coprimal/memlore/releases/download/v#{version}/Memlore_#{version}_universal.dmg"
  name "Memlore"
  desc "Privacy-first, local-first journal with optional AI"
  homepage "https://memlore.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Memlore.app"

  uninstall launchctl: "Memlore",
            quit:      "app.memlore"

  zap trash: [
    "~/Library/Application Support/app.memlore",
    "~/Library/Caches/app.memlore",
    "~/Library/LaunchAgents/Memlore.plist",
    "~/Library/Logs/app.memlore",
    "~/Library/WebKit/app.memlore",
  ]
end
