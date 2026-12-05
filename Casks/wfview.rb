cask "wfview" do
  version "3.0"
  sha256 "6b0616f187a01b74c249ff56b8560e4604595ad3b520a15a37ce2b6b5218f900"

  url "https://github.com/wf-group/wfview/releases/download/v#{version}/wfview-macos.dmg"
  name "wfview"
  desc "Open source interface for Icom, Kenwood, and Yaesu transceivers"
  homepage "https://wfview.org/"

  livecheck do
    url "https://github.com/wf-group/wfview"
    strategy :github_latest
  end

  conflicts_with cask: "gm5dna/amateur-radio/wfview-beta"
  depends_on :macos

  app "wfview.app"

  zap trash: [
    "~/Library/Preferences/org.wfview.wfview.plist",
    "~/Library/Saved Application State/org.wfview.wfview.savedState",
  ]
end
