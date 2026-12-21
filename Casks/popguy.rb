cask "popguy" do
  version "1.5.6"
  sha256 "de1babc2ffadf7f09ae6f7917771d978ce8f991c9b25937de018b1a3a0756775"

  url "https://github.com/Coprimal/PopGuy/releases/download/v#{version}/PopGuy-#{version}.dmg"
  name "PopGuy"
  desc "Floating toolbar for AI actions on selected text"
  homepage "https://popguy.coprimal.dev/"

  livecheck do
    url "https://popguy.coprimal.dev/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :ventura

  app "PopGuy.app"

  uninstall quit: "dinh.thi.PopGuy"

  zap trash: [
    "~/Library/Application Support/PopGuy",
    "~/Library/Caches/dinh.thi.PopGuy",
    "~/Library/Caches/PopGuyMLXHelper",
    "~/Library/Containers/dinh.thi.PopGuy",
    "~/Library/HTTPStorages/dinh.thi.PopGuy",
    "~/Library/HTTPStorages/PopGuyMLXHelper",
    "~/Library/Preferences/dinh.thi.PopGuy.plist",
  ]
end
