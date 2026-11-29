cask "coprimal-opendisplay" do
  version "0.1.1"
  sha256 "0ffa2d65fd18ed1cda946008ea2ac50c424446c6346505542f9e479eebe0efa5"

  url "https://github.com/Coprimal/OpenDisplay/releases/download/v#{version}/OpenDisplay-#{version}.dmg"
  name "OpenDisplay"
  desc "Flexible HiDPI scaling and screen management"
  homepage "https://github.com/Coprimal/OpenDisplay"

  livecheck do
    url "https://opendisplay.coprimal.dev/appcast.xml"
    strategy :sparkle, &:short_version
  end

  conflicts_with cask: "opendisplay"
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "OpenDisplay.app"

  uninstall quit: "com.math2it.opendisplay"

  zap trash: [
    "~/Library/Caches/com.math2it.opendisplay",
    "~/Library/HTTPStorages/com.math2it.opendisplay",
    "~/Library/Preferences/com.math2it.opendisplay.plist",
  ]

  caveats <<~EOS
    HiDPI sizes write display override files under
    /Library/Displays/Contents/Resources/Overrides/ that stay after uninstall.
    Use Remove all in OpenDisplay first, or see
    https://github.com/Coprimal/OpenDisplay#hidpi-sizes
  EOS
end
