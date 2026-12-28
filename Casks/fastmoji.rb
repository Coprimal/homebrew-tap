cask "fastmoji" do
  version "1.0.3"
  sha256 "47fe85a389f2ae5786064051321f7633f01c82d4f0f2e3fde2d36e15a0c0fa20"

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
