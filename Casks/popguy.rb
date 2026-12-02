cask "popguy" do
  version "1.4.16"
  sha256 "ddc0f7e7920172f0b916197fdf0185448978bc1ee9906c4bec85e0c28d85f16d"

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
