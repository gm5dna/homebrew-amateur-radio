cask "jlog-amateur-radio" do
  version "7.0"

  on_arm do
    sha256 "30ca28b6c10cbe5e9410c60e58d948bfe44e19d889ae2c3c6906d5888c430a35"

    url "https://jlog.org/v#{version.major_minor}/jLog-#{version}-M.dmg"
  end
  on_intel do
    sha256 "213904002c9d6305e1365e7f3fec38c58e2f1a254b06906cc19deccede3cf136"

    url "https://jlog.org/v#{version.major_minor}/jLog-#{version}.dmg"
  end

  name "jLog"
  desc "Cross-platform amateur radio logger with LoTW, eQSL, and ClubLog integration"
  homepage "https://jlog.org/"

  livecheck do
    url :homepage
    regex(/jLog\s*V\s*(\d+(?:\.\d+)+)/i)
  end

  depends_on :macos

  app "jLog.app"

  # ~/jLog is deliberately not zapped: it is jLog's home folder and holds the
  # log files.
  zap trash: [
    "~/Library/Preferences/org.jlog.jlog.plist",
    "~/Library/Saved Application State/org.jlog.jlog.savedState",
  ]
end
