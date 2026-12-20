cask "deskhpsdr" do
  on_arm do
    version "2.8.17,20261215,a2954a4"
    sha256 "bb1ffd12b200384d6a8eecb83e31783faa7607de8778dbf463968088ee13e93f"

    url "https://git.bzsax.de/dl1bz/deskhpsdr/releases/download/#{version.csv.first}/deskHPSDR-#{version.csv.first}-master-#{version.csv.third}-macos-arm64.zip"

    # The binary is `minos 26.0` although its plist still says 15.0.
    depends_on macos: :tahoe
  end
  on_intel do
    version "2.8.17,20261215,a2954a4"
    sha256 "691662a4c552de2b45d2ef7b8ed2bcadf60e0c8760979f2a114b8f21c02d6f7a"

    url "https://git.bzsax.de/dl1bz/deskhpsdr/releases/download/#{version.csv.first}/deskHPSDR-#{version.csv.first}-master-#{version.csv.third}-macos-x86_64.zip"

    depends_on macos: :sequoia
  end

  name "deskHPSDR"
  desc "Software-defined radio app for OpenHPSDR protocol 1 and 2 transceivers"
  homepage "https://git.bzsax.de/dl1bz/deskhpsdr"

  livecheck do
    url "https://git.bzsax.de/api/v1/repos/dl1bz/deskhpsdr/releases/latest"
    regex(/^deskHPSDR[._-]v?(\d+(?:\.\d+)+)[._-]master[._-](\h+)[._-]macos[._-]arm64\.zip$/i)
    strategy :json do |json, regex|
      json["assets"]&.filter_map do |asset|
        match = asset["name"]&.match(regex)
        next unless match

        date = asset["created_at"]&.delete("-")&.slice(0, 8)
        "#{match[1]},#{date},#{match[2]}"
      end
    end
  end

  app "deskHPSDR.app"

  zap trash: [
    "~/Library/Application Support/deskHPSDR",
    "~/Library/Preferences/org.dl1bz.deskhpsdr.plist",
    "~/Library/Saved Application State/org.dl1bz.deskhpsdr.savedState",
  ]
end
