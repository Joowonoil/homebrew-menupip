cask "menupip" do
  version "2.0.1"
  sha256 "a6445bff115c2eaff56ddb43970efebfdcf2ae18fc3aefdda15f86e5bb1e35d5"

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
