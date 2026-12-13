cask "qlog" do
  version "0.55.1"
  sha256 "31a6ae12a8f3f86aaf6c4173dbe920abb5c1a88cb04879aa4970cba6e42eabb7"

  url "https://github.com/aa5sh/QLog/releases/download/v#{version}/QLog.v#{version}.dmg"
  name "QLog"
  desc "Amateur radio logbook with DX cluster, rig control, and online log integration"
  homepage "https://github.com/aa5sh/QLog"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "QLog.app"

  # ~/Library/Application Support/hamradio/QLog is deliberately not zapped: it
  # holds the logbook (qlog.db).
  zap trash: [
    "~/Library/Preferences/com.hamradio.QLog.plist",
    "~/Library/Saved Application State/com.yourcompany.qlog.savedState",
    "~/Library/Saved Application State/io.github.foldynl.qlog.savedState",
  ]

  caveats <<~EOS
    QLog itself needs macOS 14.4 or later, but the bundled rigctld (Hamlib)
    is built for macOS 27, so rig control may not work on earlier releases.
  EOS
end
