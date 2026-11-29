cask "fastmoji" do
  version "1.0.2"
  sha256 "54e2fdea7a9954acff6d5283a7b85f584271e649ce813587230168147d926066"

  url "https://github.com/Coprimal/FastMoji/releases/download/v#{version}/FastMoji-#{version}.dmg"
  name "FastMoji"
  desc "Insert emoji anywhere"
  homepage "https://github.com/Coprimal/FastMoji"

  livecheck do
    url "https://fastmoji.coprimal.dev/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "FastMoji.app"

  uninstall quit: "com.dinhanhthi.FastMoji"

  zap trash: [
    "~/Library/Caches/com.dinhanhthi.FastMoji",
    "~/Library/HTTPStorages/com.dinhanhthi.FastMoji",
    "~/Library/Preferences/com.dinhanhthi.FastMoji.plist",
  ]
end
