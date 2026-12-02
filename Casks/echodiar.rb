cask "echodiar" do
  version "1.8.3"
  sha256 "853934bc28a0a3710a6fea076d359c66a8be2c8dc6314e9aaa7cc81168a2f653"

  url "https://github.com/Coprimal/EchoDiar/releases/download/v#{version}/EchoDiar-#{version}.dmg"
  name "EchoDiar"
  desc "Meeting recorder with speaker labels and AI questions"
  homepage "https://echodiar.coprimal.dev/"

  livecheck do
    url "https://echodiar.coprimal.dev/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "EchoDiar.app"

  uninstall quit: "dinh.thi.EchoDiar"

  zap trash: [
    "~/Library/Application Support/EchoDiar",
    "~/Library/Caches/dinh.thi.EchoDiar",
    "~/Library/HTTPStorages/dinh.thi.EchoDiar",
    "~/Library/Preferences/dinh.thi.EchoDiar.plist",
    "~/Library/WebKit/dinh.thi.EchoDiar",
  ]
end
