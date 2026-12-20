cask "hamrs" do
  version "2.55.0"

  on_arm do
    sha256 "c7bfaa2e0f55b0f9cc897128c466d09db8a08ee7d6b8d52a0918df86fbe88417"

    url "https://hamrs-dist.s3.amazonaws.com/hamrs-pro-#{version}-mac-arm64.dmg"
  end
  on_intel do
    sha256 "05474ab4cfd7aa4b434fdd860ee949a8a7340f14ac081b383a693ecc217933b3"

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
