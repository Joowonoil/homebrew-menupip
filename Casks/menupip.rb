cask "menupip" do
  version "1.0.0"
  sha256 "ed97aed188216ba54d94db1b13def87c403b345180c074ef3bdb7f5c13ae1000"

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
