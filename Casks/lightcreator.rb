cask "lightcreator" do
  arch arm: "arm64", intel: "x86_64"

  version "1.1.6"
  sha256 arm:   "336eaf1f12e0ba7efcdd3a2c419ef43faada3e20b74ca04ce013571c80830de0",
         intel: "9f86349c61df626a01087a21098b80dc7448c92c84772e4514c5091eb434bc66"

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
