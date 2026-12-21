cask "deskhpsdr" do
  on_arm do
    version "2.8.18,20261221,cba4b88"
    sha256 "8804a4364cdfcc0bb59e6e22329e2ea4708c12c342c4021633e3fc0ac1a2aa58"

    url "https://git.bzsax.de/dl1bz/deskhpsdr/releases/download/#{version.csv.first}/deskHPSDR-#{version.csv.first}-master-#{version.csv.third}-macos-arm64.zip"

    # The binary is `minos 26.0` although its plist still says 15.0.
    depends_on macos: :tahoe
  end
  on_intel do
    version "2.8.18,20261221,cba4b88"
    sha256 "194b90873fc4d94ffc9a71b8ec60ace627b707bb7fdc03e79f5ca543013955d1"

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
