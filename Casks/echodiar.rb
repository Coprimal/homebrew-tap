cask "echodiar" do
  version "1.9.0"
  sha256 "2516a30999480fb42eb79cb8b77b04fa36d020506a2c91cbdeae1404d793c2fd"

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
