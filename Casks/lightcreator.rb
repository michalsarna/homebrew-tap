cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.1.2"
  sha256 arm:   "29b0569a0a6f0d8caa1469c85a32a154e923a4ee78dbff1afe9ed2cbb21b854e",
         intel: "9abc911b8e2d5aac2a3d16bada278ec86a4d1fe9d3676d1fa8e615748997fd3c"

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
