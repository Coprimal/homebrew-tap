cask "echodiar" do
  version "1.11.0"
  sha256 "89564223259c21c0fa69f5256a2a9301ac96854cf15db05aa7a65dd2c5d4e4c2"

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
