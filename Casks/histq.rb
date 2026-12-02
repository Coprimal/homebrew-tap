cask "histq" do
  version "0.8.3"
  sha256 "6a3fc5d952f32928bf814cd5dc576242c8e29fbe411a4e38a6e329e5e97e3a64"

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
