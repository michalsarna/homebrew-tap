cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.5.2"
  sha256 arm:   "7b68b455229fab4541ed3e3c732069bd0c2bab1b194bba5fc7b337f6c5d722f8",
         intel: "de827acdf74824a71dfce8fe7aed7bfb5bbde0a9049e6fdcd3c16961f1aeef8e"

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
