cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.2.8"
  sha256 arm:   "1e64935a13b914659c5fbbe0f0b6c58f76c913c4b0508d96a1cba837a89947fa",
         intel: "6482e24ea1ff7551d18d30378d78a0eb931d8000d532d951f6020f3319458365"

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
