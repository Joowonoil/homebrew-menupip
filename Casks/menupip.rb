cask "menupip" do
  version "1.2.0"
  sha256 "c6546407dea58365836ff8f285555ca0f9ea5f134c86b301a78ecfabfefb693b"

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
