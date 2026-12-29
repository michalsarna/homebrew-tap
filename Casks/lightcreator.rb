cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.5.7"
  sha256 arm:   "6c44b07ec4266a1f75d7fc4b980b4cc676bb15215fe8a5a63bc1b44da7854e6a",
         intel: "b2255acc27628db8422453ae120abd84206525ddc2c9f0bce2bb2cd3b80c28a3"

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
