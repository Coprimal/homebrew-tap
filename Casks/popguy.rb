cask "popguy" do
  version "1.5.3"
  sha256 "0a15d640429f4e45a7b166ff52d320f9b6e5dea450de0ddd159d06c0343bcfb4"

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
