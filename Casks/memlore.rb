cask "memlore" do
  version "0.3.0"
  sha256 "732b2d5c1b12aff855249d7e5214b7fce5282b96d8b390cf4cdf6379c1d13a83"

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
