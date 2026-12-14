cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.2"
  sha256 arm:   "6902259d3a3b9036df70836ac019a1832751c0c700ce9bd9a17beab2799a9997",
         intel: "383540a8c7a32269e174dd2c3f1556f1def5ac4b67da5010e3e9efa30b859936"

  url "https://github.com/michalsarna/LightCreator/releases/download/v#{version}/lightcreator-v#{version}-macos-#{arch}.dmg"
  name "LightCreator"
  desc "Laser engraver and cutter design and control software"
  homepage "https://github.com/michalsarna/LightCreator"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "LightCreator.app"

  zap trash: "~/Library/Application Support/baseCreator/apps/lightcreator"

  caveats <<~EOS
    LightCreator is not notarized by Apple yet. If macOS refuses to open it the first time,
    right-click the app in Applications and choose Open, or run:
      xattr -dr com.apple.quarantine "#{appdir}/LightCreator.app"
  EOS
end
