cask "freedv" do
  version "3.0.0"
  sha256 "a6deea89529efe4535fb6456aff33a4591cb74d7452d4e0830eab5203d387df4"

  url "https://github.com/drowe67/freedv-gui/releases/download/v#{version}/FreeDV-#{version}.dmg"
  name "FreeDV GUI"
  desc "Open-source HF digital voice modem and GUI for amateur radio"
  homepage "https://freedv.org/"

  livecheck do
    url "https://github.com/drowe67/freedv-gui"
    strategy :github_latest
  end

  depends_on :macos

  app "FreeDV.app"

  zap trash: [
    "~/Library/Application Support/FreeDV",
    "~/Library/Preferences/org.freedv.freedv.plist",
    "~/Library/Saved Application State/org.freedv.freedv.savedState",
  ]
end
