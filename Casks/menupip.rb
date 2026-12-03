cask "menupip" do
  version "2.0"
  sha256 "a95988ccebf699b1be210e45653aae0bd8db14c4d5e260106bd29b64bb13bf92"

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
