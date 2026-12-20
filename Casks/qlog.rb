cask "qlog" do
  version "0.55.1"
  sha256 "5ec6f1adaac355f2dc1052741dd0f805cf11e6254a9883917e4f26147e7f2b01"

  url "https://github.com/aa5sh/QLog/releases/download/v#{version}/QLog.v#{version}.macos13-arm64.dmg"
  name "QLog"
  desc "Amateur radio logbook with DX cluster, rig control, and online log integration"
  homepage "https://github.com/aa5sh/QLog"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "qlog.app"

  # ~/Library/Application Support/hamradio/QLog is deliberately not zapped: it
  # holds the logbook (qlog.db).
  zap trash: [
    "~/Library/Preferences/com.hamradio.QLog.plist",
    "~/Library/Saved Application State/com.yourcompany.qlog.savedState",
    "~/Library/Saved Application State/io.github.foldynl.qlog.savedState",
  ]
end
