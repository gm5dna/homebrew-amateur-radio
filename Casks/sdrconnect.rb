cask "sdrconnect" do
  version "1.0.12"
  # The download link redirects to a SharePoint URL with an expiring token and
  # serves whichever build SDRplay last uploaded, so it cannot be pinned.
  sha256 :no_check

  url "https://sdrplay.com/download/sdrconnect-macos-arm64/?wpdmdl=1220"
  name "SDRconnect"
  desc "SDR application for SDRplay receivers with spectrum analysis"
  homepage "https://www.sdrplay.com/"

  livecheck do
    url "https://www.sdrplay.com/sdrconnect/"
    regex(/current\s+version\s+is\s*v?(\d+(?:\.\d+)+)/i)
  end

  # SDRplay no longer builds for Intel Macs.
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "SDRconnect.app"

  zap trash: [
    "~/Library/Application Support/com.sdrplay.sdrconnect",
    "~/Library/Preferences/com.sdrplay.sdrconnect.plist",
    "~/Library/Saved Application State/com.sdrplay.sdrconnect.savedState",
  ]
end
