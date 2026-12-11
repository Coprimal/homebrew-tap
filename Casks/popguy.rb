cask "popguy" do
  version "1.5.2"
  sha256 "832fc072fda647d74f9e1f23e02a7454e29787924e9734c5e084d2fb5a218af8"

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
