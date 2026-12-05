cask "dblore" do
  version "0.10.4"
  sha256 "54844c06b8dfce0756d2487aa48424cd95037a2c50fd5afa3b7437e1aab5d057"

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
