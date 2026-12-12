cask "sdr-angel" do
  version "8.3.0"

  # The filenames embed the macOS version of the upstream build host
  # (e.g. mac-14.8.7), which changes between releases independently of the
  # SDRangel version — check the release assets when bumping. The separator
  # before it was `-mac-` in 8.1.0 only; it is `_mac-` again from 8.2.0.
  on_arm do
    sha256 "b6299fec02f62ecc1a36e530a4315ddfdf57ee5bce6968626ec8745547728ae2"

    url "https://github.com/f4exb/sdrangel/releases/download/v#{version}/sdrangel-#{version}_mac-15.8.2_arm64.dmg"

    depends_on macos: :sequoia
  end
  on_intel do
    sha256 "f693168cc3ec30c989dd87880f69c21053cbbd8b9325d6b83e1a27c24fc70886"

    url "https://github.com/f4exb/sdrangel/releases/download/v#{version}/sdrangel-#{version}_mac-15.7.9_x86_64.dmg"

    depends_on macos: :sonoma
  end

  name "SDRangel"
  desc "Software defined radio receiver/transmitter application"
  homepage "https://github.com/f4exb/sdrangel"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  app "SDRangel.app"

  zap trash: [
    "~/Library/Application Support/f4exb/SDRangel",
    "~/Library/Preferences/com.f4exb.SDRangel.plist",
    "~/Library/Saved Application State/com.f4exb.SDRangel.savedState",
  ]
end
