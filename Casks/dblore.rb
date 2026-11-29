cask "dblore" do
  version "0.10.3"
  sha256 "908f2e2c4816d481935b97bf2e2f05f39c93301429ded564c3a3a2dcb42b636b"

  url "https://github.com/Coprimal/Dblore/releases/download/v#{version}/Dblore-#{version}.dmg"
  name "Dblore"
  desc "Database client with notebooks, a SQL editor and an AI assistant"
  homepage "https://dblore.coprimal.dev/"

  livecheck do
    url "https://dblore.coprimal.dev/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Dblore.app"
  binary "#{appdir}/Dblore.app/Contents/Helpers/dblore"

  zap trash: [
    "~/Library/Application Support/Dblore CLI",
    "~/Library/Application Support/Dblore",
    "~/Library/Caches/ace.thi.Dblore",
    "~/Library/Containers/ace.thi.Dblore",
    "~/Library/HTTPStorages/ace.thi.Dblore",
    "~/Library/Preferences/ace.thi.Dblore.plist",
  ]
end
