cask "segdown" do
  version "0.7.9"
  sha256 "d490b588429e85f510c525863482a859df171b5bed3b693147b6ca5ecb350a6f"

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
