cask "segdown" do
  version "0.7.8"
  sha256 "cb2d99c7e444f49583e4b3b95c62a0246f37d891392aa07c3848ef7531403605"

  url "https://github.com/Coprimal/SegDown/releases/download/v#{version}/SegDown-#{version}.dmg"
  name "SegDown"
  desc "Video download manager for browsers that saves whole videos or time ranges"
  homepage "https://github.com/Coprimal/SegDown"

  livecheck do
    url "https://segdown.coprimal.dev/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on formula: ["deno", "ffmpeg", "yt-dlp"]
  depends_on macos: :sequoia

  app "SegDown.app"

  uninstall quit: "com.math2it.segdown"

  zap trash: [
    "~/Library/Application Scripts/com.math2it.segdown.safari",
    "~/Library/Application Support/Arc/User Data/NativeMessagingHosts/com.math2it.segdown.json",
    "~/Library/Application Support/BraveSoftware/Brave-Browser/NativeMessagingHosts/com.math2it.segdown.json",
    "~/Library/Application Support/Chromium/NativeMessagingHosts/com.math2it.segdown.json",
    "~/Library/Application Support/Google/Chrome/NativeMessagingHosts/com.math2it.segdown.json",
    "~/Library/Application Support/Microsoft Edge/NativeMessagingHosts/com.math2it.segdown.json",
    "~/Library/Application Support/Mozilla/NativeMessagingHosts/com.math2it.segdown.json",
    "~/Library/Application Support/SegDown",
    "~/Library/Caches/com.math2it.segdown",
    "~/Library/Containers/com.math2it.segdown.safari",
    "~/Library/HTTPStorages/com.math2it.segdown",
    "~/Library/Preferences/com.math2it.segdown.plist",
  ]
end
