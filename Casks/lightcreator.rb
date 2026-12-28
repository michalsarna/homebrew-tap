cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.5.6"
  sha256 arm:   "bd5b9ef4345e5bf70d32671968751ee5ecf5f1e30169fc31269e056d8d09b73c",
         intel: "965948c5b3ea13f6e0f25d2dd479ea1aa46fff68c2302da78d6787b099c42c13"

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
