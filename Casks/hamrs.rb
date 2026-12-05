cask "hamrs" do
  version "2.54.0"

  on_arm do
    sha256 "71cba57a89df2ef7f53f9df5d050940f6fae335c3f77c5b37a7648622acbc5c8"

    url "https://hamrs-dist.s3.amazonaws.com/hamrs-pro-#{version}-mac-arm64.dmg"
  end
  on_intel do
    sha256 "36c503aea35c2ef7a018aa2603e1e583a37d7af3a59bbfa267a0c68f9eb3256e"

    url "https://hamrs-dist.s3.amazonaws.com/hamrs-pro-#{version}-mac-x64.dmg"
  end

  name "HAMRS Pro"
  desc "Portable amateur radio logger for Parks on the Air, Field Day, and SOTA"
  homepage "https://www.hamrs.app/"

  livecheck do
    url "https://www.hamrs.app/"
    regex(/hamrs[._-]pro[._-]v?(\d+(?:\.\d+)+)/i)
  end

  depends_on :macos

  app "HAMRS Pro.app"

  # ~/Library/Application Support/HAMRS Pro is deliberately not zapped: it is
  # the app's Electron data folder, which holds the local logbooks.
  zap trash: [
    "~/Library/Preferences/app.hamrs.pro.plist",
    "~/Library/Saved Application State/app.hamrs.pro.savedState",
  ]
end
