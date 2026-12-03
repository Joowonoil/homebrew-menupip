cask "menupip" do
  version "1.2.1"
  sha256 "a1208e831e79a3d7d2f2ab208f5bf66dc1b53cd9bf8af08e08d1f5d085753a6b"

  url "https://github.com/Joowonoil/MenuPiP/releases/download/v#{version}/MenuPiP.dmg",
      verified: "github.com/Joowonoil/MenuPiP/"
  name "MenuPiP"
  desc "Picture-in-Picture for any window on Mac"
  homepage "https://ramterstudio.com/menupip/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "MenuPiP.app"

  uninstall quit: "com.ramster.MenuPiP"

  zap trash: [
    "~/Library/Caches/com.ramster.MenuPiP",
    "~/Library/Preferences/com.ramster.MenuPiP.plist",
  ]
end
