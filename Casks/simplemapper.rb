cask "simplemapper" do
  version "1.1.5"
  sha256 "4fcdf8e34b2fe6b8347824ae96d908fb363b8fb42240cea6424ccfe3177675c3"

  url "https://github.com/Coprimal/SimpleMapper/releases/download/v#{version}/SimpleMapper-#{version}.dmg"
  name "SimpleMapper"
  desc "Lightweight key remapper"
  homepage "https://github.com/Coprimal/SimpleMapper"

  livecheck do
    url "https://simplemapper.coprimal.dev/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "SimpleMapper.app"

  uninstall quit: "dinh.thi.SimpleMapper"

  zap trash: [
    "~/Library/Application Support/SimpleMapper",
    "~/Library/Caches/dinh.thi.SimpleMapper",
    "~/Library/HTTPStorages/dinh.thi.SimpleMapper",
    "~/Library/Preferences/dinh.thi.SimpleMapper.plist",
  ]
end
