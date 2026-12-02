cask "histq" do
  version "0.8.2"
  sha256 "4e2d02bad671c43e15c3784931e8bb163b64247f286909bb484b0a41b94ac839"

  url "https://github.com/Coprimal/Histq/releases/download/v#{version}/Histq-#{version}.zip"
  name "Histq"
  desc "Native git client that drives the git you already have"
  homepage "https://histq.coprimal.dev/"

  livecheck do
    url "https://histq.coprimal.dev/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Histq.app"

  zap trash: [
    "~/Library/Application Support/com.math2it.histq",
    "~/Library/Application Support/Histq",
    "~/Library/Caches/com.math2it.histq",
    "~/Library/HTTPStorages/com.math2it.histq",
    "~/Library/HTTPStorages/com.math2it.histq.binarycookies",
    "~/Library/Preferences/com.math2it.histq.plist",
    "~/Library/Saved Application State/com.math2it.histq.savedState",
  ]
end
