cask "echodiar" do
  version "1.12.0"
  sha256 "9fb60091cfa8c1eb83545facb07b80af13065cf4915c16b0c82c60e1add8af82"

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
